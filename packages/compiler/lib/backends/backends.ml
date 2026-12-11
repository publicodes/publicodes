open Base
open Shared
open Jingoo
open Jg_types

let from_rule_name (rule_name : Rule_name.t) =
  Tstr (Rule_name.to_string rule_name)

let get_rule_str_unit (tree : Typ.t option Eval_tree.t) (rule_name : Rule_name.t)
    : string option =
  let open Shared.Typ in
  let typ = Eval_tree.get_meta_exn tree rule_name in
  match typ with
  | Some (TNumber (Some unit))
  | Some (Literal (LNumber (_, Some unit), _))
  | Some (TEnum ((LNumber (_, Some unit), _) :: _)) ->
      Some (Stdlib.Format.asprintf "%a" Shared.Units.pp unit)
  | _ ->
      None

let from_rule_type (tree : Typ.t option Eval_tree.t) (rule_name : Rule_name.t) =
  let typ = Eval_tree.get_meta_exn tree rule_name in
  let from_lit lit =
    match lit with
    | Typ.LBool value ->
        Tobj [("type", Tstr "bool"); ("value", Tbool value)]
    | LDate (Day {year; month; day}) ->
        Tobj
          [ ("type", Tstr "date")
          ; ("year", Tint year)
          ; ("month", Tint month)
          ; ("day", Tint day) ]
    | LDate (Month {year; month}) ->
        Tobj [("type", Tstr "date"); ("year", Tint year); ("month", Tint month)]
    | LString s ->
        Tobj [("type", Tstr "text"); ("value", Tstr s)]
    | LSymbol s ->
        Tobj [("type", Tstr "symbol"); ("value", Tstr s)]
    | LNumber (n, Some u) ->
        Tobj
          [ ("type", Tstr "number")
          ; ("value", Tfloat n)
          ; ("unit", Tstr (Stdlib.Format.asprintf "%a" Units.pp u)) ]
    | LNumber (n, None) ->
        Tobj [("type", Tstr "number"); ("value", Tfloat n); ("unit", Tnull)]
  in
  match typ with
  | Some (Literal (lit, _)) ->
      Tobj [("type", Tstr "literal"); ("literal", from_lit lit)]
  | Some TString ->
      Tobj [("type", Tstr "text")]
  | Some TBool ->
      Tobj [("type", Tstr "boolean")]
  | Some TDate ->
      Tobj [("type", Tstr "date")]
  | Some (TNumber (Some u)) ->
      Tobj
        [ ("type", Tstr "number")
        ; ("unit", Tstr (Stdlib.Format.asprintf "%a" Units.pp u)) ]
  | Some (TNumber None) ->
      Tobj [("type", Tstr "number"); ("unit", Tnull)]
  | Some (TEnum values) ->
      let lits = List.map values ~f:fst |> List.map ~f:from_lit in
      Tobj [("type", Tstr "enum"); ("literals", Tlist lits)]
  | None ->
      Tobj [("type", Tstr "unknown")]

let from_op : Shared.Shared_ast.binary_op -> tvalue = function
  | Shared.Shared_ast.Add ->
      Tstr "add"
  | Sub ->
      Tstr "sub"
  | Mul ->
      Tstr "mul"
  | Div ->
      Tstr "div"
  | FloorDiv ->
      Tstr "floor_div"
  | Mod ->
      Tstr "mod"
  | Pow ->
      Tstr "pow"
  | Eq ->
      Tstr "eq"
  | NotEq ->
      Tstr "neq"
  | Lt ->
      Tstr "lt"
  | Gt ->
      Tstr "gt"
  | GtEq ->
      Tstr "gte"
  | LtEq ->
      Tstr "lte"
  | And ->
      Tstr "and"
  | Or ->
      Tstr "or"
  | Min ->
      Tstr "min"
  | Max ->
      Tstr "max"

let is_lazy : Shared_ast.binary_op -> bool = function
  | And | Or | Lt | Gt | GtEq | LtEq | Pow | Div | FloorDiv | Mod | Mul ->
      true
  | Add | Sub | Eq | NotEq | Min | Max ->
      false

let meta_of_type_value typ value =
  Tobj [("meta_type", Tstr typ); ("meta_value", value)]

let find_title (meta : Shared_ast.rule_meta list) : string option =
  List.find_map meta ~f:(fun m ->
      match m with Shared_ast.Title t -> Some t | _ -> None )

let find_description (meta : Shared_ast.rule_meta list) : string option =
  List.find_map meta ~f:(fun m ->
      match m with Shared_ast.Description d -> Some d | _ -> None )

let metas_of_meta (meta : Shared_ast.rule_meta list) =
  Tlist
    (List.filter_map meta ~f:(fun meta ->
         match meta with
         | Title title ->
             Some (meta_of_type_value "title" @@ Tstr title)
         | Description desc ->
             Some (meta_of_type_value "description" @@ Tstr desc)
         | Note note ->
             Some (meta_of_type_value "note" @@ Tstr note)
         | Custom_meta meta ->
             Some
               (meta_of_type_value "custom" @@ Tstr (Yojson.Safe.to_string meta))
         | Public ->
             None
         | Make_namespace_applicable ->
             Some (meta_of_type_value "applicable_on_namespace" @@ Tbool true) )
    )

