open Base
open Shared.Shared_ast
open Yaml_parser
open Utils.Output.Let_syntax
open Parser_utils
open Parse_types

let parse ~(parse : parse_value_fn) (yaml : yaml) =
  match yaml with
  | `A _, {pos} | `Scalar _, {pos} ->
      let code, message = Err.parsing_should_be_object in
      Output.fatal_error ~pos ~kind:`Syntax ~code message
  | `O mapping, _ ->
      let+ context =
        List.map mapping ~f:(fun (key, value) ->
            let* rule_name = parse_yaml_ref key in
            let* value = parse value in
            Output.return (rule_name, value) )
        |> Output.all_keep_logs
      in
      Context context
