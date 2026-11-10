
Simple multiplication without unit :
  $ publicodes compile -o - -t debug_eval_tree simple-multiplication-without-unit
  a:
    if is_not_defined ctx_value
    then 5. €
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then 3. * @a
    else ctx_value
  
  c:
    if is_not_defined ctx_value
    then @b + 4. $
    else ctx_value

Simple addition unit with unit :

  $ publicodes compile simple-addition
  
  E025 unités non compatibles [type error]
       ╒══  simple-addition/rules.publicodes:1:20 ══
     1 │ simple expression: 12€ + 5$
       │                    ˘˘˘ unité: €
       ╒══  simple-addition/rules.publicodes:1:26 ══
     1 │ simple expression: 12€ + 5$
       │                          ˘˘ unité: $
  
  
  E025 unités non compatibles [type error]
       ╒══  simple-addition/rules.publicodes:5:7 ══
     4 │   somme:
     5 │     - 4 €
       │       ˘˘˘ unité: €
       ╒══  simple-addition/rules.publicodes:6:7 ══
     5 │     - 4 €
     6 │     - -(4 kg/m)
       │       ˘˘˘˘˘˘˘˘˘ unité: kg/m
  
  [123]

Simple multiplication with unit :

  $ publicodes compile simple-multiplication
  
  E025 unités non compatibles [type error]
       ╒══  simple-multiplication/rules.publicodes:1:24 ══
     1 │ simple expression ko:  (5kg * 5€/kg) = 12$
       │                        ˘˘˘˘˘˘˘˘˘˘˘˘˘ unité: €
       ╒══  simple-multiplication/rules.publicodes:1:40 ══
     1 │ simple expression ko:  (5kg * 5€/kg) = 12$
       │                                        ˘˘˘ unité: $
  
  [123]

Unit inference :

  $ publicodes compile unit_inference
  
  E025 unités non compatibles [type error]
       ╒══  unit_inference/rules.publicodes:1:4 ══
     1 │ a: 5€
       │    ˘˘ unité: €
       ╒══  unit_inference/rules.publicodes:2:8 ══
     1 │ a: 5€
     2 │ b: a + 4kg # KO
       │        ˘˘˘ unité: kg
  
  
  E025 unités non compatibles [type error]
       ╒══  unit_inference/rules.publicodes:4:4 ══
     3 │ 
     4 │ x: z * 4€/mois
       │    ˘˘˘˘˘˘˘˘˘˘˘ unité: €
       ╒══  unit_inference/rules.publicodes:7:11 ══
     6 │ z:
     7 │ test: x + 9 mois # KO car z est inféré à "mois" et x à "€"
       │           ˘˘˘˘˘˘ unité: mois
  
  [123]

Unit with percent :

  $ publicodes compile -t debug_eval_tree -o - percent 
  __simplification:
    if is_not_defined ctx_value
    then @simplification
    else ctx_value
  
  a:
    if is_not_defined ctx_value
    then 5. % * 15.
    else ctx_value
  
  b:
    if is_not_defined ctx_value
    then (10. % * 50. €) * 0.01
    else ctx_value
  
  c:
    if is_not_defined ctx_value
    then 5. %/étoile * 5. étoile
    else ctx_value
  
  d:
    if is_not_defined ctx_value
    then (4. € / 85. %) * 100.
    else ctx_value
  
  simplification:
    if is_not_defined ctx_value
    then get_context(simplification)
    else ctx_value
  
  simplification . inline:
    if is_not_defined ctx_value
    then (5. % * 4. €) * 0.01
    else ctx_value
  
  simplification . mechanism:
    if is_not_defined ctx_value
    then (5. % * 4. €) * 0.01
    else ctx_value

Unit with percent error:

  $ publicodes compile percent-error
  
  E025 unités non compatibles [type error]
       ╒══  percent-error/rules.publicodes:3:4 ══
     2 │ # should have error
     3 │ e: 5%/an + 4€/an
       │    ˘˘˘˘˘ unité: %/an
       ╒══  percent-error/rules.publicodes:3:12 ══
     2 │ # should have error
     3 │ e: 5%/an + 4€/an
       │            ˘˘˘˘˘ unité: €/an
  
  [123]


Add unit information with `unité` mechanism :

  $ publicodes compile mechanism
  
  E025 unités non compatibles [type error]
       ╒══  mechanism/rules.publicodes:4:10 ══
     3 │   valeur: 5
     4 │   unité: '%'
       │          ˘˘˘ unité: %
       ╒══  mechanism/rules.publicodes:6:13 ══
     5 │ 
     6 │ test a: a > 4 € # KO
       │             ˘˘˘ unité: €
  
  
  E025 unités non compatibles [type error]
       ╒══  mechanism/rules.publicodes:11:9 ══
    10 │   valeur: 5
    11 │   unité:
       │          unité: aucune
       ╒══  mechanism/rules.publicodes:13:13 ══
    12 │ 
    13 │ test b: b + 4 € # KO
       │             ˘˘˘ unité: €
  
  
  E025 unités non compatibles [type error]
       ╒══  mechanism/rules.publicodes:17:4 ══
    16 │ # Incompatible unit
    17 │ c: 12 €
       │    ˘˘˘˘ unité: €
       ╒══  mechanism/rules.publicodes:20:10 ══
    19 │   valeur: c
    20 │   unité: kg # KO
       │          ˘˘ unité: kg
  
  
  E025 unités non compatibles [type error]
       ╒══  mechanism/rules.publicodes:24:4 ══
    23 │ # Incompatible infered unit
    24 │ d: 12
       │    ˘˘ unité: €
       ╒══  mechanism/rules.publicodes:30:10 ══
    29 │   valeur: d
    30 │   unité: kg # KO
       │          ˘˘ unité: kg
  
  [123]


Infer composed `unit` with contexte :

  $ publicodes compile unit-inference-with-contexte
  
  E025 unités non compatibles [type error]
       ╒══  unit-inference-with-contexte/rules.publicodes:3:3 ══
     2 │   unité: €
     3 │   produit:
       │   ˘˘˘˘˘˘˘ unité: €/jour
       ╒══  unit-inference-with-contexte/rules.publicodes:41:31 ══
    40 │   contexte:
    41 │     chiffre d'affaires . TJM: 600 € # KO : should be €/jour
       │                               ˘˘˘˘˘ unité: €
  
  [123]

Infer unit from divisions:

  $ publicodes compile ./divisions/ --default-to-public -o - | ../../scripts/get_rule_types.awk
  'a':
    value: number
    type: "number",
    unit: "aucune",
  'b':
    value: number
    type: "number",
    unit: "aucune",
  'c':
    value: number
    type: "number",
    unit: "aucune",
  'd':
    value: number
    type: "number",
    unit: "kWh/m^2",
  'e':
    value: number
    type: "number",
    unit: "kWh/m^2",
  'f':
    value: number
    type: "number",
    unit: "km.t/camion",
