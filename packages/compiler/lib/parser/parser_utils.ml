open Base
open Utils
open Output.Let_syntax
open Ast
open Yaml_parser

let get_scalar (value : yaml) =
  match value with
  | `Scalar s, {pos} ->
      Output.return (Mark.mk_pos ~pos s)
  | _, {pos} ->
      let code, message = Err.parsing_should_be_scalar in
      Output.fatal_error ~pos ~kind:`Syntax ~code message
        ~hints:
          [ "Une chaine de caractères simple est attendue, mais un objet ou un \
             tableau a été trouvé."
          ; "Vérifiez l'indentation." ]

let get_object (value : yaml) =
  match value with
  | `O m, _ ->
      Output.return m
  | _, {pos} ->
      let code, err = Err.parsing_should_be_object in
      Output.fatal_error ~pos ~code ~kind:`Syntax err

let get_array (value : yaml) =
  match value with
  | `A a, _ ->
      Output.return a
  | _, {pos} ->
      let code, err = Err.parsing_should_be_array in
      Output.fatal_error ~pos ~code ~kind:`Syntax err

let parse_array
    ~(parse :
       ?error_if_undefined:bool -> ?is_root:bool -> yaml -> Ast.value Output.t
       ) (yaml : yaml) =
  match yaml with
  | `A seq, _ ->
      let* parsed_nodes = seq |> List.map ~f:parse |> Output.all_keep_logs in
      Output.return parsed_nodes
  | _, Mark.{pos} ->
      let code, message = Err.parsing_should_be_array in
      Output.fatal_error ~pos ~kind:`Syntax ~code message

let remove_double (mapping : mapping) : mapping Output.t =
  let seen_keys = ref (Set.empty (module String)) in
  let result_mapping = ref [] in
  let logs = ref [] in
  List.iter mapping ~f:(fun ((key, {pos}), value) ->
      let key_value = key.value in
      if Set.mem !seen_keys key_value then
        let code, message = Err.yaml_duplicate_key in
        (* TODO: show the two keys in labels *)
        logs :=
          Log.error ~code ~pos ~kind:`Syntax
            ~hints:["Vérifiez votre YAML pour les clés en double"]
            message
          :: !logs
      else (
        seen_keys := Set.add !seen_keys key_value ;
        result_mapping := (Mark.mk_pos ~pos key, value) :: !result_mapping ) ) ;
  Output.return ~logs:!logs (List.rev !result_mapping)

let parse_scalar_ref ~pos (s : scalar) =
  let expr = Expr.parse ~pos s.value in
  match expr with
  | Some expr, _ -> (
    match Mark.remove expr with
    | Ref rule_name ->
        Output.return (Mark.mk_pos ~pos rule_name)
    | _ ->
        let code, message = Err.invalid_rule_name in
        Output.fatal_error ~pos ~kind:`Syntax ~code message
          ~hints:
            [ Printf.sprintf
                "un nom de règle doit être de la forme suivante : `mon \
                 namespace . ma règle` ou `ma règle`" ] )
  | _ ->
      let code, message = Err.invalid_rule_name in
      Output.fatal_error ~pos ~kind:`Syntax ~code message
        ~hints:
          [ Printf.sprintf
              "un nom de règle doit être de la forme suivante : `mon namespace \
               . ma règle` ou `ma règle`" ]

let parse_yaml_ref (s, Mark.{pos}) = parse_scalar_ref ~pos s

let parse_refs yaml =
  let* scalars = yaml |> List.map ~f:get_scalar |> Output.all_keep_logs in
  let* refs = List.map ~f:parse_yaml_ref scalars |> Output.all_keep_logs in
  Output.return refs

let find_value key (mapping : mapping) : yaml option =
  List.find_map mapping ~f:(fun ((k, _), value) ->
      if String.equal k.value key then Some value else None )

let check_boolean yaml =
  let* scalar, {pos} = get_scalar yaml in
  let value = scalar.value in
  if not (String.equal value "oui" || String.equal value "") then
    let code, message = Err.invalid_value in
    Output.fatal_error ~pos ~code ~kind:`Syntax message
      ~labels:[Mark.mk_pos ~pos "doit valoir `oui` ou être vide"]
      ~hints:
        [Printf.sprintf "Remplacez `%s` par `oui` ou supprimez la clée" value]
  else Output.return (Mark.mk_pos ~pos ())

let check_authorized_keys ~keys ?(hints = []) mapping =
  let logs =
    List.filter_map mapping ~f:(fun ((k, Mark.{pos}), _) ->
        let is_allowed = List.exists ~f:(String.equal k.value) keys in
        let code, message = Err.parsing_invalid_mechanism in
        if not is_allowed then
          Some
            (Log.error ~code ~pos ~kind:`Syntax
               ~hints:
                 ( Stdlib.Format.asprintf "La clé `%s` n'est pas valide" k.value
                 :: hints )
               message )
        else None )
  in
  Output.return ~logs ()

let parse_one_or_many ~f yaml =
  match yaml with
  | `A yaml, _ ->
      List.map ~f yaml |> Output.all_keep_logs
  | _ ->
      let+ value = f yaml in
      [value]

(* [map_value ~pos ~f ?default mapping key] map the yaml object
  [mapping] [key] value with [fn]. Error if the key is missing on the
  object, or return the [default] value when provided. *)
let map_value ~pos ~(f : yaml -> 'a Output.t) ?(default : 'a option)
    (mapping : mapping) key : 'a Output.t =
  match find_value key mapping with
  | Some value ->
      f value
  | None -> (
    match default with
    | Some default ->
        Output.return default
    | None ->
        let code, message = Err.parsing_invalid_mechanism in
        let hint = Stdlib.Format.asprintf "clef `%s` attendue" key in
        Output.fatal_error ~pos ~kind:`Syntax ~code message ~hints:[hint] )

let get_float ~pos value =
  match Float.of_string_opt value with
  | Some value ->
      Output.return value
  | None ->
      let code, message = Err.invalid_value in
      Output.fatal_error ~pos ~kind:`Syntax ~code
        ~hints:["valeure flotante invalide"]
        message

let map_float ~pos ~default mapping key =
  map_value mapping key ~pos ~default ~f:(fun value ->
      let* scalar, {pos} = get_scalar value in
      let value = scalar.value in
      get_float ~pos value )
