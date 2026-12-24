open Base

module T = struct
  module T_ = struct
    type t = string list [@@deriving equal, compare, sexp]

    let show = String.concat ~sep:" . "

    let pp ppf rule_name = Stdlib.Format.fprintf ppf "%s" (show rule_name)

    let hash = Base.Hashtbl.hash
  end

  include T_
  include Comparable.Make (T_)
end

include T
module Set = Set.M (T)

module Hashtbl = struct
  include Hashtbl.M (T)

  let pp pp_val ppf tbl =
    Stdlib.Format.fprintf ppf "@[<hv>@[<hv 2>{" ;
    let first = ref true in
    Base.Hashtbl.iteri tbl ~f:(fun ~key ~data ->
        if not !first then Stdlib.Format.fprintf ppf ";@ " else first := false ;
        Stdlib.Format.fprintf ppf "@[<hv 2>%a :@ %a@]"
          (fun ppf rule_name ->
            Stdlib.Format.fprintf ppf "%s" (String.concat ~sep:" . " rule_name) )
          key pp_val data ) ;
    Stdlib.Format.fprintf ppf "@]@ }@]"
end

let create_exn ref =
  match ref with
  | [] ->
      raise (Invalid_argument "Rule name cannot be empty")
  | _ :: _ ->
      ref

let dummy = [""]

let parent = function
  | [] | [_] ->
      None
  | rule_name ->
      Some (List.sub ~pos:0 ~len:(List.length rule_name - 1) rule_name)

let parts rule_name =
  List.fold
    ~f:(fun (acc, parents) rule ->
      let current = acc @ [rule] in
      (current, current :: parents) )
    ~init:([], []) rule_name
  |> snd

let%test_unit "parts" =
  let subj = parts (create_exn ["a"; "b"; "c"]) in
  [%test_eq: int] (List.length subj) 3 ;
  [%test_eq: string list] (List.nth_exn subj 0) ["a"; "b"; "c"] ;
  [%test_eq: string list] (List.nth_exn subj 1) ["a"; "b"] ;
  [%test_eq: string list] (List.nth_exn subj 2) ["a"] ;
  let subj = parts (create_exn ["a"]) in
  [%test_eq: int] (List.length subj) 1 ;
  [%test_eq: string list] (List.nth_exn subj 0) ["a"]

let parents rule_name =
  List.rev rule_name
  |> fun rule_name -> List.drop rule_name 1 |> List.rev |> parts

let%test_unit "parents" =
  let subj = parents (create_exn ["a"; "b"; "c"]) in
  [%test_eq: int] (List.length subj) 2 ;
  [%test_eq: string list] (List.nth_exn subj 0) ["a"; "b"] ;
  [%test_eq: string list] (List.nth_exn subj 1) ["a"] ;
  let subj = parents (create_exn ["a"]) in
  [%test_eq: int] (List.length subj) 0

let to_string rule_name = String.concat ~sep:" . " rule_name

let resolve ~rule_names ~current name =
  let parent_paths = parts current @ [[]] in
  let matched_rule =
    List.find_map parent_paths ~f:(fun parent ->
        let rule = parent @ name in
        (* We dont want to match the current rule if there is a matching parent rule *)
        if List.equal String.equal rule current then None
        else if Base.Set.mem rule_names rule then Some rule
        else None )
  in
  match matched_rule with
  | Some x ->
      Some x
  | None ->
      (* If there is direct match, checks if the current rule is a relative
         reference to a parent rule, sibling or child rule. *)
      let potential_matches =
        List.map parent_paths ~f:(fun parent -> parent @ name)
      in
      if List.exists potential_matches ~f:(equal current) then Some current
      else None

let reserved_prefix = "__"

let as_reserved_reference name =
  [String.concat ~sep:reserved_prefix name |> Printf.sprintf "__%s"]

let is_reserved_reference name =
  match name with
  | fst :: [] ->
      String.is_prefix fst ~prefix:reserved_prefix
  | _ ->
      false

let is_reserved = is_reserved_reference
