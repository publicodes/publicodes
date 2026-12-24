open Utils
open Utils.Output.Let_syntax

let parse ~pos str =
  let str_with_pos = Mark.mk_pos ~pos str in
  let* tokens = Lexer.lex str_with_pos in
  Parser.parse tokens
