open Base
open Utils
open Shared
module Dependency_context = Dependency_graph.Rule_context
module Dependency_graph = Dependency_graph.Rule_graph

type t = Rule_name.t list Rule_name.Hashtbl.t

let rec extract ?(done_ = []) ((rule_name, ctxs) as cur_vertex) ~graph ~ast :
    Rule_name.t list =
  let done_ = cur_vertex :: done_ in
  let successors = Dependency_graph.succ graph cur_vertex in
  let rule_deps =
    let rule_def = Shared_ast.find_exn rule_name ast in
    let self_dep =
      if
        (not (Shared_ast.has_value rule_def))
        && not (Dependency_context.stack_contains ctxs rule_name)
      then [rule_name]
      else []
    in
    let root_finding_withs =
      let value = Mark.remove rule_def.value in
      match Mark.remove value.value with
      | Root_finding root_finding ->
          List.map root_finding.with_ ~f:Mark.remove
      | _ ->
          []
    in
    let root_finding_reverts =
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
  let parameters_deps =
    successors
    |> List.concat_map ~f:(fun dep_vertex ->
        extract ~done_ dep_vertex ~graph ~ast )
    |> List.filter ~f:(fun this -> not (Rule_name.equal rule_name this))
  in
  let dependencies =
    rule_deps @ parameters_deps
    |> List.dedup_and_sort ~compare:Rule_name.compare
  in
  dependencies

let mk ~dependency_graph (ast : Shared_ast.resolved) =
  let hash = Hashtbl.create (module Rule_name) in
  List.iter ast ~f:(fun rule_def ->
      let from, _ = rule_def.name in
      let parameters =
        let from = Dependency_graph.root_vertex from in
        extract ~graph:dependency_graph ~ast from
      in
      Hashtbl.set hash ~key:from ~data:parameters ) ;
  hash

let parameters_exn (hash : t) from : Rule_name.t list =
  Hashtbl.find_exn hash from
