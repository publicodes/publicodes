Valid parenthesis expression :

  $ publicodes compile simple -t debug_eval_tree -o -
  a:
    if is_not_defined ctx_value
    then 4.5
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then 4.5 + 3.
    else ctx_value
  
  c:
    if is_not_defined ctx_value
    then 4.
    else ctx_value
  
  d:
    if is_not_defined ctx_value
    then 4. + 5.
    else ctx_value
  
  e:
    if is_not_defined ctx_value
    then - 3.
    else ctx_value
  
  f:
    if is_not_defined ctx_value
    then - 4. - 3.
    else ctx_value

Invalid parenthesis expression :

  $ publicodes compile missing -t debug_eval_tree -o -
  error[E008]: caractère invalide
      ╒══ missing/rules.publicodes:1:5
    1 │  a: (
      │      ^ caractère invalide
    2 │  b: 4 ()
  
  error[E002]: mot clé inattendu : Tokens.LPAREN
      ╒══ missing/rules.publicodes:2:6
    1 │  a: (
    2 │  b: 4 ()
      │       ^ mot clé inattendu : Tokens.LPAREN
    3 │  c: 6)
  
  error[E002]: mot clé inattendu : Tokens.RPAREN
      ╒══ missing/rules.publicodes:3:5
    2 │  b: 4 ()
    3 │  c: 6)
      │      ^ mot clé inattendu : Tokens.RPAREN
    4 │  d: (4 + (3 * 2) - 4)
  
  [123]
