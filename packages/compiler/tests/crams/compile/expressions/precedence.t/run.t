should correctly handle precedence for binary operators:

  $ publicodes compile ./input -t debug_eval_tree -o -
  __boolean comparisons__ref1:
    if is_not_defined ctx_value
    then @boolean comparisons . ref1
    else ctx_value
  
  __boolean comparisons__ref2:
    if is_not_defined ctx_value
    then @boolean comparisons . ref2
    else ctx_value
  
  __boolean comparisons__ref3:
    if is_not_defined ctx_value
    then @boolean comparisons . ref3
    else ctx_value
  
  __division:
    if is_not_defined ctx_value
    then @division
    else ctx_value
  
  __equality:
    if is_not_defined ctx_value
    then @equality
    else ctx_value
  
  addition:
    if is_not_defined ctx_value
    then (10. + 5.) + 8.
    else ctx_value
  
  addition with comparison:
    if is_not_defined ctx_value
    then (10. + 2.) < (10. * 2.)
    else ctx_value
  
  addition with mul:
    if is_not_defined ctx_value
    then 10. + (10. * 2.)
    else ctx_value
  
  all the precedences:
    if is_not_defined ctx_value
    then ((true = (10. < 20.)) = false) != ((10. + (2. ** 2.)) < 20.)
    else ctx_value
  
  boolean comparisons:
    if is_not_defined ctx_value
    then (@boolean comparisons . ref1 < @boolean comparisons . ref2) < @boolean comparisons . ref3
    else ctx_value
  
  boolean comparisons . ref1:
    if is_not_defined ctx_value
    then get_context(boolean comparisons . ref1)
    else ctx_value
  
  boolean comparisons . ref2:
    if is_not_defined ctx_value
    then get_context(boolean comparisons . ref2)
    else ctx_value
  
  boolean comparisons . ref3:
    if is_not_defined ctx_value
    then get_context(boolean comparisons . ref3)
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
  
  equality:
    if is_not_defined ctx_value
    then get_context(equality)
    else ctx_value
  
  equality . simple:
    if is_not_defined ctx_value
    then (10. = 2.) != false
    else ctx_value
  
  equality . with comparison:
    if is_not_defined ctx_value
    then (20. < 10.) = (10. > 20.)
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
