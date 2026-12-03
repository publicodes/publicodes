Should correctly transform `applicable si` mechanism:

  $ publicodes compile ./applicable_if -t debug_eval_tree -o -
  condition:
    if is_not_defined ctx_value
    then get_context(condition)
    else ctx_value
  
  test:
    if (is_not_defined @condition) || ((@condition = false) || (@condition = not_applicable))
    then not_applicable
    else if is_not_defined ctx_value
      then 10.
      else ctx_value

Should correctly transform `est applicable` mechanism:

  $ publicodes compile ./is_applicable -t debug_eval_tree -o -
  a:
    if is_not_defined ctx_value
    then @b != not_applicable
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then 10.
    else ctx_value

Should correctly transform `est non applicable` mechanism:

  $ publicodes compile ./is_not_applicable	 -t debug_eval_tree -o -
  a:
    if is_not_defined ctx_value
    then @b = not_applicable
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then 10.
    else ctx_value

Should correctly transform `non applicable si` mechanism:

  $ publicodes compile ./not_applicable_if -t debug_eval_tree -o -
  condition:
    if is_not_defined ctx_value
    then get_context(condition)
    else ctx_value
  
  test:
    if (is_not_defined @condition) || ((@condition = false) || (@condition = not_applicable))
    then if is_not_defined ctx_value
      then 10.
      else ctx_value
    else not_applicable

No cycle with "rend la branche applicable":
  $ publicodes compile ./namespace_cycle/ -t debug_eval_tree -o -
  a:
    if (is_not_defined @a . absent) || ((@a . absent = false) || (@a . absent = not_applicable))
    then if is_not_defined ctx_value
      then @a . present
      else ctx_value
    else not_applicable
  
  a . absent:
    if is_not_defined ctx_value
    then false
    else ctx_value
  
  a . present:
    if is_not_defined ctx_value
    then true
    else ctx_value
