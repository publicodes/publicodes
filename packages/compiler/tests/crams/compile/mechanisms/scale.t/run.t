Simple :

  $ publicodes compile ./simple -t debug_eval_tree -o -
  impôt sur le revenu:
    scale(if is_not_defined ctx_value
    then @revenu imposable
    else ctx_value, [[9807. €, 0. %], [27086. €, 14. %], [72617. €, 30. %], [153783. €, 41. %]], 45. %)
  
  revenu imposable:
    if is_not_defined ctx_value
    then 54126. €
    else ctx_value

Simple :

  $ publicodes compile ./typing -t debug_eval_tree -o -
  impôt sur le revenu:
    scale(if is_not_defined ctx_value
    then @revenu imposable
    else ctx_value, [[9807., 0. %], [27086., 14. %], [72617., 30. %], [153783., 41. %]], 45. %)
  
  revenu imposable:
    if is_not_defined ctx_value
    then 54126. €
    else ctx_value

Nak typing :

  $ publicodes compile ./nak_typing -t debug_eval_tree -o -
  
  E025 unités non compatibles [type error]
       ╒══  ./nak_typing/rules.publicodes:1:19 ══
     1 │ revenu imposable: 54126 €
       │                   ˘˘˘˘˘˘˘ unité: €
       ╒══  ./nak_typing/rules.publicodes:4:3 ══
     3 │   valeur: revenu imposable
     4 │   barème:
       │   ˘˘˘˘˘˘ unité: $
  
  [123]

Nak two remainings :

  $ publicodes compile ./nak_two_remaining -t debug_eval_tree -o -
  
  E017 mécanisme invalide [syntax error]
       ╒══  ./nak_two_remaining/rules.publicodes:9:7 ══
     8 │       plafond: 27086
     9 │     - taux: 20%
       │       ˘˘˘˘˘˘˘˘˘
   Hint: Un barème doit contenir « taux: » et «
         plafond: »
  [123]

Nak not percent :

  $ publicodes compile ./nak_not_percent -t debug_eval_tree -o -
  
  E025 unités non compatibles [type error]
       ╒══  ./nak_not_percent/rules.publicodes:5:13 ══
     4 │   barème:
     5 │     - taux: 20 €
       │             ˘˘˘˘ unité: %
       ╒══  ./nak_not_percent/rules.publicodes:5:13 ══
     4 │   barème:
     5 │     - taux: 20 €
       │             ˘˘˘˘ unité: €
  
  [123]
