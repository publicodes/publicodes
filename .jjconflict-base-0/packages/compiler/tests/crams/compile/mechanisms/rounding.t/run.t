Bad types for arrondi :
  $ publicodes compile type_error -t debug_eval_tree -o -
  
  E022 type invalide détecté [type error]
       ╒══  type_error/rules.publicodes:2:12 ══
     1 │ a:
     2 │   arrondi: "non"
       │            ˘˘˘˘˘ est le texte "non"
   Hint: arrondi doit être un nombre ou un booléen
  
  E022 type invalide détecté [type error]
       ╒══  type_error/rules.publicodes:6:12 ══
     5 │ b:
     6 │   arrondi: 01/2025
       │            ˘˘˘˘˘˘˘ est la date 2025-01
   Hint: arrondi doit être un nombre ou un booléen
  
  E025 unités non compatibles [type error]
       ╒══  type_error/rules.publicodes:9:11 ══
     8 │ c:
     9 │   valeur: 4 $
       │           ˘˘˘ unité: $
       ╒══  type_error/rules.publicodes:10:12 ══
     9 │   valeur: 4 $
    10 │   arrondi: 0.1 €
       │            ˘˘˘˘˘ unité: €
  
  
  E014 valeur manquante [syntax error]
       ╒══  type_error/rules.publicodes:14:11 ══
    13 │   valeur: 5€
    14 │   arrondi:
       │            valeur attendue ici
  
  
  E022 type invalide détecté [type error]
       ╒══  type_error/rules.publicodes:14:11 ══
    13 │   valeur: 5€
    14 │   arrondi:
       │            est n'importe quelle valeur
   Hint: arrondi doit être un nombre ou un booléen
  
  E022 type invalide détecté [type error]
       ╒══  type_error/rules.publicodes:19:12 ══
    18 │   valeur: 5€
    19 │   arrondi: x
       │            ˘ est n'importe quelle valeur
   Hint: arrondi doit être un nombre ou un booléen
  [123]



Ok arrondi :
  $ publicodes compile ok -t debug_eval_tree -o -
  __a:
    if is_not_defined ctx_value
    then @a
    else ctx_value
  
  __c:
    if is_not_defined ctx_value
    then @c
    else ctx_value
  
  __est arrondi:
    if is_not_defined ctx_value
    then @est arrondi
    else ctx_value
  
  a:
    round to: if true
      then 1.
      else not_applicable
    if is_not_defined ctx_value
    then get_context(a)
    else ctx_value
  
  arrondi à la dizaine:
    round to: 10.
    if is_not_defined ctx_value
    then 33.4167
    else ctx_value
  
  b:
    round down to: 5. €
    if is_not_defined ctx_value
    then 43. €
    else ctx_value
  
  c:
    round up to: 10. ** (- 4. décimales)
    if is_not_defined ctx_value
    then get_context(c)
    else ctx_value
  
  d:
    round to: if (is_not_defined @est arrondi) || ((@est arrondi = false) || (@est arrondi = not_applicable))
      then not_applicable
      else 0.1
    if is_not_defined ctx_value
    then 4.65 €
    else ctx_value
  
  est arrondi:
    if is_not_defined ctx_value
    then get_context(est arrondi)
    else ctx_value