let node_of (id : Shared.Id.t) (type_ : string) (value : tvalue) =
  let id = Shared.Id.to_string id in
  Tobj [("node_id", Tstr id); ("node_type", Tstr type_); ("node_value", value)]

let node_of_number id value units =
  let unit =
    match units with
    | Some u ->
        Tstr (Stdlib.Format.asprintf "%a" Units.pp u)
    | None ->
        Tnull
  in
  node_of id "number" @@ Tobj [("number", Tfloat value); ("unit", unit)]

let node_of_text id value = node_of id "text" @@ Tstr value

let node_of_symbol id value = node_of id "symbol" @@ Tstr value

let node_of_bool id value = node_of id "bool" @@ Tbool value

let node_of_date id value =
  match value with
  | Eval_tree.Date (Day {day; month; year}) ->
      node_of id "date"
      @@ Tobj [("year", Tint year); ("month", Tint month); ("day", Tint day)]
  | Date (Month {month; year}) ->
      node_of id "date" @@ Tobj [("year", Tint year); ("month", Tint month)]
  | _ ->
      failwith "Unsupported date format"

let node_of_not_applicable id = node_of id "not_applicable" @@ Tnull

let node_of_not_defined id = node_of id "not_defined" @@ Tnull

let node_of_ctx_value id = node_of id "ctx_value" @@ Tnull

let node_of_round id (mode : Shared_ast.rounding) (value_rule : tvalue)
    (precision_rule : tvalue) =
  let rounding_mode =
    match mode with
    | Nearest ->
        Tstr "nearest"
    | Up ->
        Tstr "up"
    | Down ->
        Tstr "down"
  in
  node_of id "round"
  @@ Tobj
       [ ("mode", rounding_mode)
       ; ("number", value_rule)
       ; ("precision", precision_rule) ]

let node_of_condition id (cond : tvalue) (then_rule : tvalue)
    (else_rule : tvalue) =
  node_of id "condition"
  @@ Tobj [("cond", cond); ("then", then_rule); ("_else", else_rule)]

let node_of_binary_op id op (left_rule : tvalue) (right_rule : tvalue) =
  node_of id "binary_op"
  @@ Tobj
       [ ("op", from_op op)
       ; ("lazy", Tbool (is_lazy op))
       ; ("left", left_rule)
       ; ("right", right_rule) ]

let node_of_unary_op id op (arg : tvalue) =
  node_of id "unary_op" @@ Tobj [("op", Tstr op); ("arg", arg)]

let node_of_neg_op id (arg : tvalue) = node_of_unary_op id "neg_op" arg

let node_of_is_not_defined_op id (arg : tvalue) =
  node_of_unary_op id "is_not_defined_op" arg

let node_of_is_not_applicable_op id (arg : tvalue) =
  node_of_unary_op id "is_not_applicable_op" arg

let node_of_ref id (name : string) = node_of id "ref" @@ Tstr name

let node_of_get_ctx id (name : string) = node_of id "get_ctx" @@ Tstr name

let node_of_set_ctx id (expr : tvalue) (items : (string * tvalue) list) =
  let items =
    List.map items ~f:(fun (name, value) ->
        Tobj [("name", Tstr name); ("value", value)] )
  in
  node_of id "set_ctx" @@ Tobj [("expr", expr); ("items", Tlist items)]

let node_of_exclusive_replacement id (target : string)
    (replacements : string list) =
  let replacements = List.map replacements ~f:(fun r -> Tstr r) in
  node_of id "exclusive_replacement"
  @@ Tobj [("target", Tstr target); ("replacements", Tlist replacements)]

let node_of_root_finding id rule with_ tolerance min max =
  node_of id "root_finding"
  @@ Tobj
       [ ("rule", Tstr (Rule_name.show rule))
       ; ("with_", with_)
       ; ("tolerance", Tfloat tolerance)
       ; ("min", Tfloat min)
       ; ("max", Tfloat max) ]

let node_of_scale id value scales remaining_rate =
  node_of id "scale"
  @@ Tobj
       [("value", value); ("scales", scales); ("remaining_rate", remaining_rate)]

