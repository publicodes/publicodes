Tableau non fermé

  $ publicodes compile input
  
  E018 expression invalide [lexer error]
       ╒══  input/rules.publicodes:1:18 ══
     1 │ negative float: 1.-2
       │                  ˘
  
  
  E018 expression invalide [lexer error]
       ╒══  input/rules.publicodes:3:30 ══
     2 │ 
     3 │ inconsistent underscore: 1234_567
       │                              ˘
  
  
  E018 expression invalide [lexer error]
       ╒══  input/rules.publicodes:5:29 ══
     4 │ 
     5 │ inconsistent underscore 2: 1_23
       │                             ˘
  
  
  E025 unités non compatibles [type error]
       ╒══  input/rules.publicodes:8:11 ══
     7 │ chained scientific:
     8 │   valeur: 1E2E3
       │           ˘˘˘˘˘ unité: E3
       ╒══  input/rules.publicodes:9:10 ══
     8 │   valeur: 1E2E3
     9 │   unité: €
       │          ˘ unité: €
  
  [123]
