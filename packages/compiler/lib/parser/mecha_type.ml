open Base
open Shared
open Utils
open Output.Let_syntax
open Shared.Typ
open Yaml_parser

let parse_symbol yaml =
  match yaml with
  | `Scalar scalar, Mark.{pos} ->
      let {value; style} = scalar in
      if Poly.( = ) style `Single_quoted then
        Output.return (Mark.mk_pos ~pos (LSymbol value))
      else
        let code, message = Err.invalid_symbol in
        Output.fatal_error ~pos ~kind:`Syntax ~code message
  | _, {pos} ->
      let code, message = Err.invalid_symbol in
      Output.fatal_error ~pos ~kind:`Syntax ~code message

let parse_possibility ~pos (mapping : Yaml_parser.mapping) =
  Parser_utils.map_value ~pos mapping "une possibilité" ~f:(function
    | `A consts, Mark.{pos} ->
        let* symbols =
          (* FIXME: we should handle all the literals here, not just symbols. *)
          List.map consts ~f:parse_symbol |> Output.all_keep_logs
        in
        Output.return (Shared_ast.Type (Mark.mk_pos ~pos (TEnum symbols)))
    | _, Mark.{pos} ->
        let code, message = Err.parsing_should_be_array in
        Output.fatal_error ~pos ~kind:`Syntax ~code message )

let parse_type ~parse:_ value =
  match value with
  | `Scalar scalar, Mark.{pos} -> (
    match Yaml_parser.get_value scalar with
    | "texte" ->
        Output.return (Shared_ast.Type (Mark.mk_pos ~pos TString))
    | "booléen" ->
        Output.return (Shared_ast.Type (Mark.mk_pos ~pos TBool))
    | "date" ->
        Output.return (Shared_ast.Type (Mark.mk_pos ~pos TDate))
    | "nombre" ->
        Output.return (Shared_ast.Type (Mark.mk_pos ~pos (TNumber None)))
    | "" ->
        let code, message = Err.parsing_empty_value in
        Output.fatal_error ~pos ~kind:`Syntax ~code message
    | _ ->
        (* FIXME: should be an invalid_type error *)
        let code, message = Err.invalid_value in
        Output.fatal_error ~pos ~kind:`Syntax ~code message
          ~labels:
            [ Mark.mk_pos ~pos
                "Les types valides sont `texte`, `booléen`, `date` ou `nombre`."
            ] )
  | `O mapping, Mark.{pos} ->
      parse_possibility ~pos mapping
  | _, Mark.{pos} ->
      let code, message = Err.parsing_should_be_scalar in
      Output.fatal_error ~pos ~kind:`Syntax ~code message
        ~hints:
          [ "Une chaine de caractères simple ou un objet est attendue, mais un \
             tableau a été trouvé."
          ; "Vérifiez l'indentation." ]

let parse_units ~parse:_ value =
  let* scalar, Mark.{pos} = Parser_utils.get_scalar value in
  let value = Yaml_parser.get_value scalar in
  match value with
  | "" ->
      Output.return
        (Shared_ast.Type (Mark.mk_pos ~pos (TNumber (Some Shared.Units.empty))))
  | _ -> (
      (* We create a fake number to parse the unit the same way we parse them in expression *)
      let units = Expr.parse ~pos ("0 " ^ value) |> Output.result in
      match units with
      | Some expr -> (
        match Mark.remove expr with
        | Shared_ast.Const (Shared_ast.Number (_, unit)) ->
            Output.return (Shared_ast.Type (Mark.mk_pos ~pos (TNumber unit)))
        | _ ->
            let code, message = Err.invalid_value in
            Output.fatal_error ~pos ~kind:`Syntax ~code message
              ~labels:[Mark.mk_pos ~pos "Unité non valide"] )
      | _ ->
          let code, message = Err.invalid_value in
          Output.fatal_error ~pos ~kind:`Syntax ~code message
            ~labels:[Mark.mk_pos ~pos "Unité non valide"] )
