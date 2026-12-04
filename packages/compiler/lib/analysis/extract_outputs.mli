open Utils
open Shared

val extract_outputs :
     Parameter_graph.t
  -> ast:Shared_ast.typed
  -> warn_types:bool
  -> Model_output.t list Output.t
