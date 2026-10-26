open Utils
open Base
open Tokens
open Utils.Output
open Shared

exception SyntaxError of Log.t

let raise_syntax_error ~pos ~code message =
  raise (SyntaxError (Log.error ~kind:`Syntax ~code ~pos message))

let token_at ~pos t = Mark.mk_pos ~pos (Some t)

let mk_expr ~pos expr = Mark.mk_pos ~pos expr

let parse_left_associative ~parse_operand ~operator tokens ctx =
  let rec loop left tokens =
    match operator tokens with
    | None ->
        (left, tokens)
    | Some (token, op, Mark.{pos}, rest) ->
        let right, rest = parse_operand rest (token_at ~pos token) in
        let expr_pos = Pos.merge (Mark.pos left) (Mark.pos right) in
        let left =
          mk_expr ~pos:expr_pos
            Shared_ast.(Binary_op (Mark.mk_pos ~pos:expr_pos op, left, right))
        in
        loop left rest
  in
  let left, tokens = parse_operand tokens ctx in
  loop left tokens

let rec parse (expression : Tokens.t Mark.pos list) =
  try
    let result, remaining =
      parse_expression expression (Mark.mk_pos ~pos:Pos.dummy None)
    in
    match remaining with
    | [] ->
        return result
    | (EOF, _) :: [] ->
        return result
    | (token, Mark.{pos; _}) :: _ ->
        let code, message = Err.unexpected_token (Tokens.show token) in
        raise_syntax_error ~pos ~code message
  with SyntaxError log -> (None, [log])

and parse_expression tokens ctx = parse_equality tokens ctx

(* Handle equality operators (= and !=) *)
and parse_equality tokens ctx :
    (_, Mark.pos_mark) Shared_ast.expr * Tokens.t Mark.pos list =
  parse_left_associative tokens ctx ~parse_operand:parse_comparison
    ~operator:(fun tokens ->
      match tokens with
      | (EQ, mark) :: rest ->
          Some (EQ, Shared_ast.Eq, mark, rest)
      | (NEQ, mark) :: rest ->
          Some (NEQ, Shared_ast.NotEq, mark, rest)
      | _ ->
          None )

(* Handle comparison operators (>, <, >=, <=) *)
and parse_comparison tokens ctx =
  parse_left_associative tokens ctx ~parse_operand:parse_additive
    ~operator:(fun tokens ->
      match tokens with
      | (GT, mark) :: rest ->
          Some (GT, Shared_ast.Gt, mark, rest)
      | (LT, mark) :: rest ->
          Some (LT, Shared_ast.Lt, mark, rest)
      | (GTE, mark) :: rest ->
          Some (GTE, Shared_ast.GtEq, mark, rest)
      | (LTE, mark) :: rest ->
          Some (LTE, Shared_ast.LtEq, mark, rest)
      | _ ->
          None )

(* Handle addition and subtraction *)
and parse_additive tokens ctx =
  parse_left_associative tokens ctx ~parse_operand:parse_multiplicative
    ~operator:(fun tokens ->
      match tokens with
      | (ADD, mark) :: rest ->
          Some (ADD, Shared_ast.Add, mark, rest)
      | (SUB, mark) :: rest ->
          Some (SUB, Shared_ast.Sub, mark, rest)
      | _ ->
          None )

(* Handle multiplication and division *)
and parse_multiplicative tokens ctx :
    ('a, Mark.pos_mark) Shared_ast.expr * Tokens.t Mark.pos list =
  parse_left_associative tokens ctx ~parse_operand:parse_power
    ~operator:(fun tokens ->
      match tokens with
      | (MUL, mark) :: rest ->
          Some (MUL, Shared_ast.Mul, mark, rest)
      | (DIV, mark) :: rest ->
          Some (DIV, Shared_ast.Div, mark, rest)
      | (FLOORDIV, mark) :: rest ->
          Some (FLOORDIV, Shared_ast.FloorDiv, mark, rest)
      | (MOD, mark) :: rest ->
          Some (MOD, Shared_ast.Mod, mark, rest)
      | _ ->
          None )

(* Handle exponentiation *)
and parse_power tokens ctx :
    ('a, Mark.pos_mark) Shared_ast.expr * Tokens.t Mark.pos list =
  let left, tokens = parse_primary tokens ctx in
  let left_pos = Mark.pos left in
  match tokens with
  | (POW, Mark.{pos}) :: rest ->
      let right, rest = parse_power rest (token_at ~pos POW) in
      let right_pos = Mark.pos right in
      let pos = Pos.merge left_pos right_pos in
      let ast =
        mk_expr ~pos Shared_ast.(Binary_op (Mark.mk_pos ~pos Pow, left, right))
      in
      (ast, rest)
  | _ ->
      (left, tokens)

(* Handle primary expressions: constants, parentheses, rule names *)
and parse_primary tokens ctx :
    ('a, Mark.pos_mark) Shared_ast.expr * Tokens.t Mark.pos list =
  match tokens with
  | [] ->
      failwith "Unexpected end of input"
  | (SUB, Mark.{pos}) :: rest ->
      let expr, rest = parse_primary rest (token_at ~pos SUB) in
      let expr_pos = Mark.pos expr in
      let pos = Pos.merge pos expr_pos in
      let ast =
        mk_expr ~pos Shared_ast.(Unary_op (Mark.mk_pos ~pos Neg, expr))
      in
      (ast, rest)
  | (LPAREN, Mark.{pos= start_pos}) :: rest -> (
      let expr, rest = parse_expression rest ctx in
      match rest with
      | (RPAREN, Mark.{pos= end_pos}) :: rest ->
          let pos = Mark.{pos= Pos.merge start_pos end_pos} in
          let expr = Mark.set pos expr in
          (expr, rest)
      | _ ->
          let code, message = Err.missing_closing_paren in
          let pos = Mark.pos expr in
          (* TODO: add labels to better error message *)
          raise_syntax_error ~pos ~code message )
  | (NUMBER (n, Some unit), {pos}) :: rest ->
      let value =
        Shared_ast.(Number (n, Some (Shared.Units.parse_unit unit)))
      in
      (mk_expr ~pos Shared_ast.(Const value), rest)
  | (NUMBER (n, None), {pos}) :: rest ->
      let value = Shared_ast.Number (n, None) in
      (mk_expr ~pos Shared_ast.(Const value), rest)
  | (STRING s, {pos}) :: rest ->
      let value = Shared_ast.String s in
      (mk_expr ~pos Shared_ast.(Const value), rest)
  | (BOOLEAN b, {pos}) :: rest ->
      let value = Shared_ast.Bool b in
      (mk_expr ~pos Shared_ast.(Const value), rest)
  | (DATE_LITERAL (`Day (d, m, y)), {pos}) :: rest ->
      let value = Shared_ast.(Date (Day {day= d; month= m; year= y})) in
      (mk_expr ~pos Shared_ast.(Const value), rest)
  | (DATE_LITERAL (`Month (m, y)), {pos}) :: rest ->
      let value = Shared_ast.(Date (Month {month= m; year= y})) in
      (mk_expr ~pos Shared_ast.(Const value), rest)
  | (RULE_NAME name, {pos}) :: rest ->
      parse_rule_name ~pos [name] rest
  | (token, {pos}) :: _ ->
      (* Code for nice error printing *)
      let after_op =
        Mark.remove ctx
        |> Option.map ~f:Tokens.is_operator
        |> Option.value ~default:false
      in
      let before_op = Tokens.is_operator token in
      let code, message =
        if after_op || Tokens.is_operator token then Err.malformed_expression
        else Err.invalid_char
      in
      let op_pos = Mark.pos ctx in
      let op_token_str =
        if after_op then
          Mark.remove ctx |> Option.value_map ~default:"" ~f:Tokens.to_string
        else if before_op then Tokens.to_string token
        else ""
      in
      let labels =
        if after_op then
          Option.map (Mark.remove ctx) ~f:(fun ctx ->
              [ Mark.mk_pos ~pos:op_pos
                  (Printf.sprintf
                     "une valeur ou une référence sont attendues après \
                      l'opérateur `%s`"
                     (Tokens.to_string ctx) ) ] )
          |> Option.value ~default:[]
        else if Tokens.is_operator token then
          [ Mark.mk_pos ~pos
              (Printf.sprintf
                 "une valeur (nombre, booléean, date) ou une référence est \
                  attendue AVANT l'opérateur `%s`"
                 (Tokens.to_string token) ) ]
        else []
      in
      let hints =
        if String.is_empty op_token_str then []
        else
          [ Printf.sprintf
              "supprimez l'opérateur `%s` ou bien ajoutez une expression"
              op_token_str ]
      in
      raise
        (SyntaxError (Log.error message ~pos ~kind:`Syntax ~code ~labels ~hints))

and parse_rule_name ~pos names tokens =
  match tokens with
  | (DOT, _) :: (RULE_NAME name, {pos= end_pos}) :: rest ->
      let pos = Pos.merge pos end_pos in
      parse_rule_name ~pos (name :: names) rest
  | _ ->
      (mk_expr ~pos Shared_ast.(Ref (List.rev names)), tokens)
