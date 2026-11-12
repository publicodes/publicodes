val transform :
     ?undefined:Shared.Typ.t option Tree.naked_value
  -> ?is_root:bool
  -> Shared.Shared_ast.typed_value
  -> Shared.Typ.t option Tree.value
(* [transform ?is_root value]: transform the typed value node to an eval tree
   node. is_root is used to indicate that the node value concerns the root
   of a rule, or a nested value. (default false). *)