let rec node_of_tree_val (name : Shared.Rule_name.t)
    ({value; pos; _} : Typ.t option Eval_tree.value) =
  let id = Shared.Id.hash name pos in
  let node_of_tree_val = node_of_tree_val name in
  match value with
  | Eval_tree.Const (Eval_tree.Number (n, units)) ->
      node_of_number id n units
  | Const (String s) ->
      node_of_text id s
  | Const (Symbol s) ->
      node_of_symbol id s
  | Const (Bool b) ->
      node_of_bool id b
  | Const (Date d) ->
      node_of_date id (Date d)
  | Const Not_applicable ->
      node_of_not_applicable id
  | Const Not_defined ->
      node_of_not_defined id
  | Const Ctx_value ->
      node_of_ctx_value id
  | Round (mode, precision, value) ->
      node_of_round id mode (node_of_tree_val value)
        (node_of_tree_val precision)
  | Condition (cond, then_comp, else_comp) ->
      node_of_condition id (node_of_tree_val cond)
        (node_of_tree_val then_comp)
        (node_of_tree_val else_comp)
  | Binary_op ((op, _), left, right) ->
      node_of_binary_op id op (node_of_tree_val left) (node_of_tree_val right)
  | Unary_op ((Neg, _), comp) ->
      node_of_neg_op id (node_of_tree_val comp)
  | Unary_op ((Is_not_defined, _), comp) ->
      node_of_is_not_defined_op id (node_of_tree_val comp)
  | Unary_op ((Is_not_applicable, _), comp) ->
      node_of_is_not_applicable_op id (node_of_tree_val comp)
  | Ref rule_name ->
      node_of_ref id (Rule_name.to_string rule_name)
  | Get_context rule_name ->
      node_of_get_ctx id (Rule_name.to_string rule_name)
  | Set_context {context; value} ->
      let context_items =
        List.map context ~f:(fun ((rule_name, _), value) ->
            (Rule_name.to_string rule_name, node_of_tree_val value) )
      in
      node_of_set_ctx id (node_of_tree_val value) context_items
  | Exclusive_replacement (target, replacements) ->
      let target = Rule_name.to_string target in
      let replacements = List.map replacements ~f:Rule_name.to_string in
      node_of_exclusive_replacement id target replacements
  | Root_finding {with_; tolerance; min; max} ->
      let with_ =
        List.map with_ ~f:(fun Shared_ast.{rule; _} ->
            Tstr (Rule_name.to_string rule) )
      in
      node_of_root_finding id name (Tlist with_) tolerance min max
  | Scale (value, scales, remaining_rate) ->
      let value = node_of_tree_val value in
      let scales =
        List.map scales ~f:(fun {ceiling; rate} ->
            let ceiling = node_of_tree_val ceiling in
            let rate = node_of_tree_val rate in
            Tobj [("ceiling", ceiling); ("rate", rate)] )
      in
      let remaining_rate =
        match remaining_rate with
        | Some remaining_rate ->
            node_of_tree_val remaining_rate
        | None ->
            Tnull
      in
      node_of_scale id value (Tlist scales) remaining_rate

let from_rules eval_tree =
  let rules =
    Base.Hashtbl.fold eval_tree ~init:[] ~f:(fun ~key:rule ~data acc ->
        let rule_type = from_rule_type eval_tree rule in
        let rule_name = from_rule_name rule in
        let rule_node = node_of_tree_val rule data in
        (rule_type, rule_name, rule_node) :: acc )
    |> List.sort ~compare:(fun (_, name1, _) (_, name2, _) ->
        String.compare (unbox_string name1) (unbox_string name2) )
  in
  Tlist
    (List.map rules ~f:(fun (rule_type, rule_name, rule_node) ->
         Tobj
           [ ("rule_type", rule_type)
           ; ("rule_name", rule_name)
           ; ("rule_node", rule_node) ] ) )

let from_output eval_tree
    Model_output.{rule_name; parameters; meta; is_output; _} =
  let rule_type = from_rule_type eval_tree rule_name in
  let title =
    find_title meta |> function None -> Tnull | Some str -> Tstr str
  in
  let description =
    find_description meta |> function None -> Tnull | Some str -> Tstr str
  in
  let return_type = from_rule_type eval_tree rule_name in
  let metas = metas_of_meta meta in
  let params =
    Tlist
      (List.map parameters ~f:(fun p ->
           Tobj
             [ ("param_type", from_rule_type eval_tree p)
             ; ("param_value", Tstr (Rule_name.to_string p)) ] ) )
  in
  let unit =
    get_rule_str_unit eval_tree rule_name
    |> function None -> Tnull | Some str -> Tstr str
  in
  let reference = Rule_name.as_reserved_reference rule_name in
  Tobj
    [ ("rule_type", rule_type)
    ; ("rule_name", Tstr (Rule_name.to_string rule_name))
    ; ("evaluate", Tstr (Rule_name.to_string reference))
    ; ("title", title)
    ; ("description", description)
    ; ("return_type", return_type)
    ; ("metas", metas)
    ; ("unit", unit)
    ; ("is_output", Tbool is_output)
    ; ("params", params) ]

let from_outputs hashed_tree outputs =
  Tlist (List.map outputs ~f:(from_output hashed_tree))

let models ?with_runtime ?(without_trace = false) tree outputs =
  let rules = from_rules tree in
  let outputs = from_outputs tree outputs in
  let model = [("rules", rules); ("outputs", outputs)] in
  let runtime =
    match with_runtime with
    | Some runtime ->
        [("runtime", Tstr runtime)]
    | None ->
        []
  in
  let trace = [("trace", Tbool (not without_trace))] in
  runtime @ model @ trace

let to_js ?(without_trace = false) eval_tree outputs =
  let model =
    models eval_tree outputs ~with_runtime:Template_js.runtime ~without_trace
  in
  Utils.Template.from_template Template_js.template model

let to_debug eval_tree outputs =
  let model = models eval_tree outputs in
  Utils.Template.from_template Template_debug.template model
