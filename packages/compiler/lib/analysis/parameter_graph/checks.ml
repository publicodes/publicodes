open Base
open Utils
open Shared
open Utils.Output

let forbidden_context_check (ast : Shared_ast.resolved)
    (dep_graph : Dependency_graph.t) (param_graph : Rule_graph.t) : Log.t list =
  List.fold ast ~init:[] ~f:(fun acc rule_def ->
      let rule_name = Mark.remove rule_def.name in
      let value, _ = rule_def.value in
      match Shared_ast.get_context_opt value with
      | None ->
          acc
      | Some ctxs ->
          let rule_module = rule_def.module_id in
          let ctxs = List.map ctxs ~f:fst in
          let from = rule_name in
          let deps =
            Dependency_graph.Rule_graph.succ dep_graph
              (Dependency_graph.Rule_graph.root_vertex from)
          in
          let params =
            List.concat_map deps ~f:(fun (dep, _) ->
                Rule_graph.succ param_graph dep )
          in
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

let mk_and_checks ast ~dependency_graph =
  let graph = Rule_graph.mk ast ~dependency_graph in
  let forbidden_context_logs =
    forbidden_context_check ast dependency_graph graph
  in
  let logs = forbidden_context_logs in
  break ~logs graph
