Simple :

  $ publicodes compile ./simple -t debug_eval_tree -o -
  impôt sur le revenu:
    if if is_not_defined ctx_value
      then @revenu imposable
      else ctx_value != not_applicable
    then (((if (9807. € != not_applicable) && (0. % != not_applicable)
      then (0. % / 100.) * (0. max ((9807. € - 0.) min (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - 0.)))
      else 0. + if (27086. € != not_applicable) && (14. % != not_applicable)
      then (14. % / 100.) * (0. max ((27086. € - if (9807. € != not_applicable) && (0. % != not_applicable)
        then 9807. €
        else 0.) min (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - if (9807. € != not_applicable) && (0. % != not_applicable)
        then 9807. €
        else 0.)))
      else 0.) + if (72617. € != not_applicable) && (30. % != not_applicable)
      then (30. % / 100.) * (0. max ((72617. € - (if (27086. € != not_applicable) && (14. % != not_applicable)
        then 27086. €
        else 0. max if (9807. € != not_applicable) && (0. % != not_applicable)
        then 9807. €
        else 0.)) min (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - (if (27086. € != not_applicable) && (14. % != not_applicable)
        then 27086. €
        else 0. max if (9807. € != not_applicable) && (0. % != not_applicable)
        then 9807. €
        else 0.))))
      else 0.) + if (153783. € != not_applicable) && (41. % != not_applicable)
      then (41. % / 100.) * (0. max ((153783. € - ((if (72617. € != not_applicable) && (30. % != not_applicable)
        then 72617. €
        else 0. max if (27086. € != not_applicable) && (14. % != not_applicable)
        then 27086. €
        else 0.) max if (9807. € != not_applicable) && (0. % != not_applicable)
        then 9807. €
        else 0.)) min (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - ((if (72617. € != not_applicable) && (30. % != not_applicable)
        then 72617. €
        else 0. max if (27086. € != not_applicable) && (14. % != not_applicable)
        then 27086. €
        else 0.) max if (9807. € != not_applicable) && (0. % != not_applicable)
        then 9807. €
        else 0.))))
      else 0.) + if 45. % != not_applicable
      then (45. % / 100.) * (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - (((if (9807. € != not_applicable) && (0. % != not_applicable)
        then 9807. €
        else 0. max if (27086. € != not_applicable) && (14. % != not_applicable)
        then 27086. €
        else 0.) max if (72617. € != not_applicable) && (30. % != not_applicable)
        then 72617. €
        else 0.) max if (153783. € != not_applicable) && (41. % != not_applicable)
        then 153783. €
        else 0.))
      else 0.
    else not_applicable
  
  revenu imposable:
    if is_not_defined ctx_value
    then 54126. €
    else ctx_value

Simple :

  $ publicodes compile ./typing -t debug_eval_tree -o -
  impôt sur le revenu:
    if if is_not_defined ctx_value
      then @revenu imposable
      else ctx_value != not_applicable
    then (((if (9807. != not_applicable) && (0. % != not_applicable)
      then (0. % / 100.) * (0. max ((9807. - 0.) min (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - 0.)))
      else 0. + if (27086. != not_applicable) && (14. % != not_applicable)
      then (14. % / 100.) * (0. max ((27086. - if (9807. != not_applicable) && (0. % != not_applicable)
        then 9807.
        else 0.) min (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - if (9807. != not_applicable) && (0. % != not_applicable)
        then 9807.
        else 0.)))
      else 0.) + if (72617. != not_applicable) && (30. % != not_applicable)
      then (30. % / 100.) * (0. max ((72617. - (if (27086. != not_applicable) && (14. % != not_applicable)
        then 27086.
        else 0. max if (9807. != not_applicable) && (0. % != not_applicable)
        then 9807.
        else 0.)) min (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - (if (27086. != not_applicable) && (14. % != not_applicable)
        then 27086.
        else 0. max if (9807. != not_applicable) && (0. % != not_applicable)
        then 9807.
        else 0.))))
      else 0.) + if (153783. != not_applicable) && (41. % != not_applicable)
      then (41. % / 100.) * (0. max ((153783. - ((if (72617. != not_applicable) && (30. % != not_applicable)
        then 72617.
        else 0. max if (27086. != not_applicable) && (14. % != not_applicable)
        then 27086.
        else 0.) max if (9807. != not_applicable) && (0. % != not_applicable)
        then 9807.
        else 0.)) min (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - ((if (72617. != not_applicable) && (30. % != not_applicable)
        then 72617.
        else 0. max if (27086. != not_applicable) && (14. % != not_applicable)
        then 27086.
        else 0.) max if (9807. != not_applicable) && (0. % != not_applicable)
        then 9807.
        else 0.))))
      else 0.) + if 45. % != not_applicable
      then (45. % / 100.) * (if is_not_defined ctx_value
        then @revenu imposable
        else ctx_value - (((if (9807. != not_applicable) && (0. % != not_applicable)
        then 9807.
        else 0. max if (27086. != not_applicable) && (14. % != not_applicable)
        then 27086.
        else 0.) max if (72617. != not_applicable) && (30. % != not_applicable)
        then 72617.
        else 0.) max if (153783. != not_applicable) && (41. % != not_applicable)
        then 153783.
        else 0.))
      else 0.
    else not_applicable
  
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
