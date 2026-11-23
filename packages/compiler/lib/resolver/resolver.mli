open Shared
open Utils

val from_parsed_ast : Parser.Ast.t -> Shared_ast.resolved Output.t
(** [from_parsed_ast ast] resolves references in the parsed [ast] and returns
    a resolved AST where all references are fully qualified rule names.

    It also performs checks for duplicate rule names, undefined references, and
    orphan rules, returning logs for any issues found. *)

val add_export_references : Shared_ast.resolved -> Shared_ast.resolved
(** [add_export_references ast] create new reserved rules that reference
    exported rules. We use them as $evaluate method proxy so that we make
    use of replaces and make not applicables. *)
