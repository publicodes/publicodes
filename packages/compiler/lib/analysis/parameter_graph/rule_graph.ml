open Base
open Utils
open Shared

module Rule_vertex = struct
  type t = Rule_name.t [@@deriving equal, compare]

  let hash = Hashtbl.hash
end

(* Module for edge labels *)
module Ref_edge = struct
  type t = unit [@@deriving compare]

  let hash = Hashtbl.hash

  let default = ()
end

(* Create the graph module using the functors *)
module G = Graph.Imperative.Digraph.ConcreteLabeled (Rule_vertex) (Ref_edge)
include G
module Oper = Graph.Oper.I (G)
module Traverse = Graph.Traverse.Dfs (G)

let rec extract ?(done_ = []) ((rule_name, ctxs) as cur_vertex) ~graph ~ast :
    Rule_name.t list =
  if
    List.exists done_
      ~f:(Dependency_graph.Rule_graph.Rule_vertex.equal cur_vertex)
  then []
  else
    let done_ = cur_vertex :: done_ in
    let successors = Dependency_graph.Rule_graph.succ graph cur_vertex in
    let rule_dep =
      let rule_def = Shared_ast.find_exn rule_name ast in
      let self_dep =
        if
          (not (Shared_ast.has_value rule_def))
          && not (Dependency_graph.Rule_context.stack_contains ctxs rule_name)
        then [rule_name]
        else []
      in
      let root_finding_withs : vertex list =
        let value = Mark.remove rule_def.value in
        match Mark.remove value.value with
        | Root_finding root_finding ->
            List.map root_finding.with_ ~f:Mark.remove
        | _ ->
            []
      in
      let root_finding_reverts : vertex list =
        List.filter_map successors ~f:(fun (succ_rule_name, _) ->
            let rule_def = Shared_ast.find_exn succ_rule_name ast in
            let value = Mark.remove rule_def.value in
            match Mark.remove value.value with
            | Root_finding root_finding ->
                if
                  List.map root_finding.with_ ~f:Mark.remove
                  |> List.exists ~f:(fun a ->
                      List.map done_ ~f:fst
                      |> List.exists ~f:(fun b -> Rule_name.equal a b) )
                then Some succ_rule_name
                else None
            | _ ->
                None )
      in
      self_dep @ root_finding_withs @ root_finding_reverts
    in
    let parameter_rules =
      successors
      |> List.concat_map ~f:(fun dep_vertex ->
          extract ~done_ dep_vertex ~graph ~ast )
      |> List.filter ~f:(fun this -> not (Rule_name.equal rule_name this))
    in
    let dependencies =
      rule_dep @ parameter_rules
      |> List.dedup_and_sort ~compare:Rule_name.compare
    in
    dependencies

let mk ~dependency_graph (ast : Shared_ast.resolved) =
  let graph = G.create () in
  List.iter ast ~f:(fun rule_def ->
      let from, _ = rule_def.name in
      G.add_vertex graph from ) ;
  List.iter ast ~f:(fun rule_def ->
      let from, _ = rule_def.name in
      let parameters =
        let from = Dependency_graph.Rule_graph.root_vertex from in
        extract ~graph:dependency_graph ~ast from
      in
      List.iter parameters ~f:(fun parameter ->
          G.add_edge graph from parameter ) ) ;
  graph
