open Utils
open Output.Let_syntax
module Dependency_graph = Dependency_graph
module Inline_replacements = Inline_replacements
module Replacement_graph = Replacement_graph
module Parameter_hash = Parameter_hash

type t =
  { replacement_graph: Replacement_graph.t
  ; make_not_applicable_graph: Replacement_graph.t
  ; make_applicable_graph: Replacement_graph.t
  ; parameter_hash: Parameter_hash.t }

let mk_and_checks resolved_ast =
  let* {replacement_graph; make_not_applicable_graph; make_applicable_graph} =
    Replacement_graph.mk_and_checks resolved_ast
  in
  let* dependency_graph =
    Dependency_graph.mk_and_checks resolved_ast ~replacement_graph
      ~make_not_applicable_graph
  in
  let* parameter_hash =
    Parameter_hash.mk_and_checks resolved_ast ~dependency_graph
  in
  Output.return
    { replacement_graph
    ; make_not_applicable_graph
    ; make_applicable_graph
    ; parameter_hash }

let extract_outputs = Extract_outputs.extract_outputs
