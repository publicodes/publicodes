should correctly parse power:

  $ publicodes compile ./input/ -o - -t debug_eval_tree
  right associativity:
    if is_not_defined ctx_value
    then 2. ** (4. ** 8.)
    else ctx_value
  
  simple power:
    if is_not_defined ctx_value
    then 2. ** 10.
    else ctx_value
