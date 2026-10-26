open Shared
open Utils

val from_parsed_ast : Parser.Ast.t -> Shared_ast.resolved Output.t
(** [from_parsed_ast ast] resolves references in the parsed [ast] and returns
    a resolved AST where all references are fully qualified rule names.

    It also performs checks for duplicate rule names, undefined references, and
    orphan rules, returning logs for any issues found. *)

val add_export_references :
  Shared_ast.resolved -> Rule_name.t list -> Shared_ast.resolved
(** [add_export_references ast parameters] creates new reserved rules that
    reference exported rules or are part of [parameters]. They are needed to
    apply the reference substitution (from replacement, make_not_applicable, and
    make_applicable) to exported rules.

    NOTE(EmileRolley): this should be agnostic of the AST mark and should accept
    [(Rule_name.t, 'mark) Shared_ast.t]. *)
