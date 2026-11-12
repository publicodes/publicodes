Simple reference in value:

  $ publicodes compile ./ok/simple -t debug_eval_tree -o -
  __b:
    if is_not_defined ctx_value
    then @b
    else ctx_value
  
  __b__a:
    if is_not_defined ctx_value
    then @b . a
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then get_context(b)
    else ctx_value
  
  b . a:
    if is_not_defined ctx_value
    then @b . c
    else ctx_value
  
  b . c:
    if is_not_defined ctx_value
    then @c
    else ctx_value
  
  c:
    if is_not_defined ctx_value
    then 5.
    else ctx_value

Should correctly resolve relative references by prioritizing direct children
over siblings:

  $ publicodes compile ./ok/relative-references -t debug_eval_tree -o -
  __a__b:
    if is_not_defined ctx_value
    then @a . b
    else ctx_value
  
  __a__c:
    if is_not_defined ctx_value
    then @a . c
    else ctx_value
  
  __b:
    if is_not_defined ctx_value
    then @b
    else ctx_value
  
  __d:
    if is_not_defined ctx_value
    then @d
    else ctx_value
  
  a:
    if is_not_defined ctx_value
    then (@a . b + @a . c) + @d
    else ctx_value
  
  a . b:
    if is_not_defined ctx_value
    then get_context(a . b)
    else ctx_value
  
  a . c:
    if is_not_defined ctx_value
    then get_context(a . c)
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then get_context(b)
    else ctx_value
  
  d:
    if is_not_defined ctx_value
    then get_context(d)
    else ctx_value
	b:
	  get_context(b)

	b . a:
	  @b . c

	b . c:
	  @c

	c:
	  5.

Should throw an error if a reference to an non-existing rule is made:

  $ publicodes compile ./error/unknown-reference/ -o -
  error[E020]: la règle `b` est introuvable dans le module courant
      ╒══ ./error/unknown-reference/main.publicodes:2:11
    1 │  a:
    2 │    valeur: b
      │            ^ règle introuvable
    3 │  
      = (aide) Ajoutez la règle `b` manquante
  
  [123]


Should show a suggestion for a rule name if a reference to a non-existing rule is made:

  $ publicodes compile ./error/suggestions/ -o -
  error[E020]: la règle `parnt` est introuvable dans le module courant
      ╒══ ./error/suggestions/rules.publicodes:7:7
    6 │  
    7 │  test: parnt
      │        ^^^^^ règle introuvable
    8 │  
    9 │  test2: refrence # should suggest `output . reference`
   10 │  
   11 │  parent:
      │  ˘˘˘˘˘˘ règle similaire `parent` définie ici
   12 │    valeur: parnt # parent rule should not be suggested
  
  error[E020]: la règle `refrence` est introuvable dans le module courant
      ╒══ ./error/suggestions/rules.publicodes:9:8
    4 │    avec:
    5 │      reference: 10
      │      ˘˘˘˘˘˘˘˘˘ règle similaire `output . reference` définie ici
    6 │  
    7 │  test: parnt
    8 │  
    9 │  test2: refrence # should suggest `output . reference`
      │         ^^^^^^^^ règle introuvable
   10 │  
  
  error[E020]: la règle `parnt` est introuvable dans le module courant
      ╒══ ./error/suggestions/rules.publicodes:12:11
   11 │  parent:
   12 │    valeur: parnt # parent rule should not be suggested
      │            ^^^^^ règle introuvable
   13 │  
      = (aide) Ajoutez la règle `parnt` manquante
  
  [123]
