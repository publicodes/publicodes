open Base

(** {1 Unit representation} *)

type t = int Map.M(String).t [@@deriving equal, compare, sexp]

(** {1 Construction} *)

let empty = Map.empty (module String)

let trim = Stdlib.String.trim

let add_power ~unit_name ~power unit =
  match power + Option.value (Map.find unit unit_name) ~default:0 with
  | 0 ->
      Map.remove unit unit_name
  | new_power ->
      Map.set unit ~key:unit_name ~data:new_power

let of_list factors =
  List.fold factors ~init:empty ~f:(fun unit (unit_name, power) ->
      add_power unit ~unit_name ~power )

let parse_factor_list text =
  if String.is_empty (trim text) then []
  else
    String.split text ~on:'.'
    |> List.map ~f:(fun factor ->
        let factor = trim factor in
        if String.is_empty factor then
          invalid_arg "Unit factors cannot be empty"
        else factor )

let parse_unit (unit : string) : t =
  let unit_blocks = String.split unit ~on:'/' |> List.map ~f:trim in
  match unit_blocks with
  | [] | [""] ->
      invalid_arg "Unit cannot be empty"
  | numerator :: denominators ->
      let parsed_numerator = parse_factor_list numerator in
      let parsed_denominators =
        List.concat_map denominators ~f:(fun denominator ->
            if String.is_empty denominator then
              invalid_arg "Unit denominator cannot be empty"
            else parse_factor_list denominator )
      in
      let unit =
        List.fold parsed_numerator ~init:empty ~f:(fun unit unit_name ->
            add_power unit ~unit_name ~power:1 )
      in
      List.fold parsed_denominators ~init:unit ~f:(fun unit unit_name ->
          add_power unit ~unit_name ~power:(-1) )

let get_pow = Map.find

(** {1 Comparison} *)

let equal = Map.equal Int.equal

(** The name of the unit used to represent a dimensionless value that is the
    result of a simplification (e.g. [10 € / 10 €]). It is *not* a synonym of
    "no unit": a [ratio] cannot be combined with any other unit, and in
    particular it is not compatible with [%] (see
    https://github.com/publicodes/publicodes/issues/931). *)
let ratio_name = "ratio"

let ratio = Map.singleton (module String) ratio_name 1

let is_ratio (unit : t) : bool = equal unit ratio

let same_class (unit1 : t) (unit2 : t) : bool =
  (* Remove '%' unit in both and compare *)
  let unit1 = Map.remove unit1 "%" in
  let unit2 = Map.remove unit2 "%" in
  equal unit1 unit2

(** {1 Operations} *)

let mul left right =
  Map.fold left ~init:right ~f:(fun ~key ~data unit ->
      add_power ~unit_name:key ~power:data unit )

let inv = Map.map ~f:(fun power -> -power)

let simplify number_unit =
  let percent_pow = Map.find number_unit "%" |> Option.value ~default:0 in
  let percent_is_only_unit_in_numerator =
    Map.existsi number_unit ~f:(fun ~key ~data ->
        String.( <> ) key "%" && data > 0 )
    |> not
  in
  match (percent_pow, percent_is_only_unit_in_numerator) with
  | 0, _ ->
      number_unit
  | n, true when n > 0 ->
      Map.set number_unit ~key:"%" ~data:1
  | _ ->
      Map.remove number_unit "%"

(** {1 Predicates and constants} *)

let percent = parse_unit "%"

let is_percent = equal percent

let decimal = parse_unit "décimales"

let is_decimal = equal decimal

(** {1 Formatting} *)

let pp formatter unit =
  if Map.is_empty unit then Stdlib.Format.pp_print_string formatter ratio_name
  else
    let factors =
      Map.to_alist unit
      |> List.sort ~compare:(fun (_, left) (_, right) -> Int.compare right left)
    in
    let numerator, denominator =
      List.partition_tf factors ~f:(fun (_, power) -> power > 0)
    in
    let pp_factor formatter (name, power) =
      Stdlib.Format.pp_print_string formatter name ;
      let absolute_power = Int.abs power in
      if absolute_power <> 1 then
        Stdlib.Format.fprintf formatter "^%d" absolute_power
    in
    let pp_factors =
      Stdlib.Format.pp_print_list
        ~pp_sep:(fun formatter () -> Stdlib.Format.pp_print_char formatter '.')
        pp_factor
    in
    pp_factors formatter numerator ;
    if not (List.is_empty denominator) then (
      Stdlib.Format.pp_print_char formatter '/' ;
      pp_factors formatter denominator )
