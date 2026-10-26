Nominal imports :

  $ publicodes compile subjects/ok -t debug_eval_tree -o -
  __module a:
    if is_not_defined ctx_value
    then @module a
    else ctx_value
  
  __module b:
    if is_not_defined ctx_value
    then @module b
    else ctx_value
  
  __module c:
    if is_not_defined ctx_value
    then @module c
    else ctx_value
  
  __module c__regle c:
    if is_not_defined ctx_value
    then @module c . regle c
    else ctx_value
  
  __result:
    if is_not_defined ctx_value
    then @result
    else ctx_value
  
  module a:
    if is_not_defined ctx_value
    then get_context(module a)
    else ctx_value
  
  module a . regle a:
    if is_not_defined ctx_value
    then 10.
    else ctx_value
  
  module b:
    if is_not_defined ctx_value
    then get_context(module b)
    else ctx_value
  
  module b . regle b:
    if is_not_defined ctx_value
    then 10.
    else ctx_value
  
  module c:
    if is_not_defined ctx_value
    then get_context(module c)
    else ctx_value
  
  module c . regle c:
    if is_not_defined ctx_value
    then get_context(module c . regle c)
    else ctx_value
  
  result:
    if is_not_defined ctx_value
    then @module c . regle c
    else ctx_value

Check root exports :

  $ publicodes compile subjects/ok -t js -o - | ../../scripts/get_rules.awk
  const rules = {
    'result': {
      /**
       * Parameters of "result"
       * @typedef {{
       *  'module c . regle c'?: number
       * }} resultParams
       */
      /**
       * Evaluate "result" with evaluation trace, and information on
       * missing and needed parameters.
       * @type {(params?: resultParams, options?: Options) => {value: number, needed: Array<keyof resultParams>, missing: Array<keyof resultParams>, trace: Trace}}
       */
      evaluate: (params = {}, options) =>
        $evaluate(_______result, rules['result'].params, params, options),
      /** @type {"number"} */
      type: "number",
      /** @type {"aucune"} */
      unit: "aucune",
      /**
       * Parameter list for "result"
       * @type {Array<keyof resultParams>}
       */
      params: ['module c . regle c'],
    },
    'module c . regle c': {
      /**
       * Parameters of "module c . regle c"
       * @typedef {{
       *  'module c . regle c'?: number
       * }} module_c_·_regle_cParams
       */
      /**
       * Evaluate "module c . regle c" with evaluation trace, and information on
       * missing and needed parameters.
       * @type {(params?: module_c_·_regle_cParams, options?: Options) => {value: number, needed: Array<keyof module_c_·_regle_cParams>, missing: Array<keyof module_c_·_regle_cParams>, trace: Trace}}
       */
      evaluate: (params = {}, options) =>
        $evaluate(_______module_c______regle_c, rules['module c . regle c'].params, params, options),
      /** @type {"number"} */
      type: "number",
      /** @type {"aucune"} */
      unit: "aucune",
      /**
       * Parameter list for "module c . regle c"
       * @type {Array<keyof module_c_·_regle_cParams>}
       */
      params: ['module c . regle c'],
    }
  }
  export const parameters = {
    'module c . regle c': rules['module c . regle c'],
  }
  export const outputs = {
    'result': rules['result'],
  }

Cycle imports :

  $ publicodes compile subjects/cycle -t debug_eval_tree -o -
  
  E027 cycle d'import détecté [syntax error]
       ╒══  subjects/cycle/main.publicodes:2:13 ══
     1 │ cycle a:
     2 │   importer: cycle a
       │             ˘˘˘˘˘˘˘ modèle 'cycle a' importé ici
       ╒══  cycle a/rules.publicodes:2:13 ══
     1 │ cycle b:
     2 │   importer: cycle b
       │             ˘˘˘˘˘˘˘ modèle 'cycle b' importé ici, début du cycle
       ╒══  cycle b/rules.publicodes:2:13 ══
     1 │ cycle c:
     2 │   importer: cycle c
       │             ˘˘˘˘˘˘˘ modèle 'cycle c' importé ici
       ╒══  cycle c/rules.publicodes:2:13 ══
     1 │ cycle a:
     2 │   importer: cycle a
       │             ˘˘˘˘˘˘˘ modèle 'cycle a' importé à nouveau ici
  
  [123]

