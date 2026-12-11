open Base
open Utils
open Shared

(** Associates each rule with its parameters.

    The parameters of a rule, are the subset of the rule dependencies that are
    considered parameters.

    The rule B is considered a parameter of rule A in the stack context C, if
    one of the following conditions is met:
    - B is a rule with value mechanism, and is not defined in C,
    - B is referenced in the root_finding of A,
    - B is a root_finding rule that references A,
 *)
type t = Rule_name.t list Rule_name.Hashtbl.t

val mk_and_checks : Shared_ast.resolved -> Dependency_graph.t -> t Output.t
(** [mk resolved_ast dependency_graph] returns the rule parameters from the
    given [resolved_ast], and the [dependency_graph] and returns errors if any
    of them are invalid. *)

val get_exn : t -> Rule_name.t -> Rule_name.t list
(** [get_exn rule_parameters rule] returns the parameters of [rule]. *)

val get_all : t -> Rule_name.t list
(** [get_all rule_parameters] returns all unique parameters. *)
