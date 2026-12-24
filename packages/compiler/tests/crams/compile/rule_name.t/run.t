valid rule name :

  $ publicodes compile nom  -t debug_eval_tree -o -
  __a:
    if is_not_defined ctx_value
    then @a
    else ctx_value
  
  __arrondi à 0.5 près:
    if is_not_defined ctx_value
    then @arrondi à 0.5 près
    else ctx_value
  
  __arrondi à 2 décimales:
    if is_not_defined ctx_value
    then @arrondi à 2 décimales
    else ctx_value
  
  __arrondi à l'unité:
    if is_not_defined ctx_value
    then @arrondi à l'unité
    else ctx_value
  
  __garde-côte:
    if is_not_defined ctx_value
    then @garde-côte
    else ctx_value
  
  __scénario T+3°C:
    if is_not_defined ctx_value
    then @scénario T+3°C
    else ctx_value
  
  a:
    if is_not_defined ctx_value
    then get_context(a)
    else ctx_value
  
  arrondi à 0.5 près:
    if is_not_defined ctx_value
    then get_context(arrondi à 0.5 près)
    else ctx_value
  
  arrondi à 2 décimales:
    if is_not_defined ctx_value
    then get_context(arrondi à 2 décimales)
    else ctx_value
  
  arrondi à l'unité:
    if is_not_defined ctx_value
    then get_context(arrondi à l'unité)
    else ctx_value
  
  garde-côte:
    if is_not_defined ctx_value
    then get_context(garde-côte)
    else ctx_value
  
  scénario T+3°C:
    if is_not_defined ctx_value
    then get_context(scénario T+3°C)
    else ctx_value

missing parent :
  $ publicodes compile 'parent manquant' -t debug_eval_tree -o -
  
  E019 règle parente manquante [syntax error]
       ╒══  parent manquant/rules.publicodes:1:1 ══
     1 │ a . b:
       │ ˘˘˘˘˘
   Hint: Ajoutez la règle parente `a` manquante
  [123]
