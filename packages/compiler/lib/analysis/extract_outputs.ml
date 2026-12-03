open Base
open Shared
open Utils
open Utils.Output
module Rule_context = Dependency_graph.Rule_context
module Dependency_graph = Dependency_graph.Rule_graph
module Parameter_hash = Parameter_hash.Rule_hash

let get_missing_type_warnings_opt ({rule_name; typ; _} : Model_output.t) ~ast :
    Log.t option =
  match typ with
  | None ->
      let code, message = Err.missing_output_type in
      let pos = Shared_ast.get_pos_exn ast rule_name in
      Some
        (Log.warning ~code ~pos ~kind:`Type
           ~hints:
             [ "Spécifiez le type de la règle."
             ; Stdlib.Format.asprintf "Par exemple :\n\n%a:\n  type: nombre"
                 Rule_name.pp rule_name ]
           message )
  | Some (TNumber None) ->
      let code, message = Err.missing_output_type in
      let pos = Shared_ast.get_pos_exn ast rule_name in
      Some
        (Log.warning ~code ~pos ~kind:`Type
           ~hints:["Spécifiez l'unité de la règle. Par exemple : `unité: €`"]
           message )
  | Some _ ->
      None

let extract_outputs (parameters : Parameter_hash.t) ~(ast : Shared_ast.typed)
    ~(warn_types : bool) : Model_output.t list Output.t =
  let wrap_meta ~is_output (rule_name, parameters) =
    let Shared_ast.{meta; value; _} = Shared_ast.find_exn rule_name ast in
    let Shared_ast.{typ; _} = Mark.get value in
    let meta = List.map meta ~f:Mark.remove in
    Model_output.{rule_name; parameters; typ; meta; is_output}
  in
  let output_parameters =
    List.filter_map ast ~f:(fun rule_def ->
        let rule_name = Mark.remove rule_def.name in
        if
          Shared_ast.has_public_tag rule_def
          && Module_id.is_root rule_def.module_id
        then
          let dependencies =
            Parameter_hash.parameters_exn parameters rule_name
            |> List.dedup_and_sort ~compare:Rule_name.compare
          in
          Some (rule_name, dependencies)
        else None )
  in
  let outputs = List.map ~f:(wrap_meta ~is_output:true) output_parameters in
  let parameters =
    List.concat_map ~f:snd output_parameters
    |> List.stable_dedup ~compare:Rule_name.compare
    |> List.map ~f:(fun rule_name ->
        (rule_name, Parameter_hash.parameters_exn parameters rule_name) )
    |> List.map ~f:(wrap_meta ~is_output:false)
  in
  let rules =
    (* FIXME: this seems hacky and highly reliant on wich comes first between
       outputs and parameters. Outputs that are also paramters will only be
       considered as parameters. *)
    List.stable_dedup (outputs @ parameters) ~compare:(fun a b ->
        Rule_name.compare a.rule_name b.rule_name )
  in
  if warn_types then
    let warnings =
      List.filter_map rules ~f:(get_missing_type_warnings_opt ~ast)
    in
    return ~logs:warnings rules
  else return rules
