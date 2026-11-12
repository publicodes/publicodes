open Base
open Utils
open Shared
open Shared.Shared_ast
open Output.Let_syntax
open Output.Infix

let check_orphan_rules ~rule_names ast =
  let warn_if_orphan rule =
    let name = Mark.remove rule.name in
    let pos = Mark.pos rule.name in
    let parent = Rule_name.parent name in
    match parent with
    | None ->
        None
    | Some parent ->
        if not (Set.mem rule_names parent) then
          let code, message = Err.missing_parent_rule in
          Some
            (Log.error message ~code ~pos ~kind:`Syntax
               ~hints:
                 [ Stdlib.Format.asprintf
                     "Ajoutez la règle parente `%a` manquante" Rule_name.pp
                     parent ] )
        else None
  in
  List.filter_map ast ~f:warn_if_orphan

let check_duplicate_rules ast =
  let duplicate_logs name rules =
    match List.rev rules with
    | last_def :: tl ->
        let labels =
          List.map tl ~f:(fun rule ->
              let pos = Mark.pos rule.name in
              Mark.mk_pos ~pos "définie ici" )
        in
        let pos = Mark.pos last_def.name in
        let name = Rule_name.to_string name in
        let code, message = Err.duplicate_rule name in
        let primary_label =
          Some (Printf.sprintf "`%s` est redéfinie ici" name)
        in
        Log.error message ~pos ~code ~labels ~kind:`Syntax ~primary_label
          ~hints:
            ["une règle ne peut être définie qu'une seule fois dans un module"]
    | _ ->
        failwith "duplicate_logs: empty list of rules"
  in
  let warn_if_duplicate rule_name =
    let matching_defs =
      List.filter ast ~f:(function rule ->
          Rule_name.equal (Mark.remove rule.name) rule_name )
    in
    if List.length matching_defs > 1 then
      Some (duplicate_logs rule_name matching_defs)
    else None
  in
  List.map ast ~f:(function rule -> Mark.remove rule.name)
  |> List.stable_dedup ~compare:Rule_name.compare
  |> List.filter_map ~f:warn_if_duplicate

let output_missing_rule_error missing_rule ~context_rule ~pos ~rule_names
    ~rule_positions =
  let missing_rule_name = Rule_name.to_string missing_rule in
  let code, message = Err.missing_rule missing_rule_name in
  let suggestion =
    Set.to_list rule_names
    |> List.filter ~f:(fun r -> not (Rule_name.equal r context_rule))
    |> Rule_name.find_closest missing_rule
  in
  let hints, labels =
    match suggestion with
    | Some suggestion ->
        let suggestion_pos = Map.find_exn rule_positions suggestion in
        ( []
        , [ Mark.mk_pos ~pos:suggestion_pos
              (Printf.sprintf "règle similaire `%s` définie ici"
                 (Rule_name.to_string suggestion) ) ] )
    | None ->
        ( [Printf.sprintf "Ajoutez la règle `%s` manquante" missing_rule_name]
        , [] )
  in
  Output.fatal_error message ~kind:`Syntax ~pos ~code ~labels ~hints
    ~primary_label:"règle introuvable"

let resolve_rule ~rule_names ~rule_positions
    (rule : (string list, Mark.pos_mark) rule_def) : resolved_rule_def Output.t
    =
  let context_rule = Mark.remove rule.name in
  let resolve_ref ~pos ref =
    let resolved_ref =
      Rule_name.resolve ~rule_names ~current:context_rule ref
    in
    match resolved_ref with
    | None ->
        let missing_rule = Rule_name.create_exn ref in
        output_missing_rule_error missing_rule ~context_rule ~pos ~rule_names
          ~rule_positions
    | Some ref ->
        Output.return ref
  in
  let rec map_expr
      (((expr, {pos; _}) : (string list, Mark.pos_mark) expr) as expr_mark) =
    let+ expr =
      match expr with
      | Binary_op (op, left, right) ->
          let* mapped_left = map_expr left in
          let+ mapped_right = map_expr right in
          Binary_op (op, mapped_left, mapped_right)
      | Unary_op (op, operand) ->
          let+ mapped_operand = map_expr operand in
          Unary_op (op, mapped_operand)
      | Const c ->
          Output.return (Const c)
      | Ref r ->
          let+ ref_value = resolve_ref ~pos r in
          Ref ref_value
    in
    Mark.copy expr_mark expr
  and map_chainable_mechanism
      (mechanism_mark :
        ( (string list, Mark.pos_mark) chainable_mechanism
        , Mark.pos_mark )
        Mark.ed ) =
    let+ mechanism =
      match Mark.remove mechanism_mark with
      | Applicable_if value ->
          let+ value = map_value value in
          Applicable_if value
      | Not_applicable_if value ->
          let+ value = map_value value in
          Not_applicable_if value
      | Ceiling value ->
          let+ value = map_value value in
          Ceiling value
      | Floor value ->
          let+ value = map_value value in
          Floor value
      | Abatement value ->
          let+ value = map_value value in
          Abatement value
      | Context context ->
          let+ context =
            List.map context ~f:(fun (ref, value) ->
                let ref_name, ({pos; _} : Mark.pos_mark) = ref in
                let* rule = resolve_ref ~pos ref_name in
                let+ value = map_value value in
                (Mark.mk_pos ~pos rule, value) )
            |> Output.all_keep_logs
          in
          Context context
      | Default value ->
          let+ value = map_value value in
          Default value
      | Round (rounding, precision) ->
          let+ precision = map_value precision in
          Round (rounding, precision)
      | Type t ->
          Output.return (Type t)
      | Scale (scales, remaining_rate) ->
          let* scales =
            List.map scales ~f:(fun {ceiling; rate} ->
                let* ceiling = map_value ceiling in
                let+ rate = map_value rate in
                {ceiling; rate} )
            |> Output.all_keep_logs
          in
          let+ remaining_rate = Output.map_opt remaining_rate ~f:map_value in
          Scale (scales, remaining_rate)
      | Resolve_circular_dependency ->
          Output.return Resolve_circular_dependency
    in
    Mark.copy mechanism_mark mechanism
  and map_value_mechanism
      (mechanism_mark :
        ((string list, Mark.pos_mark) value_mechanism, Mark.pos_mark) Mark.ed )
      =
    let map_values values =
      List.map values ~f:map_value |> Output.all_keep_logs
    in
    let+ mechanism =
      match Mark.remove mechanism_mark with
      | Expr expr ->
          let mapped_expr = map_expr expr >>| fun e -> Expr e in
          Output.default_to ~default:Not_defined mapped_expr
      | Sum values ->
          let+ mapped_values = map_values values in
          Sum mapped_values
      | Product values ->
          let+ mapped_values = map_values values in
          Product mapped_values
      | Average values ->
          let+ mapped_values = map_values values in
          Average mapped_values
      | All_of values ->
          let+ mapped_values = map_values values in
          All_of mapped_values
      | One_of values ->
          let+ mapped_values = map_values values in
          One_of mapped_values
      | Max_of values ->
          let+ mapped_values = map_values values in
          Max_of mapped_values
      | Min_of values ->
          let+ mapped_values = map_values values in
          Min_of mapped_values
      | Value value ->
          let+ value = map_value value in
          Value value
      | Is_applicable value ->
          let+ value = map_value value in
          Is_applicable value
      | Is_not_applicable value ->
          let+ value = map_value value in
          Is_not_applicable value
      | Is_defined value ->
          let+ value = map_value value in
          Is_defined value
      | Is_not_defined value ->
          let+ value = map_value value in
          Is_not_defined value
      | Not_defined ->
          Output.return Not_defined
      | Variations (variations, else_) ->
          let* variations =
            List.map
              ~f:(fun {if_; then_} ->
                let* if_ = map_value if_ in
                let+ then_ = map_value then_ in
                {if_; then_} )
              variations
            |> Output.all_keep_logs
          in
          let+ else_ =
            match else_ with
            | Some else_ ->
                let+ else_ = map_value else_ in
                Some else_
            | None ->
                Output.return None
          in
          Variations (variations, else_)
      | Root_finding {with_; tolerance; min; max} ->
          let+ with_ =
            List.map with_ ~f:(fun (ref_name, {Mark.pos}) ->
                let* rule = resolve_ref ~pos ref_name in
                Output.return @@ Mark.mk_pos ~pos rule )
            |> Output.all_keep_logs
          in
          Root_finding {with_; tolerance; min; max}
    in
    Mark.copy mechanism_mark mechanism
  and map_replace (replace : 'a replace) =
    let resolve_ref v =
      let pos = Mark.pos v in
      let+ ref = resolve_ref ~pos (Mark.remove v) in
      Mark.mk_pos ~pos ref
    in
    let reference = resolve_ref replace.reference in
    let only_in =
      List.map replace.only_in ~f:resolve_ref |> Output.all_keep_logs
    in
    let except_in =
      List.map replace.except_in ~f:resolve_ref |> Output.all_keep_logs
    in
    let+ reference, only_in, except_in =
      Output.combine_3 reference only_in except_in
    in
    {reference; only_in; except_in; exclusive= replace.exclusive}
  and map_value (v : (string list, Mark.pos_mark) value) =
    let node = Mark.remove v in
    let* value = map_value_mechanism node.value in
    let+ chainable_mechanisms =
      node.chainable_mechanisms
      |> List.map ~f:map_chainable_mechanism
      |> Output.all_keep_logs
    in
    Mark.copy v {value; chainable_mechanisms}
  in
  let* value = map_value rule.value in
  let* replace = List.map ~f:map_replace rule.replace |> Output.all_keep_logs in
  let* make_not_applicable =
    List.map ~f:map_replace rule.make_not_applicable |> Output.all_keep_logs
  in
  let* make_applicable =
    List.map ~f:map_replace rule.make_applicable |> Output.all_keep_logs
  in
  Output.return {rule with value; replace; make_not_applicable; make_applicable}

(** [get_rule_names ast] returns a set of all rule names in the AST. *)
let get_rule_names ast =
  List.map ast ~f:(fun rule -> Mark.remove rule.name)
  |> Set.of_list (module Rule_name)

(** [get_rule_positions ast] returns a map from rule names to their positions in
    the source code used to add labels to error messages. *)
let get_rule_positions ast =
  let res =
    Map.of_alist
      (module Rule_name)
      (List.map ast ~f:(fun rule ->
           (Mark.remove rule.name, Mark.pos rule.name) ) )
  in
  match res with
  | `Ok map ->
      map
  | `Duplicate_key _ ->
      (* NOTE: The logs are handled in [check_duplicate_rules]. However,
           this might be a good place to do it instead. *)
      Map.empty (module Rule_name)

let from_parsed_ast (ast : Parser.Ast.t) : resolved Output.t =
  let rule_names = get_rule_names ast in
  let rule_positions = get_rule_positions ast in
  let orphan_logs = check_orphan_rules ast ~rule_names in
  let duplicate_logs = check_duplicate_rules ast in
  let+ ast =
    ast
    |> List.map ~f:(resolve_rule ~rule_names ~rule_positions)
    |> Output.all_keep_logs
    |> Output.add_logs ~logs:(orphan_logs @ duplicate_logs)
  in
  let ast =
    List.map ast ~f:(fun rule ->
        let make_applicable =
          rule.make_applicable
          @
          if has_applicable_on_namespace_tag rule then
            Mark.remove rule.name |> Shared_ast.children ast
            |> List.map ~f:(fun child ->
                Shared_ast.
                  { reference= child.name
                  ; only_in= []
                  ; except_in= []
                  ; exclusive= false } )
          else []
        in
        {rule with make_applicable} )
  in
  ast

let is_exported_rule rule_def =
  Shared_ast.has_public_tag rule_def && Module_id.is_root rule_def.module_id

let add_export_references ast parameters =
  let is_parameter rule_def =
    List.exists parameters ~f:(fun param ->
        Rule_name.equal (Mark.remove rule_def.name) param )
  in
  let new_reserved_rules =
    List.filter_map ast ~f:(fun rule_def ->
        if is_exported_rule rule_def || is_parameter rule_def then
          let name, pos = rule_def.name in
          let value =
            Shared_ast.
              {value= (Expr (Ref name, pos), pos); chainable_mechanisms= []}
          in
          let name = Rule_name.as_reserved_reference name in
          Some
            (Shared_ast.mk_rule_def
               (Mark.copy rule_def.name name)
               (Mark.copy rule_def.value value)
               rule_def.module_id )
        else None )
  in
  ast @ new_reserved_rules
