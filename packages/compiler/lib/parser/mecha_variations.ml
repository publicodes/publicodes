open Base
open Shared.Shared_ast
open Yaml_parser
open Utils.Output.Let_syntax
open Parser_utils
open Parse_types

let parse_variation ~(parse : parse_value_fn) yaml =
  match yaml with
  | `O mapping, Mark.{pos} ->
      let* _ = check_authorized_keys ~keys:["si"; "alors"] mapping in
      let* if_ = map_value ~pos mapping "si" ~f:(fun if_ -> parse if_) in
      let+ then_ =
        map_value ~pos mapping "alors" ~f:(fun then_ -> parse then_)
      in
      {if_; then_}
  | _, {pos} ->
      let code, message = Err.parsing_should_be_object in
      Output.fatal_error ~pos ~kind:`Syntax ~code message

let parse_else_clause ~(parse : parse_value_fn) (yaml : yaml) =
  match yaml with
  | `O mapping, {pos} ->
      (* let* _ = check_authorized_keys ~keys:["sinon"] mapping in *)
      map_value ~pos mapping "sinon" ~f:(fun else_ -> parse else_)
  | _, {pos} ->
      let code, message = Err.parsing_should_be_object in
      Output.fatal_error ~pos ~kind:`Syntax ~code message

let parse ~(parse : parse_value_fn) (yaml : yaml) =
  match yaml with
  | `O _, {pos} | `Scalar _, {pos} ->
      let code, message = Err.parsing_should_be_array in
      Output.fatal_error ~pos ~kind:`Syntax ~code message
  | `A sequence, {pos} ->
      let last_elem = List.last_exn sequence in
      let has_else_clause =
        match last_elem with
        | `O [((key, _), _)], _ ->
            String.equal (get_value key) "sinon"
        | _ ->
            false
      in
      let variations =
        if has_else_clause then List.drop_last_exn sequence else sequence
      in
      let* variations =
        match variations with
        | [] ->
            let code, message = Err.parsing_invalid_mechanism in
            Output.fatal_error ~code ~kind:`Syntax ~pos message
              ~hints:
                [ "Il doit y avoir au moins une variation en plus de la clause \
                   « sinon »" ]
        | _ ->
            List.map variations ~f:(parse_variation ~parse)
            |> Output.all_keep_logs
      in
      let+ else_clause =
        if has_else_clause then
          let+ else_clause = parse_else_clause ~parse last_elem in
          Some else_clause
        else Output.return None
      in
      Variations (variations, else_clause)
