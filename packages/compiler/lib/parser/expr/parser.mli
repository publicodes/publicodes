open Base
open Shared
open Utils

exception SyntaxError of Log.t

val parse :
     Tokens.t Mark.pos list
  -> (string list, Mark.pos_mark) Shared_ast.expr Output.t
(** [parse tokens] parses a list of tokens into an expression AST,
    throwing {!SyntaxError} if the parsing fails. *)
