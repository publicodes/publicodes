open Utils
open Shared

val extract_outputs :
     Rule_parameters.t
  -> Shared_ast.typed
  -> warn_types:bool
  -> Model_output.t list Output.t
