Bad types for arrondi :
  $ publicodes compile type_error -t debug_eval_tree -o -
  
  E011 tableau attendu [syntax error]
       ╒══  type_error/rules.publicodes:2:18 ══
     1 │ a:
     2 │   le maximum de: non
       │                  ˘˘˘
  
  
  E025 unités non compatibles [type error]
       ╒══  type_error/rules.publicodes:7:7 ══
     6 │   le maximum de:
     7 │     - 5 €
       │       ˘˘˘ unité: €
       ╒══  type_error/rules.publicodes:8:7 ══
     7 │     - 5 €
     8 │     - 4 tomates
       │       ˘˘˘˘˘˘˘˘˘ unité: tomates
  
  
  E014 valeur manquante [syntax error]
       ╒══  type_error/rules.publicodes:12:6 ══
    11 │   le maximum de:
    12 │     -
       │       valeur attendue ici
  
  [123]



Ok arrondi :
  $ publicodes compile ok -t debug_eval_tree -o -
  a:
    if is_not_defined ctx_value
    then (5. max 4.) max 3.
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then 1.
    else ctx_value
  
  c:
    if is_not_defined ctx_value
    then 5. max ((((((((3. * 2.) max 1.) max 2.) max 3. €) max 4.) max 5.) max 6.) max 122.)
    else ctx_value
