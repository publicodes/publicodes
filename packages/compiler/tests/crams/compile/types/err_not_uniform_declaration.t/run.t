Handle all parsed enumerables:

  $ publicodes compile ./input/ -o - | ../../../scripts/get_rule_types.awk
  
  E023 types non cohérents entre eux [type error]
       ╒══  ./input/rules.publicodes:4:9 ══
     3 │     une possibilité:
     4 │       - 10
       │         ˘˘ est le nombre 10.
       ╒══  ./input/rules.publicodes:5:9 ══
     4 │       - 10
     5 │       - "test"
       │         ˘˘˘˘˘˘ est le texte "test"
  
