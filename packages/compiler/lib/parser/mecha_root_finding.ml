open Utils.Output
open Shared.Shared_ast
open Yaml_parser
open Utils.Output.Let_syntax
open Parser_utils
open Parse_types

let def_tolerance = 0.1

let def_min = -1000000.0

let def_max = 100000000.0

let parse ~(parse : parse_value_fn) yaml =
  let _ = parse in
  match yaml with
  | `Scalar with_, Mark.{pos} ->
      let+ with_ = parse_scalar_ref ~pos with_ in
      let with_ = [with_] in
      let tolerance = def_tolerance in
      let min = def_min in
      let max = def_max in
      Root_finding {with_; tolerance; min; max}
  | `A with_, _ ->
      let+ with_ = parse_refs with_ in
      let tolerance = def_tolerance in
      let min = def_min in
      let max = def_max in
      Root_finding {with_; tolerance; min; max}
  | `O mapping, Mark.{pos} ->
      let* _ =
        check_authorized_keys
          ~keys:["avec"; "tolérance d'erreur"; "min"; "max"]
          mapping
      in
      let* with_ =
        map_value ~pos mapping "avec" ~f:(function
          | `A with_, {pos= _} ->
              parse_refs with_
          | _ ->
              let code, message = Err.parsing_should_be_array in
              fatal_error ~pos ~kind:`Syntax ~code message )
      in
      let map_float default =
        let parse_float = function
          | value ->
              let* scalar, Mark.{pos} = get_scalar value in
              let value = get_value scalar in
              get_float ~pos value
        in
        map_value ~pos ~default ~f:parse_float mapping
      in
      let* tolerance = map_float def_tolerance "tolerance" in
      let* min = map_float def_min "min" in
      let+ max = map_float def_max "max" in
      Root_finding {with_; tolerance; min; max}
