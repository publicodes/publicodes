open Utils.Output

let mk_and_checks ast ~dependency_graph =
  let hash = Rule_hash.mk ast ~dependency_graph in
  let logs = [] in
  break ~logs hash
