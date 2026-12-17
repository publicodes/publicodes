open Base
open Utils

type date =
  | Day of {day: int; year: int; month: int}
  | Month of {month: int; year: int}
[@@deriving equal, compare, show, sexp]

type constant =
  | Number of float * Units.t option
  | Bool of bool
  | String of string
  | Date of date
[@@deriving equal, compare, show, sexp]

type binary_op =
  | Add
  | Sub
  | Mul
  | Div
  | FloorDiv
  | Mod
  | Pow
  | Gt
  | Lt
  | GtEq
  | LtEq
  | Eq
  | NotEq
  | And
  | Or
  | Max
  | Min
[@@deriving equal, compare, show, sexp]

type unary_op = Neg [@@deriving equal, compare, show, sexp]

type rounding = Up | Down | Nearest [@@deriving equal, compare, show, sexp]

type ('ref, 'mark) naked_expr =
  | Const of constant
  | Ref of 'ref
  | Binary_op of binary_op Mark.pos * ('ref, 'mark) expr * ('ref, 'mark) expr
  | Unary_op of unary_op Mark.pos * ('ref, 'mark) expr
[@@deriving equal, compare, show, sexp]

and ('ref, 'mark) expr = (('ref, 'mark) naked_expr, 'mark) Mark.ed
[@@deriving equal, compare, show, sexp, map]

type ('ref, 'mark) value_mechanism =
  | Expr of ('ref, 'mark) expr
  | Value of ('ref, 'mark) value
  | Is_applicable of ('ref, 'mark) value
  | Is_not_applicable of ('ref, 'mark) value
  | Is_defined of ('ref, 'mark) value
  | Is_not_defined of ('ref, 'mark) value
  | Sum of ('ref, 'mark) value list
  | Product of ('ref, 'mark) value list
  | Average of ('ref, 'mark) value list
  | All_of of ('ref, 'mark) value list
  | Min_of of ('ref, 'mark) value list
  | Max_of of ('ref, 'mark) value list
  | One_of of ('ref, 'mark) value list
  | Not_defined
  | Variations of (('ref, 'mark) variation list * ('ref, 'mark) value option)
  | Root_finding of ('ref, 'mark) root_finding
[@@deriving equal, compare, show, sexp]

and ('ref, 'mark) variation =
  {if_: ('ref, 'mark) value; then_: ('ref, 'mark) value}
[@@deriving equal, compare, show, sexp]

and ('ref, 'mark) root_finding =
  {with_: 'ref Mark.pos list; tolerance: float; min: float; max: float}
[@@deriving equal, compare, show, sexp]

and ('ref, 'mark) scale =
  {ceiling: ('ref, 'mark) value; rate: ('ref, 'mark) value}
[@@deriving equal, compare, show, sexp]

(* The order of chainable mechanisms matters here: it is used to determine the
   precedence of the mechanisms (first ones are applied first) *)
and ('ref, 'mark) chainable_mechanism =
  | Context of ('ref Mark.pos * ('ref, 'mark) value) list
  | Resolve_circular_dependency
  | Applicable_if of ('ref, 'mark) value
  | Not_applicable_if of ('ref, 'mark) value
  | Type of Typ.t Mark.pos
  | Default of ('ref, 'mark) value
  | Ceiling of ('ref, 'mark) value
  | Floor of ('ref, 'mark) value
  | Round of (rounding * ('ref, 'mark) value)
  | Abatement of ('ref, 'mark) value
  | Scale of ('ref, 'mark) scale list * ('ref, 'mark) value option
[@@deriving equal, compare, show, sexp]

and ('ref, 'mark) naked_value =
  { value: (('ref, 'mark) value_mechanism, 'mark) Mark.ed
  ; chainable_mechanisms:
      (('ref, 'mark) chainable_mechanism, 'mark) Mark.ed list }
[@@deriving equal, show, sexp]

and ('ref, 'mark) value = (('ref, 'mark) naked_value, 'mark) Mark.ed
[@@deriving map]

type rule_meta =
  | Title of string
  | Description of string
  | Note of string
  | Public
  | Custom_meta of Yojson.Safe.t
  | Make_namespace_applicable
[@@deriving equal, show]

type 'ref replace =
  { reference: 'ref Mark.pos
  ; only_in: 'ref Mark.pos list
  ; except_in: 'ref Mark.pos list
  ; exclusive: bool }
[@@deriving equal, show, sexp, compare, map]

type ('ref, 'mark) rule_def =
  { name: Rule_name.t Mark.pos
  ; module_id: Module_id.t
  ; value: ('ref, 'mark) value
  ; meta: rule_meta Mark.pos list
  ; replace: 'ref replace list
  ; make_not_applicable: 'ref replace list
  ; make_applicable: 'ref replace list }
[@@deriving equal, show, map]

(** {1} AST type definitions *)

type ('ref, 'mark) t = ('ref, 'mark) rule_def list [@@deriving equal, show, map]

(** {2} AST with resolved rule names *)

type resolved_rule_def = (Rule_name.t, Mark.pos_mark) rule_def

type resolved_value_mechanism = (Rule_name.t, Mark.pos_mark) value_mechanism

type resolved_chainable_mechanism =
  (Rule_name.t, Mark.pos_mark) chainable_mechanism

type resolved_value = (Rule_name.t, Mark.pos_mark) value

type resolved_expr = (Rule_name.t, Mark.pos_mark) expr

type resolved = (Rule_name.t, Mark.pos_mark) t [@@deriving equal, show]

(** {2} AST with the replacements inlined at each reference site *)

(** A reference to a rule, with the rules that replace it at this site. The
    root is the referenced rule itself, so [Ref] holds one of these. *)
type inlined_ref =
  { rule: Rule_name.t
  ; replaced_by: inlined_ref list
  ; made_not_applicable_by: inlined_ref list
  ; made_applicable_by: inlined_ref list }
[@@deriving equal, compare, show, sexp]

type inlined_rule_def = (inlined_ref, Mark.pos_mark) rule_def

type inlined_value = (inlined_ref, Mark.pos_mark) value

type inlined_expr = (inlined_ref, Mark.pos_mark) expr

type inlined_value_mechanism = (inlined_ref, Mark.pos_mark) value_mechanism

type inlined_chainable_mechanism =
  (inlined_ref, Mark.pos_mark) chainable_mechanism

type inlined = (inlined_ref, Mark.pos_mark) t [@@deriving equal, show]

(** {2} AST with the types inferred in the {!Mark.ed} *)

type typed_mark = {pos: Pos.t; typ: Typ.t option}
[@@deriving equal, compare, show, sexp]

type typed_value = (inlined_ref, typed_mark) value

type typed_rule_def = (inlined_ref, typed_mark) rule_def

type typed_expr = (inlined_ref, typed_mark) expr

type typed_value_mechanism = (inlined_ref, typed_mark) value_mechanism

type typed_chainable_mechanism = (inlined_ref, typed_mark) chainable_mechanism

type typed = (inlined_ref, typed_mark) t [@@deriving equal, show]

let binary_op_to_string = function
  | Add ->
      "+"
  | Sub ->
      "-"
  | Mul ->
      "*"
  | Div ->
      "/"
  | FloorDiv ->
      "//"
  | Mod ->
      "/%"
  | Pow ->
      "**"
  | Gt ->
      ">"
  | Lt ->
      "<"
  | GtEq ->
      ">="
  | LtEq ->
      "<="
  | Eq ->
      "="
  | NotEq ->
      "!="
  | And ->
      "&&"
  | Or ->
      "||"
  | Max ->
      "max"
  | Min ->
      "min"

(** Constructors *)

let mk_expr mark expr = Mark.add mark expr

(** Map expression *)
let has_public_tag rule_def =
  List.exists ~f:(function Public, _ -> true | _ -> false) rule_def.meta

let has_value rule_def =
  let value = Mark.remove rule_def.value in
  match Mark.remove value.value with Not_defined -> false | _ -> true

let get_value rule_def =
  let value = Mark.remove rule_def.value in
  Mark.remove value.value

let merge (p1 : ('ref, 'mark) t) (p2 : ('ref, 'mark) t) = List.append p1 p2

let find rule_name =
  List.find ~f:(fun {name; _} -> Rule_name.equal (Mark.remove name) rule_name)

let find_exn rule_name ast = find rule_name ast |> Option.value_exn

let get_pos_exn (ast : ('ref, 'mark) t) (rule_name : Rule_name.t) : Pos.t =
  let rule_def = find_exn rule_name ast in
  Mark.pos rule_def.name

let has_applicable_on_namespace_tag rule_def =
  List.exists
    ~f:(function Make_namespace_applicable, _ -> true | _ -> false)
    rule_def.meta

let parents_applicable_on_namespace ast rule_name =
  Rule_name.parents rule_name
  |> List.filter_map ~f:(fun rule -> find rule ast)
  |> List.filter ~f:has_applicable_on_namespace_tag

let get_applicable_on_namespace_exn rule_def =
  List.find_exn
    ~f:(function Make_namespace_applicable, _ -> true | _ -> false)
    rule_def.meta

let get_context value =
  List.find_map
    ~f:(function Context this, _ -> Some this | _ -> None)
    value.chainable_mechanisms

let children (ast : resolved) parent_name =
  (* TODO: optimize list matching *)
  List.filter ast ~f:(fun {name; _} ->
      Mark.remove name |> Rule_name.parents
      |> List.exists ~f:(Rule_name.equal parent_name) )

let mk_rule_def ?(meta = []) ?(replace = []) ?(make_not_applicable = [])
    ?(make_applicable = []) name value module_id =
  {name; value; module_id; meta; replace; make_not_applicable; make_applicable}

let scale_ceiling scale = scale.ceiling

let scale_rate scale = scale.rate
