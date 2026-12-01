should correctly handle precedence for binary operators:

  $ publicodes compile ./input -t debug_eval_tree -o -
  addition:
    if is_not_defined ctx_value
    then (10. + 5.) + 8.
    else ctx_value
  
  addition with mul:
    if is_not_defined ctx_value
    then 10. + (10. * 2.)
    else ctx_value
  
  division:
    if is_not_defined ctx_value
    then get_context(division)
    else ctx_value
  
  division . division:
    if is_not_defined ctx_value
    then (100. / 2.) / 2.
    else ctx_value
  
  division . mixed:
    if is_not_defined ctx_value
    then ((100. /% 2.) // 4.) / 8.
    else ctx_value
  
  division . modulo:
    if is_not_defined ctx_value
    then (100. /% 2.) /% 2.
    else ctx_value
  
  division . quotient:
    if is_not_defined ctx_value
    then (100. // 2.) // 2.
    else ctx_value
  
  power:
    if is_not_defined ctx_value
    then 2. ** (3. ** 2.)
    else ctx_value
  
  power with mul:
    if is_not_defined ctx_value
    then 2. * (3. ** 2.)
    else ctx_value
  
  substraction with div 2:
    if is_not_defined ctx_value
    then (10. / 10.) - 2.
    else ctx_value
