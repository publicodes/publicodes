open Base
open Shared
open Utils
open Output.Let_syntax
open Shared.Typ
open Yaml_parser
open Parser_utils

let parse_literal ~pos yaml =
  let* scalar = get_scalar ~pos yaml in
  let {value; style}, Mark.{pos} = scalar in
  match style with
  | `Plain -> (
      let* expr, _ = Expr.parse_expression ~pos value in
      let* constant =
        match expr with
        | Const const ->
            Output.return const
        | _ ->
            let code, message = Err.invalid_literal in
            let hints =
              [ "Une valeur litérale est attendue ici. Manque-t-il des \
                 parenthèses ?" ]
            in
            Output.fatal_error ~pos ~kind:`Syntax ~hints ~code message
      in
      match constant with
      | Number (value, unit) ->
          Output.return (Mark.mk_pos ~pos (LNumber (value, unit)))
      | Bool value ->
          Output.return (Mark.mk_pos ~pos (LBool value))
      | Date (Day {day; year; month}) ->
          Output.return (Mark.mk_pos ~pos (LDate (Day {day; year; month})))
      | Date (Month {year; month}) ->
          Output.return (Mark.mk_pos ~pos (LDate (Month {year; month})))
      | _ ->
          let code, message = Err.invalid_literal in
          Output.fatal_error ~pos ~kind:`Syntax ~code message )
  | `Single_quoted ->
      Output.return (Mark.mk_pos ~pos (LSymbol value))
  | `Double_quoted ->
      Output.return (Mark.mk_pos ~pos (LString value))
  | _ ->
      let code, message = Err.invalid_literal in
      Output.fatal_error ~pos ~kind:`Syntax ~code message

let parse_possibility ~pos (mapping : Yaml_parser.mapping) =
  Parser_utils.map_value ~pos mapping "une possibilité" ~f:(function
    | `A consts, Mark.{pos} ->
        let* literals =
          List.map consts ~f:(parse_literal ~pos) |> Output.all_keep_logs
        in
        Output.return (Shared_ast.Type (Mark.mk_pos ~pos (TEnum literals)))
    | _ ->
        let code, message = Err.parsing_should_be_array in
        Output.fatal_error ~pos ~kind:`Syntax ~code message )

let parse_type ~pos ~parse:_ value =
  match value with
  | `Scalar scalar -> (
      let pos = Mark.pos scalar in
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
                  "Les types valides sont `texte`, `booléen`, `date` ou \
                   `nombre`." ] )
  | `O mapping ->
      parse_possibility ~pos mapping
  | _ ->
      let code, message = Err.parsing_should_be_scalar in
      Output.fatal_error ~pos ~kind:`Syntax ~code message
        ~hints:
          [ "Une chaine de caractères simple ou un objet est attendue, mais un \
             tableau a été trouvé."
          ; "Vérifiez l'indentation." ]

let parse_units ~pos ~parse:_ value =
  let* scalar = Parser_utils.get_scalar ~pos value in
  let value = Yaml_parser.get_value scalar in
  let pos = Mark.pos scalar in
  match value with
  | "" ->
      Output.return
        (Shared_ast.Type (Mark.mk_pos ~pos (TNumber (Some Shared.Units.empty))))
  | _ -> (
      (* We create a fake number to parse the unit the same way we parse them in expression *)
      let units = Expr.parse_expression ~pos ("0 " ^ value) |> Output.result in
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
