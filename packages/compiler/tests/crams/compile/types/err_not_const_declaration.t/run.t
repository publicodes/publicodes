Handle all parsed enumerables:

  $ publicodes compile ./input/ -o - | ../../../scripts/get_rule_types.awk
  
  E015 valeur litérale invalide [syntax error]
       ╒══  ./input/rules.publicodes:5:9 ══
     4 │       - "foo"
     5 │       - b
       │         ˘
   Hint: Une valeur litérale est attendue ici.
         Manque-t-il des parenthèses ?
