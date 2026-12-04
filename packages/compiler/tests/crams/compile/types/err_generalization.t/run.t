# FIXME: should point to the inferred pos for the replacement rule.
Should raise an error:

  $ publicodes compile ./input/ -o -
  
  E041
  l'exposant d'une puissance ne devrait pas avoir d'unité [type
  error]
       ╒══  ./input/rules.publicodes:3:19 ══
     2 │   public: oui
     3 │   valeur: 10 l ** 2 kg
       │                   ˘˘˘˘ unité: kg
  
  
  E041
  l'exposant d'une puissance ne devrait pas avoir d'unité [type
  error]
       ╒══  ./input/rules.publicodes:7:19 ══
     6 │   public: oui
     7 │   valeur: 10 l ** exponent
       │                   ˘˘˘˘˘˘˘˘ unité: kg
       ╒══  ./input/rules.publicodes:10:7 ══
     9 │     exponent:
    10 │       par défaut: 10 kg
       │       ˘˘˘˘˘˘˘˘˘˘˘ définie ici
  
  
  E041
  l'exposant d'une puissance ne devrait pas avoir d'unité [type
  error]
       ╒══  ./input/rules.publicodes:14:19 ══
    13 │   public: oui
    14 │   valeur: 10 l ** exponent
       │                   ˘˘˘˘˘˘˘˘ unité: kg
  
  
  E041
  l'exposant d'une puissance ne devrait pas avoir d'unité [type
  error]
       ╒══  ./input/rules.publicodes:24:19 ══
    23 │   public: oui
    24 │   valeur: 10 l ** exponent
       │                   ˘˘˘˘˘˘˘˘ unité: kg
       ╒══  ./input/rules.publicodes:26:15 ══
    25 │   contexte:
    26 │     exponent: 10 kg
       │               ˘˘˘˘˘ définie ici
  
  [123]
