open Base
open Utils
open Shared
module Dependency_context = Dependency_graph.Rule_context
module Dependency_graph = Dependency_graph.Rule_graph

type t = Rule_name.t list Rule_name.Hashtbl.t

let get_root_finding_withs rule_def : Rule_name.t list =
  match Shared_ast.get_value rule_def with
  | Root_finding root_finding ->
      List.map root_finding.with_ ~f:Mark.remove
  | _ ->
      []

let is_parameter_of parents (rule_def : (Rule_name.t, 'a) Shared_ast.rule_def)
    ctxs =
  let rule_name = Mark.remove rule_def.name in
  let has_value =
    Shared_ast.has_value rule_def
    || Dependency_context.stack_contains ctxs rule_name
  in
  let has_parent_in_root_finding =
    get_root_finding_withs rule_def
    |> List.exists ~f:(fun ref_name ->
        List.exists parents ~f:(Rule_name.equal ref_name) )
  in
  (not has_value) || has_parent_in_root_finding

let rec get_parameters ?(parents = []) ((rule_name, ctxs) as cur_vertex)
    parameters ~deps ~ast : Rule_name.t list =
  let rule_params = Hashtbl.find parameters rule_name in
  match rule_params with
  | Some params ->
      List.filter params ~f:(fun rule ->
          not (Dependency_context.stack_contains ctxs rule) )
  | None ->
      let rule_def = Shared_ast.find_exn rule_name ast in
      let self_param =
        if is_parameter_of parents rule_def ctxs then [rule_name] else []
      in
      let direct_params = get_root_finding_withs rule_def in
      let deps_parameters =
        let parents = rule_name :: parents in
        Dependency_graph.succ deps cur_vertex
        |> List.concat_map ~f:(fun dep_vertex ->
            get_parameters dep_vertex parameters ~deps ~ast ~parents )
        |> List.filter ~f:(fun this -> not (Rule_name.equal rule_name this))
      in
      self_param @ direct_params @ deps_parameters

let mk (resolved_ast : Shared_ast.resolved) deps =
  let hash = Hashtbl.create (module Rule_name) in
  List.iter resolved_ast ~f:(fun rule_def ->
      let from = Mark.remove rule_def.name in
      let parameters =
        let from = Dependency_graph.root_vertex from in
        get_parameters from hash ~deps ~ast:resolved_ast
      in
      Hashtbl.set hash ~key:from ~data:parameters ) ;
  hash

let get_exn (hash : t) from : Rule_name.t list = Hashtbl.find_exn hash from