Private reference :
  $ publicodes compile subjects/private -t debug_eval_tree -o -
  
  E031 cette règle est privée [syntax error]
       ╒══  subjects/private/main.publicodes:4:6 ══
     3 │ 
     4 │ out: module b . regle b
       │      ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: La rêgle `module b . regle b` n'est pas
         exportée
   Hint: Ajouter l'attribut public sur la rêgle
         référencé
  [123]

Parent reference :
  $ publicodes compile subjects/parent -t debug_eval_tree -o -
  
  E032 cette règle n'est pas accessible [syntax
  error]
       ╒══  parent ref/rules.publicodes:2:11 ══
     1 │ regle d:
     2 │   valeur: parent ref
       │           ˘˘˘˘˘˘˘˘˘˘
   Hint: La rêgle `parent ref` n'est pas accessible
         depuis ce module
  [123]

Cross reference :
  $ publicodes compile subjects/cross -t debug_eval_tree -o -
  
  E032 cette règle n'est pas accessible [syntax
  error]
       ╒══  cross ref/rules.publicodes:2:11 ══
     1 │ regle e:
     2 │   valeur: module b . regle b
       │           ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: La rêgle `module b . regle b` n'est pas
         accessible depuis ce module
  [123]

Missing reference :
  $ PUBLICODESPATH=vendor publicodes compile subjects/missing -t debug_eval_tree -o -
  
  E033 la resource est introuvable [syntax error]
       ╒══  subjects/missing/rules.publicodes:2:13 ══
     1 │ module missing:
     2 │   importer: module missing
       │             ˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: le chemin 'module missing' n'existe pas
  
  E033 la resource est introuvable [syntax error]
       ╒══  subjects/missing/rules.publicodes:5:13 ══
     4 │ module empty:
     5 │   importer: ./module empty
       │             ˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: le dossier 'subjects/missing/module empty' est
         vide
  
  E033 la resource est introuvable [syntax error]
       ╒══  subjects/missing/rules.publicodes:10:13 ══
     9 │   importer:
    10 │     paquet: package missing
       │             ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: le dossier n'a pas été trouvé dans aucun des
         emplacements suivants : 'vendor/package missing'
  
  E033 la resource est introuvable [syntax error]
       ╒══  subjects/missing/rules.publicodes:17:13 ══
    16 │     paquet: package a
    17 │     modèle: vendored missing
       │             ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: le chemin 'vendor/package a/vendored missing'
         n'existe pas
  
  E017 mécanisme invalide [syntax error]
       ╒══  subjects/missing/rules.publicodes:22:5 ══
    21 │   importer:
    22 │     paquet: package a
       │     ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: clef `modèle` attendue
  [123]

Vendor reference :
  $ PUBLICODESPATH=vendor publicodes compile subjects/vendored -t debug_eval_tree -o -
  out:
    if is_not_defined ctx_value
    then @out . rule vendored a + 3.
    else ctx_value
  
  out . rule vendored a:
    if is_not_defined ctx_value
    then @out . rule vendored a . rule vendored b
    else ctx_value
  
  out . rule vendored a . rule vendored b:
    if is_not_defined ctx_value
    then 10.
    else ctx_value

