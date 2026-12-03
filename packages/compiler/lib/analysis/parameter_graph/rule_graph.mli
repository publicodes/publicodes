open Shared

(**  Rule Parameter Graph *)

(** {1 Graph construction} *)

module Rule_vertex : sig
  type t = Rule_name.t [@@deriving equal, compare]

  val hash : t -> int
end

include
  Graph.Sig.I
    with type V.t = Rule_vertex.t
     and type V.label = Rule_vertex.t
     and type E.t = Rule_vertex.t * Rule_vertex.t

val mk : dependency_graph:Dependency_graph.t -> Shared_ast.resolved -> t
(** [mk ast ~dependency_graph] creates a parameter graph from the given
    resolved [ast], and the [dependency_graph].

    The graph associate rules and their parameters. The dependency graph
    associate rules and other rules they reference, but not all of those
    associations are considered parameters. Also some mechanisms as
    the root_finding introduce exceptions to the parameters lists.

    The rule parameters are composed of its rule parameters themselves,
    and its rule dependencies parameters.
*)
