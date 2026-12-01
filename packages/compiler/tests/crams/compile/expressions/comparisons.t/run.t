cannot compare boolean and numbers:

  $ publicodes compile ./error/ -o - -t debug_eval_tree
  
  E023 types non cohérents entre eux [type error]
       ╒══  ./error/rules.publicodes:10:19 ══
     9 │   avec:
    10 │     greater than: 10 > 5 > 2
       │                   ˘˘˘˘˘˘˘ est un booléan
       ╒══  ./error/rules.publicodes:10:28 ══
     9 │   avec:
    10 │     greater than: 10 > 5 > 2
       │                            ˘ est le nombre 2.
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  ./error/rules.publicodes:11:16 ══
    10 │     greater than: 10 > 5 > 2
    11 │     less than: 10 < 5 < 2
       │                ˘˘˘˘˘˘˘ est un booléan
       ╒══  ./error/rules.publicodes:11:25 ══
    10 │     greater than: 10 > 5 > 2
    11 │     less than: 10 < 5 < 2
       │                         ˘ est le nombre 2.
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  ./error/rules.publicodes:12:28 ══
    11 │     less than: 10 < 5 < 2
    12 │     greater than or equal: 10 >= 5 >= 2
       │                            ˘˘˘˘˘˘˘˘ est un booléan
       ╒══  ./error/rules.publicodes:12:39 ══
    11 │     less than: 10 < 5 < 2
    12 │     greater than or equal: 10 >= 5 >= 2
       │                                       ˘ est le nombre 2.
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  ./error/rules.publicodes:13:25 ══
    12 │     greater than or equal: 10 >= 5 >= 2
    13 │     less than or equal: 10 <= 5 <= 2
       │                         ˘˘˘˘˘˘˘˘ est un booléan
       ╒══  ./error/rules.publicodes:13:36 ══
    12 │     greater than or equal: 10 >= 5 >= 2
    13 │     less than or equal: 10 <= 5 <= 2
       │                                    ˘ est le nombre 2.
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  ./error/rules.publicodes:14:12 ══
    13 │     less than or equal: 10 <= 5 <= 2
    14 │     mixed: 10 > 5 < 2 >= 1 <= 0
       │            ˘˘˘˘˘˘˘ est un booléan
       ╒══  ./error/rules.publicodes:14:21 ══
    13 │     less than or equal: 10 <= 5 <= 2
    14 │     mixed: 10 > 5 < 2 >= 1 <= 0
       │                     ˘˘ est le nombre 2.
  
  [123]
