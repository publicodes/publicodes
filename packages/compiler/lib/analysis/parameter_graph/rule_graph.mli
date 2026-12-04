open Shared

(**  Rule Parameter Graph *)

(** {1 Graph construction} *)

module Rule_vertex : sig
  type t = Rule_name.t [@@deriving equal, compare]

  val hash : t -> int
end

module Ref_edge : sig
  type t = unit [@@deriving compare]

  val hash : t -> int

  val default : t
end

include
  Graph.Sig.I
    with type V.t = Rule_vertex.t
     and type V.label = Rule_vertex.t
     and type E.t = Rule_vertex.t * Ref_edge.t * Rule_vertex.t
     and type E.label = Ref_edge.t

module Oper : sig
  include Graph.Oper.S with type g = t
end

val mk : dependency_graph:Dependency_graph.t -> Shared_ast.resolved -> t
(** [mk ast ~dependency_graph] creates a parameter graph from the given
    resolved [ast], and the [dependency_graph].

    The graph is constructed based on the rules defined in the AST, where each
    rule is represented as a vertex in the graph. Edges are created between
    rules based on their dependencies, as described in the module documentation.
*)
