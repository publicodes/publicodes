open Utils.Output
open Shared.Shared_ast
open Yaml_parser
open Utils.Output.Let_syntax
open Parser_utils
open Parse_types

module Field = struct
  let with_ = "avec"

  let tolerance = "tolérance"

  let min = "min"

  let max = "max"

  let all = [with_; tolerance; min; max]
end

let default = {with_= []; tolerance= 0.1; min= -1000000.0; max= 100000000.0}

let parse ~(parse : parse_value_fn) yaml =
  let _ = parse in
  match yaml with
  | `Scalar with_, Mark.{pos} ->
      let+ with_ = parse_scalar_ref ~pos with_ in
      Root_finding {default with with_= [with_]}
  | `A with_, _ ->
      let+ with_ = parse_refs with_ in
      Root_finding {default with with_}
  | `O mapping, Mark.{pos} ->
      let map_float default = Parser_utils.map_float ~pos ~default mapping in
      let* _ = check_authorized_keys ~keys:Field.all mapping in
      let* with_ =
        map_value ~pos mapping Field.with_ ~f:(function
          | `A with_, _ ->
              parse_refs with_
          | _ ->
              let code, message = Err.parsing_should_be_array in
              fatal_error ~pos ~kind:`Syntax ~code message )
      in
      let+ tolerance, min, max =
        Output.combine_3
          (map_float default.tolerance Field.tolerance)
          (map_float default.min Field.min)
          (map_float default.max Field.max)
      in
      Root_finding {with_; tolerance; min; max}
