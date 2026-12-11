The type def should have priority over the inferred types:

  $ publicodes compile ./input/ -o - | ../../../scripts/get_rule_types.awk
  'simple value':
    value: ("foo"|"toot")
    type: "text",
  'infered enum':
    value: ("foo"|"toot")
    type: "text",
  'default value':
    value: ("foo"|"toot")
    type: "text",
  'with replacement':
    value: ("foo"|"bar"|"toot")
    type: "text",
