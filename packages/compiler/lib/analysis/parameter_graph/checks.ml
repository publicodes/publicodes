open Utils.Output

let mk_and_checks ast ~dependency_graph =
  let graph = Rule_graph.mk ast ~dependency_graph in
  let logs = [] in
  break ~logs graph
