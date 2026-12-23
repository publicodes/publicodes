# @publicodes/cli

## 2.0.0-alpha.6

### Patch Changes

- [#902](https://github.com/publicodes/publicodes/pull/902) [`9caa804`](https://github.com/publicodes/publicodes/commit/9caa8047352985598348b2e192aaba1e7ad6d6f7) Thanks [@EmileRolley](https://github.com/EmileRolley)! - Fix - a `not defined` value now propagates through a negation instead of throwing, a list mechanism keeps the order of its members, and a month-only date keeps its year.

    `publicodes compile -t json` replaces `-t json_doc`: the document is built from the typed AST, and now carries the inferred types and each rule's dependency graph (`referenced_by`, `parameters`).

- [#940](https://github.com/publicodes/publicodes/pull/940) [`3f30b26`](https://github.com/publicodes/publicodes/commit/3f30b262e52e303c6c978f1a06d687b21b02fd6a) Thanks [@EmileRolley](https://github.com/EmileRolley)! - fix: binops operators are now left associative (except for the exponentiation)

- [`0b6eea9`](https://github.com/publicodes/publicodes/commit/0b6eea955f3f52780664ad8c37a3abf412b7ac1a) Thanks [@stacyharper](https://github.com/stacyharper)! - Implements "barème"

- [`5da0b32`](https://github.com/publicodes/publicodes/commit/5da0b325a171c262a2f313e2035b97b282e00603) Thanks [@stacyharper](https://github.com/stacyharper)! - Implement "applicabilité étendue"

- [`bd342aa`](https://github.com/publicodes/publicodes/commit/bd342aa3c8ecb7b0a40510ba37f9314a830ae0f4) Thanks [@stacyharper](https://github.com/stacyharper)! - Merge symbols and texts

- [#933](https://github.com/publicodes/publicodes/pull/933) [`9607f27`](https://github.com/publicodes/publicodes/commit/9607f27f8e7deb93a4e8598851758c612e487c7e) Thanks [@stacyharper](https://github.com/stacyharper)! - Actually evaluate chainable mecanisms when providing a value.

- [#952](https://github.com/publicodes/publicodes/pull/952) [`dc8d912`](https://github.com/publicodes/publicodes/commit/dc8d912bd6349c8f455bf8c2b9d662570fde40a7) Thanks [@johangirod](https://github.com/johangirod)! - Exclusive replacements now fall back to the target rule when none apply and return the applicable candidate regardless of declaration order.

- [`6a87920`](https://github.com/publicodes/publicodes/commit/6a8792069be3e6697e5be07bb77ccf4c37041bd2) Thanks [@johangirod](https://github.com/johangirod)! - `publicodes compile -t json` now preserves the underlying type and unit on rules inferred as literal enums (such as `variations` or replacements).

- [`34fab98`](https://github.com/publicodes/publicodes/commit/34fab98d13937ea35a870e940cf507da5c9c136e) Thanks [@stacyharper](https://github.com/stacyharper)! - Support for scientific notation numbers

- [#926](https://github.com/publicodes/publicodes/pull/926) [`c4ee9eb`](https://github.com/publicodes/publicodes/commit/c4ee9eb2e242cb595cd7a536fa1ea8731b6209d2) Thanks [@stacyharper](https://github.com/stacyharper)! - fix duplicate cycle errors because of different contexts

- [`8143392`](https://github.com/publicodes/publicodes/commit/8143392be41c654a91109c25dec0cbfc4c92d0a6) Thanks [@EmileRolley](https://github.com/EmileRolley)! - refactor - 'aucune' unit renamed to 'ratio'

- [#933](https://github.com/publicodes/publicodes/pull/933) [`63e2e65`](https://github.com/publicodes/publicodes/commit/63e2e6546b5a9cf180328e3a8aa57c09bed9849b) Thanks [@stacyharper](https://github.com/stacyharper)! - Consider replaces and make not applicables for rule roots too, not just references.

- [`5603685`](https://github.com/publicodes/publicodes/commit/56036856a3a989a20cca24f1a89f23b3ba4698db) Thanks [@stacyharper](https://github.com/stacyharper)! - Add a "version" subcommand to provide environment informations

- [`af978f0`](https://github.com/publicodes/publicodes/commit/af978f0895c784520447a8776ab32ec90248a957) Thanks [@stacyharper](https://github.com/stacyharper)! - Rename "rend la branche applicable"

- [#966](https://github.com/publicodes/publicodes/pull/966) [`3d50aa4`](https://github.com/publicodes/publicodes/commit/3d50aa40f6a709ec98523628d27fd5e558fa6252) Thanks [@stacyharper](https://github.com/stacyharper)! - Implement support for "résoudre la référence circulaire"

- [#969](https://github.com/publicodes/publicodes/pull/969) [`d7b06b0`](https://github.com/publicodes/publicodes/commit/d7b06b04e0f7a07771e404f7c637631990575135) Thanks [@stacyharper](https://github.com/stacyharper)! - Re-implement the Yaml string escape behavior in our Plain expressions, and
  close texts with their matching opening quote. This fix the parsing texts
  in our Publicodes expressions.

- [`9bc2001`](https://github.com/publicodes/publicodes/commit/9bc20016aca417e14148aa3f6d6d3218e3a81af2) Thanks [@stacyharper](https://github.com/stacyharper)! - Make "applicabilité etendue" consistent with other "rends non applicable".

- [`d7f2c58`](https://github.com/publicodes/publicodes/commit/d7f2c58c4ae0a0be11a398c57d6132681f121fa9) Thanks [@stacyharper](https://github.com/stacyharper)! - Implement "abattement"

- [#953](https://github.com/publicodes/publicodes/pull/953) [`87a443e`](https://github.com/publicodes/publicodes/commit/87a443ebd39aae22342d67087715dc6fcb5073dd) Thanks [@johangirod](https://github.com/johangirod)! - fix: add exported "proxy" rules for all parameters

- [#922](https://github.com/publicodes/publicodes/pull/922) [`1a9481d`](https://github.com/publicodes/publicodes/commit/1a9481d7414c4e445dfa6fe4289e1d158ac633d8) Thanks [@johangirod](https://github.com/johangirod)! - The JSON AST now carries replacements: each rule lists the `replaces` / `makes_not_applicable` clauses its author wrote, and a `ref`'s `parameters` names the rule it reads with the `replaced_by` / `made_not_applicable_by` tree resolved for its site. `publicodes compile -t json` emits them, and `@publicodes/autodoc-core` types them.

- [`d3f7bfd`](https://github.com/publicodes/publicodes/commit/d3f7bfdb5b7daf1affda62c9a1f172711e008c35) Thanks [@stacyharper](https://github.com/stacyharper)! - Detect replacement cycles between "remplace" and "rends non applicable"

- [`a9c1ca2`](https://github.com/publicodes/publicodes/commit/a9c1ca2202f6916a12fb25e67b9f0c633d14d26b) Thanks [@stacyharper](https://github.com/stacyharper)! - Suppport for non-euclidian division and modulo

- [`3471b8c`](https://github.com/publicodes/publicodes/commit/3471b8c8c313818ce19fb765d685bb4698c6c4c1) Thanks [@stacyharper](https://github.com/stacyharper)! - Support for all kind of primary types with type: une possibilité:

- [`34fab98`](https://github.com/publicodes/publicodes/commit/34fab98d13937ea35a870e940cf507da5c9c136e) Thanks [@stacyharper](https://github.com/stacyharper)! - Fix parsing of numbers with leading zeroes

- [`34fab98`](https://github.com/publicodes/publicodes/commit/34fab98d13937ea35a870e940cf507da5c9c136e) Thanks [@stacyharper](https://github.com/stacyharper)! - Support for underscore separated numbers

- [#906](https://github.com/publicodes/publicodes/pull/906) [`bcdeb36`](https://github.com/publicodes/publicodes/commit/bcdeb3684c4f5171e7e9de98642dbe49a140834b) Thanks [@stacyharper](https://github.com/stacyharper)! - The compiler binary `publicodes` is now directly exposed from `@publicodes/cli`
  through a minimal wrapper that resolves the platform binary and fallback to the
  default node modules `PUBLICODESPATH`. Platform packages now only contain the
  native compiler.

- [#926](https://github.com/publicodes/publicodes/pull/926) [`adb0d08`](https://github.com/publicodes/publicodes/commit/adb0d088317adf1a9d73816921b555fae33ba149) Thanks [@stacyharper](https://github.com/stacyharper)! - Implement "inversion numérique"

- [#940](https://github.com/publicodes/publicodes/pull/940) [`1752b2a`](https://github.com/publicodes/publicodes/commit/1752b2a9cba9874051e988a8aac329812e392eb2) Thanks [@EmileRolley](https://github.com/EmileRolley)! - fix: the exponent of an exponentiation can be of unit none

## 2.0.0-alpha.5

### Patch Changes

- [#904](https://github.com/publicodes/publicodes/pull/904) [`08cf638`](https://github.com/publicodes/publicodes/commit/08cf638779ee96121d8b70efdbee1e88d219cdaa) Thanks [@EmileRolley](https://github.com/EmileRolley)! - Fix - use default values for mechanisms with empty list (`une de ces conditions` and `toutes ces conditions`)

- [#904](https://github.com/publicodes/publicodes/pull/904) [`1b6f671`](https://github.com/publicodes/publicodes/commit/1b6f67119137bed78851290dc6821eef807f7fab) Thanks [@EmileRolley](https://github.com/EmileRolley)! - Fix - correctly handle percentage in the `produit` mechanism

- [`6fac2e0`](https://github.com/publicodes/publicodes/commit/6fac2e0850053e30e524d97f5fb65bc134416c89) Thanks [@EmileRolley](https://github.com/EmileRolley)! - Avoid duplicated evaluations of exclusive replacements in the JS runtime.

## 2.0.0-alpha.4

### Patch Changes

- [#900](https://github.com/publicodes/publicodes/pull/900) [`ffb274c`](https://github.com/publicodes/publicodes/commit/ffb274c1b83ed0f16962cd2428f8076f8b8cc04b) Thanks [@stacyharper](https://github.com/stacyharper)! - Triggers a rebuild

## 2.0.0-alpha.3

### Patch Changes

- [#897](https://github.com/publicodes/publicodes/pull/897) [`138af03`](https://github.com/publicodes/publicodes/commit/138af0395f7d2b379b149e3745da428d0bdefa98) Thanks [@stacyharper](https://github.com/stacyharper)! - Fix the --version argument

## 2.0.0-alpha.2

### Patch Changes

- [`0ca7986`](https://github.com/publicodes/publicodes/commit/0ca79868fd888252d39d9cb9a56a05b72f2bc5aa) Thanks [@stacyharper](https://github.com/stacyharper)! - Add READMEs for sub clients packages

## 2.0.0-alpha.1

### Patch Changes

- [`f098078`](https://github.com/publicodes/publicodes/commit/f098078c709085d0d58da6ee1f15dc3104b65b94) Thanks [@stacyharper](https://github.com/stacyharper)! - Rebuild using CI
