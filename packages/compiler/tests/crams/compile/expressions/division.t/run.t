Simple base type (bool, number, date) :

  $ publicodes compile base  -t debug_eval_tree -o -
  both:
    if is_not_defined ctx_value
    then (5. // 3.) + (5. /% 3.)
    else ctx_value
  
  division:
    if is_not_defined ctx_value
    then 5. // 3.
    else ctx_value
  
  modulo:
    if is_not_defined ctx_value
    then 5. /% 3.
    else ctx_value
  
  multiple-inline-division:
    if is_not_defined ctx_value
    then (10. / 2.) / 2.
    else ctx_value
