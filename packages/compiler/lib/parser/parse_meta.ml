open Base
open Utils
open Output.Let_syntax
open Shared.Shared_ast
open Yaml_parser
open Parser_utils

let reserved_meta =
  [ "description"
  ; "titre"
  ; "public"
  ; "meta"
  ; "note"
  ; "rend la branche applicable" ]

let parse_custom_meta (yaml : yaml) =
  match yaml with
  | `A _, Mark.{pos} | `Scalar _, Mark.{pos} ->
      let code, err = Err.parsing_should_be_object in
      Output.fatal_error ~pos ~code ~kind:`Syntax err
  | `O mapping, Mark.{pos} ->
      let reserved_keys =
        List.filter
          ~f:(fun ((k, _), _) ->
            let key = Yaml_parser.get_value k in
            List.exists ~f:(String.equal key) reserved_meta )
          mapping
      in
      if not (List.is_empty reserved_keys) then
        let code, err = Err.invalid_meta in
        (* let open Stdlib.Format in *)
        let reserved_keys_label =
          List.map
            ~f:(fun ((k, Mark.{pos}), _) ->
              let key = Yaml_parser.get_value k in
              Mark.mk_pos ~pos key )
            reserved_keys
        in
        Output.fatal_error ~pos ~code ~kind:`Syntax ~labels:reserved_keys_label
          ~hints:
            [ ( match reserved_keys_label with
              | [_] ->
                  "Cette méta doit être déplacée à la racine de la règle"
              | _ ->
                  "Ces métas doivent être déplacées à la racine de la règle" )
            ]
          err
      else
        let meta =
          Custom_meta
            (Yaml_parser.to_json (Mark.mk_pos ~pos:Pos.dummy (`O mapping)))
        in
        Output.return (Mark.mk_pos ~pos meta)

let parse mapping =
  let parse_key ((key, _), value) =
    match get_value key with
    | "description" ->
        let* value, Mark.{pos} = get_scalar value in
        Output.return (Mark.mk_pos ~pos (Description (get_value value)))
    | "titre" ->
        let* value, Mark.{pos} = get_scalar value in
        Output.return (Mark.mk_pos ~pos (Title (get_value value)))
    | "note" ->
        let* value, Mark.{pos} = get_scalar value in
        Output.return (Mark.mk_pos ~pos (Note (get_value value)))
    | "meta" ->
        parse_custom_meta value
    | "public" ->
        let* _, Mark.{pos} = Parser_utils.check_boolean value in
        Output.return (Mark.mk_pos ~pos Public)
    | "rend la branche applicable" ->
        let* _, Mark.{pos} = Parser_utils.check_boolean value in
        Output.return (Mark.mk_pos ~pos Make_namespace_applicable)
    | _ ->
        Output.empty
  in
  List.map ~f:parse_key mapping |> Output.all_keep_logs
