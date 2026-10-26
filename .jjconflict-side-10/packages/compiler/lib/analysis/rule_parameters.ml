open Base
open Utils
open Shared

type t = Rule_name.t list Rule_name.Hashtbl.t

let get_exn (hash : t) from : Rule_name.t list = Hashtbl.find_exn hash from

let get_all params : Rule_name.t list =
  Hashtbl.data params |> List.concat
  |> List.dedup_and_sort ~compare:Rule_name.compare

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
    || Dependency_graph.Rule_context.stack_contains ctxs rule_name
  in
  let has_parent_in_root_finding =
    get_root_finding_withs rule_def
    |> List.exists ~f:(fun ref_name ->
        List.exists parents ~f:(Rule_name.equal ref_name) )
  in
  (not has_value) || has_parent_in_root_finding

let rec get_parameters ?(parents = []) ((rule_name, ctxs) as cur_vertex)
    parameters ~deps ~ast : Rule_name.t list =
  let rule_def = Shared_ast.find_exn rule_name ast in
  let self_param =
    if is_parameter_of parents rule_def ctxs then [rule_name] else []
  in
  let direct_params = get_root_finding_withs rule_def in
  let deps_params =
    let parents = rule_name :: parents in
    Dependency_graph.succ deps cur_vertex
    |> List.concat_map ~f:(fun dep_vertex ->
        get_parameters dep_vertex parameters ~deps ~ast ~parents )
    |> List.filter ~f:(fun this -> not (Rule_name.equal rule_name this))
  in
  self_param @ direct_params @ deps_params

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

let forbidden_context_check (ast : Shared_ast.resolved) (hash : t) : Log.t list
    =
  List.fold ast ~init:[] ~f:(fun acc rule_def ->
      let rule_name = Mark.remove rule_def.name in
      let value, _ = rule_def.value in
      match Shared_ast.get_context value with
      | None ->
          acc
      | Some ctxs ->
          let rule_module = rule_def.module_id in
          let ctxs = List.map ctxs ~f:fst in
          let from = rule_name in
          let params = get_exn hash from in
          let forbidden_ctxs =
            List.filter ctxs ~f:(fun (ctx, _) ->
                let is_same_module =
                  let ctx_def_b = Shared_ast.find_exn ctx ast in
                  let ctx_module = ctx_def_b.module_id in
                  Module_id.equal rule_module ctx_module
                in
                let is_parameter =
                  List.exists params ~f:(Rule_name.equal ctx)
                in
                not (is_same_module || is_parameter) )
          in
          if List.is_empty forbidden_ctxs then acc
          else
            acc
            @ [ (let code, message = Err.forbidden_context in
                 let labels =
                   List.rev_map forbidden_ctxs
                     ~f:(Mark.map ~f:(fun _ -> "contexte non-autorisé"))
                 in
                 Log.error ~labels ~kind:`Syntax ~code message ) ] )

let mk_and_checks (resolved_ast : Shared_ast.resolved) deps =
  let hash = mk resolved_ast deps in
  let forbidden_context_logs = forbidden_context_check resolved_ast hash in
  let logs = forbidden_context_logs in
  Output.break ~logs hash
