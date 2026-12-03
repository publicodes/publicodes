module Rule_graph = Rule_graph

type t = Rule_graph.t

val mk_and_checks :
     Shared.Shared_ast.resolved
  -> dependency_graph:Dependency_graph.t
  -> t Utils.Output.t
(** [mk_and_checks ast ~dependency_graph] constructs a parameter graph from
    the resolved AST and performs checks on it. It returns the constructed
    parameter graph if all checks pass, or an error if any check fails. *)
