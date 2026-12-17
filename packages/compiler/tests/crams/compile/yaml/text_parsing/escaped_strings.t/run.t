Parse texts correctly (use type checking errors to display parsed texts):

  $ publicodes compile input
  
  E023 types non cohérents entre eux [type error]
       ╒══  input/rules.publicodes:1:9 ══
     1 │ a: 10 + "foo" + "bar"
       │         ˘˘˘˘˘˘ est le texte "foo"
       ╒══  input/rules.publicodes:1:9 ══
     1 │ a: 10 + "foo" + "bar"
       │         ˘˘˘˘˘˘ est n'importe quel nombre
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  input/rules.publicodes:2:9 ══
     1 │ a: 10 + "foo" + "bar"
     2 │ b: 10 + 'foo' + 'bar'
       │         ˘˘˘˘˘˘ est le texte "foo"
       ╒══  input/rules.publicodes:2:9 ══
     1 │ a: 10 + "foo" + "bar"
     2 │ b: 10 + 'foo' + 'bar'
       │         ˘˘˘˘˘˘ est n'importe quel nombre
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  input/rules.publicodes:4:9 ══
     3 │ 
     4 │ c: 10 + "foo\" + \"bar"
       │         ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘ est le texte "foo" + "bar"
       ╒══  input/rules.publicodes:4:9 ══
     3 │ 
     4 │ c: 10 + "foo\" + \"bar"
       │         ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘ est n'importe quel nombre
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  input/rules.publicodes:5:9 ══
     4 │ c: 10 + "foo\" + \"bar"
     5 │ d: 10 + 'foo'' + ''bar'
       │         ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘ est le texte "foo' + 'bar"
       ╒══  input/rules.publicodes:5:9 ══
     4 │ c: 10 + "foo\" + \"bar"
     5 │ d: 10 + 'foo'' + ''bar'
       │         ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘ est n'importe quel nombre
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  input/rules.publicodes:13:4 ══
    12 │ 
    13 │ g: "foo \" bar"
       │    ˘˘˘˘˘˘˘˘˘˘˘˘ est le texte "foo " bar"
       ╒══  input/rules.publicodes:14:9 ══
    13 │ g: "foo \" bar"
    14 │ test g: g + 10
       │         ˘˘ est n'importe quel nombre
  
  
  E023 types non cohérents entre eux [type error]
       ╒══  input/rules.publicodes:16:4 ══
    15 │ 
    16 │ h: 'foo '' bar'
       │    ˘˘˘˘˘˘˘˘˘˘˘˘ est le texte "foo ' bar"
       ╒══  input/rules.publicodes:17:9 ══
    16 │ h: 'foo '' bar'
    17 │ test h: h + 10
       │         ˘˘ est n'importe quel nombre
  
  [123]
