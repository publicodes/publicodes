open Utils
open Output.Let_syntax
module Dependency_graph = Dependency_graph
module Inline_replacements = Inline_replacements
module Replacement_graph = Replacement_graph
module Parameter_graph = Parameter_graph

type t =
  { replacement_graph: Replacement_graph.t
  ; make_not_applicable_graph: Replacement_graph.t
  ; make_applicable_graph: Replacement_graph.t
  ; dependency_graph: Dependency_graph.t
  ; parameter_graph: Parameter_graph.t }

let mk_and_checks resolved_ast =
  let* {replacement_graph; make_not_applicable_graph; make_applicable_graph} =
    Replacement_graph.mk_and_checks resolved_ast
  in
  let* dependency_graph =
    Dependency_graph.mk_and_checks resolved_ast ~replacement_graph
      ~make_not_applicable_graph
  in
  let* parameter_graph =
    Parameter_graph.mk_and_checks resolved_ast ~dependency_graph
  in
  Output.return
    { replacement_graph
    ; make_not_applicable_graph
    ; make_applicable_graph
    ; dependency_graph
    ; parameter_graph }

let extract_outputs = Extract_outputs.extract_outputs
