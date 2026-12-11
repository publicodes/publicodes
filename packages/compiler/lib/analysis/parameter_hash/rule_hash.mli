open Base
open Shared

type t = Rule_name.t list Rule_name.Hashtbl.t

val mk : dependency_graph:Dependency_graph.t -> Shared_ast.resolved -> t
(** [mk ast ~dependency_graph] creates a parameter hash from the given
    resolved [ast], and the [dependency_graph].

    The hash associate rules and their parameters. The dependency graph
    associate rules and other rules they reference, but not all of those
    associations are considered parameters. Also some mechanisms as
    the root_finding introduce exceptions to the parameters lists.

    The rule parameters are composed of its rule parameters themselves,
    and its rule dependencies parameters.
*)

val parameters_exn : t -> Rule_name.t -> Rule_name.t list
(** [parameter_exn hash rule] returns the rule parameters *)