Vendor invalid reference :
  $ PUBLICODESPATH=vendor publicodes compile "subjects/vendored invalid" -t debug_eval_tree -o -
  
  E035 chemin invalide [syntax error]
       ╒══  subjects/vendored invalid/main.publicodes:3:13 ══
     2 │   valeur: rule vendored a + 3
     3 │   importer: foo/../bar # invalide
       │             ˘˘˘˘˘˘˘˘˘˘
   Hint: 'foo/../bar' n'est pas une valeur de modèle
         valide
  
  E035 chemin invalide [syntax error]
       ╒══  subjects/vendored invalid/main.publicodes:8:13 ══
     7 │   importer:
     8 │     paquet: ../node_modules/foo # invalide
       │             ˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘˘
   Hint: '../node_modules/foo' n'est pas une valeur de
         paquet valide
  
  E035 chemin invalide [syntax error]
       ╒══  subjects/vendored invalid/main.publicodes:15:13 ══
    14 │     paquet: package a
    15 │     modèle: bar/../toot # invalide
       │             ˘˘˘˘˘˘˘˘˘˘˘
   Hint: 'bar/../toot' n'est pas une valeur de modèle
         valide
  
  E035 chemin invalide [syntax error]
       ╒══  subjects/vendored invalid/main.publicodes:21:13 ══
    20 │     paquet: package a
    21 │     modèle: bar/./toot # invalide
       │             ˘˘˘˘˘˘˘˘˘˘
   Hint: 'bar/./toot' n'est pas une valeur de modèle
         valide
  
  E035 chemin invalide [syntax error]
       ╒══  subjects/vendored invalid/main.publicodes:26:13 ══
    25 │   importer:
    26 │     paquet: ./foo # invalide
       │             ˘˘˘˘˘
   Hint: './foo' n'est pas une valeur de paquet valide
  [123]

Module relative import :
  $ publicodes compile "subjects/relative" -t debug_eval_tree -o -
  out:
    if is_not_defined ctx_value
    then @out . regle relative
    else ctx_value
  
  out . regle relative:
    if is_not_defined ctx_value
    then 20.
    else ctx_value
  
  out2:
    if is_not_defined ctx_value
    then @out2 . regle relative
    else ctx_value
  
  out2 . regle relative:
    if is_not_defined ctx_value
    then 20.
    else ctx_value
  
  out3:
    if is_not_defined ctx_value
    then @out3 . regle relative
    else ctx_value
  
  out3 . regle relative:
    if is_not_defined ctx_value
    then @out3 . regle relative . regle relative 2
    else ctx_value
  
  out3 . regle relative . regle relative 2:
    if is_not_defined ctx_value
    then 30.
    else ctx_value

Module relative import with ./ :
  $ publicodes compile "./subjects/relative" -t debug_eval_tree -o -
  out:
    if is_not_defined ctx_value
    then @out . regle relative
    else ctx_value
  
  out . regle relative:
    if is_not_defined ctx_value
    then 20.
    else ctx_value
  
  out2:
    if is_not_defined ctx_value
    then @out2 . regle relative
    else ctx_value
  
  out2 . regle relative:
    if is_not_defined ctx_value
    then 20.
    else ctx_value
  
  out3:
    if is_not_defined ctx_value
    then @out3 . regle relative
    else ctx_value
  
  out3 . regle relative:
    if is_not_defined ctx_value
    then @out3 . regle relative . regle relative 2
    else ctx_value
  
  out3 . regle relative . regle relative 2:
    if is_not_defined ctx_value
    then 30.
    else ctx_value

Vendor relative import :
  $ PUBLICODESPATH=./vendor publicodes compile "subjects/vendored relative" -t debug_eval_tree -o -
  out:
    if is_not_defined ctx_value
    then @out . rule vendored d
    else ctx_value
  
  out . rule vendored d:
    if is_not_defined ctx_value
    then @out . rule vendored d . rule vendored e
    else ctx_value
  
  out . rule vendored d . rule vendored e:
    if is_not_defined ctx_value
    then 40.
    else ctx_value

Vendor distant :
  $ publicodes compile -C "subjects/distant/src" main -t debug_eval_tree -o -
  __module a:
    if is_not_defined ctx_value
    then @module a
    else ctx_value
  
  module a:
    if is_not_defined ctx_value
    then get_context(module a)
    else ctx_value
  
  module a . rule a:
    if is_not_defined ctx_value
    then 10.
    else ctx_value

Check monkey-patching accross modules :
  $ publicodes compile "subjects/forbidden context" -t debug_eval_tree -o -
  
  E044
  certaines règles du contexte ne sont pas des paramètres [syntax
  error]
       ╒══  subjects/forbidden context/rules.publicodes:7:5 ══
     6 │   contexte:
     7 │     module d . b: 4  # doit lever une erreur
       │     ˘˘˘˘˘˘˘˘˘˘˘˘ contexte non-autorisé
  
  [123]
