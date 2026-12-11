Ok :
  $ publicodes compile -t debug_eval_tree ok_simple -o -
  __a:
    if is_not_defined ctx_value
    then @a
    else ctx_value
  
  __b:
    if is_not_defined ctx_value
    then @b
    else ctx_value
  
  a:
    if is_not_defined ctx_value
    then @b + 10.
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then root_finding(@b, [@a], -1000000., 100000000., 0.1)
    else ctx_value

Ok :
  $ publicodes compile -t debug_eval_tree ok_verbose -o -
  __a:
    if is_not_defined ctx_value
    then @a
    else ctx_value
  
  __b:
    if is_not_defined ctx_value
    then @b
    else ctx_value
  
  a:
    if is_not_defined ctx_value
    then @b + 10.
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then root_finding(@b, [@a], 0., 100000., 0.001)
    else ctx_value

Ok :
  $ publicodes compile -t debug_eval_tree ok_array -o -
  __a:
    if is_not_defined ctx_value
    then @a
    else ctx_value
  
  __b:
    if is_not_defined ctx_value
    then @b
    else ctx_value
  
  a:
    if is_not_defined ctx_value
    then @b + 10.
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then root_finding(@b, [@a], -1000000., 100000000., 0.1)
    else ctx_value

Ok :
  $ publicodes compile -t debug_eval_tree ok_context_1 -o -
  __a:
    if is_not_defined ctx_value
    then @a
    else ctx_value
  
  __b:
    if is_not_defined ctx_value
    then @b
    else ctx_value
  
  __c:
    if is_not_defined ctx_value
    then @c
    else ctx_value
  
  __d:
    if is_not_defined ctx_value
    then @d
    else ctx_value
  
  a:
    with: {
      b = 10.
    } in
    if is_not_defined ctx_value
    then ((@b + @c) + @d) + 10.
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then get_context(b)
    else ctx_value
  
  c:
    if is_not_defined ctx_value
    then get_context(c)
    else ctx_value
  
  d:
    with: {
      c = 10.
    } in
    if is_not_defined ctx_value
    then root_finding(@d, [@a], 0., 100000., 0.1)
    else ctx_value

Ok :
  $ publicodes compile -t debug_eval_tree ok_context_2 -o -
  __b:
    if is_not_defined ctx_value
    then @b
    else ctx_value
  
  __c:
    if is_not_defined ctx_value
    then @c
    else ctx_value
  
  a:
    with: {
      c = 15.
    } in
    if is_not_defined ctx_value
    then @c + 10.
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then @c + 10.
    else ctx_value
  
  c:
    if is_not_defined ctx_value
    then root_finding(@c, [@b], 0., 100000., 0.1)
    else ctx_value

Ok :
  $ publicodes compile --default-to-public ok_params -o - | ../../../scripts/get_params.awk
    'a':
      params: ['b',
               'd',
               'e'],
    'c':
      params: ['a',
               'b',
               'e'],
    'b':
      params: ['a',
               'd',
               'e'],
    'd':
      params: ['a',
               'b',
               'e'],
    'e':
      params: ['e'],
    'f':
      params: ['b',
               'd',
               'e'],
    'g':
      params: ['a',
               'b',
               'e'],

Nak not root :
  $ publicodes compile ./err_not_root/ -o - | ../../../scripts/get_functions.awk
  
  E020 cette règle n'existe pas [syntax error]
       ╒══  ./err_not_root/rules.publicodes:1:4 ══
     1 │ a: b + 10
       │    ˘
   Hint: Ajoutez la règle `b` manquante
   Hint: Vérifiez les erreurs de typos dans le nom de la
         règle
  
  E017 mécanisme invalide [syntax error]
       ╒══  ./err_not_root/rules.publicodes:4:5 ══
     3 │   valeur:
     4 │     inversion numérique:
       │     ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: Ce mécanisme ne peut se trouver qu'à la racine
         d'une rêgle.

Nak not used :
  $ publicodes compile ./err_not_used/ -o - | ../../../scripts/get_functions.awk
  
  E042
  la règle 'should be self referenced . a' fournie pour résoudre l'inversion numérique ne dépends pas en retour de la règle 'should be self referenced'
  [syntax error]
       ╒══  ./err_not_used/rules.publicodes:4:9 ══
     3 │     avec:
     4 │       - a
       │         ˘
  
  
  E042
  la règle 'should be real dep . a' fournie pour résoudre l'inversion numérique ne dépends pas en retour de la règle 'should be real dep'
  [syntax error]
       ╒══  ./err_not_used/rules.publicodes:11:9 ══
    10 │     avec:
    11 │       - a
       │         ˘
  

Nak real cycle:
  $ publicodes compile ./err_real_cycle/ -o - | ../../../scripts/get_functions.awk
  
  E027 cycle de dépendance détecté [cycle warning]
       ╒══  ./err_real_cycle/rules.publicodes:2:11 ══
     1 │ a:
     2 │   valeur: b + 10
       │           ˘ règle 'b' référencée ici
       ╒══  ./err_real_cycle/rules.publicodes:9:12 ══
     8 │     max: 100000
     9 │   plafond: a # real cycle
       │            ˘ règle 'a' référencée de nouveau
  
Should correctly report invalid fields:

  $ publicodes compile ./err_invalid_fields/ -o -
  
  E017 mécanisme invalide [syntax error]
       ╒══  ./err_invalid_fields/rules.publicodes:7:5 ══
     6 │     max: 100000
     7 │     tolerance: 0.001
       │     ˘˘˘˘˘˘˘˘˘
   Hint: La clé `tolerance` n'est pas valide
  
  E017 mécanisme invalide [syntax error]
       ╒══  ./err_invalid_fields/rules.publicodes:13:5 ══
    12 │   inversion numérique:
    13 │     min: 0
       │     ˘˘˘˘˘˘
    14 │     max: 100000
       │ ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
    15 │     tolérance: 0.001
       │ ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: clef `avec` attendue
  
  E015 mauvaise valeure [syntax error]
       ╒══  ./err_invalid_fields/rules.publicodes:21:10 ══
    20 │       - a
    21 │     max: oui
       │          ˘˘˘
   Hint: valeure flotante invalide
  
  E015 mauvaise valeure [syntax error]
       ╒══  ./err_invalid_fields/rules.publicodes:22:10 ══
    21 │     max: oui
    22 │     min: oui
       │          ˘˘˘
   Hint: valeure flotante invalide
  
  E015 mauvaise valeure [syntax error]
       ╒══  ./err_invalid_fields/rules.publicodes:23:16 ══
    22 │     min: oui
    23 │     tolérance: "valeur"
       │                ˘˘˘˘˘˘˘˘
   Hint: valeure flotante invalide
  [123]
