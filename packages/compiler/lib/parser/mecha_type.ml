open Base
open Shared
open Utils
open Output.Let_syntax
open Shared.Typ
open Yaml_parser
open Parser_utils

let parse_literal yaml =
  let* scalar = get_scalar yaml in
  let {value; style}, Mark.{pos} = scalar in
  match style with
  | `Plain -> (
      let* expr, _ = Expr.parse ~pos value in
      let* constant =
        match expr with
        | Const const ->
            Output.return const
        | _ ->
            let code, message = Err.invalid_literal in
            let hints =
              [ "Une valeur litérale est attendue ici. Manque-t-il des \
                 guillemets ?" ]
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
  | `Single_quoted | `Double_quoted ->
      Output.return (Mark.mk_pos ~pos (LString value))
  | _ ->
      let code, message = Err.invalid_literal in
      Output.fatal_error ~pos ~kind:`Syntax ~code message

let parse_possibility ~pos (mapping : Yaml_parser.mapping) =
  Parser_utils.map_value ~pos mapping "une possibilité" ~f:(function
    | `A consts, Mark.{pos} ->
        let* literals =
          List.map consts ~f:parse_literal |> Output.all_keep_logs
        in
        Output.return (Shared_ast.Type (Mark.mk_pos ~pos (TEnum literals)))
    | _ ->
        let code, message = Err.parsing_should_be_array in
        Output.fatal_error ~pos ~kind:`Syntax ~code message )

let parse_type ~parse:_ value =
  match value with
  | `Scalar scalar, Mark.{pos} -> (
    match scalar.value with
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
  let value = scalar.value in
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
            let logs =
              match unit with
              | Some u
                when Option.value (Shared.Units.get_pow u "%") ~default:0
                     <> 0 ->
                  (* `unité: '%'` ne convertit pas la valeur, contrairement au
                     littéral `x%` : la valeur reste brute, seul le marqueur
                     d'unité '%' est conservé. *)
                  let code, message = Err.deprecated_percent_unit in
                  [ Log.warning ~code ~pos ~kind:`Syntax
                      ~hints:
                        [ "Utilisez un littéral pourcentage à la place, par exemple `valeur: 10%` (qui vaut 0.10)."
                        ; "Ce mécanisme ne convertit pas la valeur et sera supprimé dans une prochaine version." ]
                      message ]
              | _ -> []
            in
            Output.return ~logs
              (Shared_ast.Type (Mark.mk_pos ~pos (TNumber unit)))
        | _ ->
            let code, message = Err.invalid_value in
            Output.fatal_error ~pos ~kind:`Syntax ~code message
              ~labels:[Mark.mk_pos ~pos "Unité non valide"] )
      | _ ->
          let code, message = Err.invalid_value in
          Output.fatal_error ~pos ~kind:`Syntax ~code message
            ~labels:[Mark.mk_pos ~pos "Unité non valide"] )
