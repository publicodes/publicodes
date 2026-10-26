Simple :
  $ publicodes compile -t debug_eval_tree ok_simple -o -
  x:
    resolve_circular: x in
    if is_not_defined ctx_value
    then (4. * @x) - 5.
    else ctx_value

Ok with context, ctx comes first :
  $ publicodes compile -t debug_eval_tree ok_with_ctx -o -
  __b:
    if is_not_defined ctx_value
    then @b
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then get_context(b)
    else ctx_value
  
  x:
    with: {
      b = 30.
    } in
    resolve_circular: x in
    if is_not_defined ctx_value
    then ((4. * @x) - 5.) + @b
    else ctx_value

Nak overriden, ctx fails :
  $ publicodes compile -t debug_eval_tree nak_overriden -o -
  
  E038
  certaines règles du contexte sont non utilisées [syntax error]
       ╒══  nak_overriden/rules.publicodes:5:5 ══
     4 │   contexte:
     5 │     x: 2
       │     ˘ contexte inutilisé
  
  [123]

Nak type :
  $ publicodes compile -t debug_eval_tree nak_type -o -
  
  E023 types non cohérents entre eux [type error]
       ╒══  nak_type/rules.publicodes:3:9 ══
     2 │   valeur: x
     3 │   type: texte
       │         ˘˘˘˘˘ est un texte
       ╒══  nak_type/rules.publicodes:4:3 ══
     3 │   type: texte
     4 │   résoudre la référence circulaire: oui
       │   ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘ est un nombre
  
  [123]
