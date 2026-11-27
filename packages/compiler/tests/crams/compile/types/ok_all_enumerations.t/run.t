Handle all parsed enumerables:

  $ publicodes compile ./input/ --default-to-public -o - | ../../../scripts/get_rule_types.awk
  'a':
    value: (10.000000|20.000000)
    type: "number",
    unit: "€",
  'b':
    value: ('2000-01-11'|'2024-04')
    type: "date",
  'c':
    value: true
    type: "boolean",
  'd':
    value: ('foo'|'bar')
    type: "symbol",
  'e':
    value: ("foo"|"bar")
    type: "text",
