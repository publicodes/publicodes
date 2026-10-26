(** This module implement the parsing of Publicodes expressions.

    The corresponding grammar is the following:
    {[
        expression ::= equality

        equality ::= comparison (('=' | '!=') comparison)*

        comparison ::= additive (('>' | '<' | '>=' | '<=') additive)*

        additive ::= multiplicative (('+' | '-') multiplicative)*

        multiplicative ::= power (('*' | '/' | '//' | '/%') power)*

        power ::= primary ('**' power)?

        primary ::= '-' primary
                  | '(' expression ')'
                  | literal
                  | rule-reference

        literal ::= NUMBER
                  | STRING
                  | SYMBOL
                  | BOOLEAN
                  | DATE_LITERAL

        rule-reference ::= RULE_NAME ('.' RULE_NAME)*
      ]}

    @note All the operators are left-associative, except for the exponentiation
    which is right-associative.

    @note The precedence of the equality and the comparison operators are
    breaking with the v1 of Publicodes, where they were of the same precedence.
  *)

open Base
open Shared
open Utils

val parse :
  pos:Pos.t -> string -> (string list, Mark.pos_mark) Shared_ast.expr Output.t
(** [parse ~pos str] parses the string [str] into an expression AST, returning
    an error if the lexing fails and throws {!Parser.SyntaxError} if the parsing
    fails. *)
