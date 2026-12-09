open Base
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

val mk : Shared_ast.resolved -> Dependency_graph.t -> t
(** [mk resolved_ast dependency_graph] creates a parameter hash {!t} from the
    given [resolved_ast], and the [dependency_graph]. *)

val get_exn : t -> Rule_name.t -> Rule_name.t list
(** [get_exn hash rule] returns the rule parameters *)
