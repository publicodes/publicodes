# @publicodes/autodoc-core

## 0.1.0-alpha.0

### Minor Changes

- [#955](https://github.com/publicodes/publicodes/pull/955) [`bf74968`](https://github.com/publicodes/publicodes/commit/bf74968fe88b730bab274748e50b554ba616d66a) Thanks [@johangirod](https://github.com/johangirod)! - Display `remplace` and `rend non applicable` at reference sites, with inactive candidates folded behind the standard fold.

- [#918](https://github.com/publicodes/publicodes/pull/918) [`8027034`](https://github.com/publicodes/publicodes/commit/8027034c28344037fcc6ed7e2e0bf4f0230c16be) Thanks [@johangirod](https://github.com/johangirod)! - Rank the terms of a sum from the biggest down. Without an evaluation there is nothing to rank by, and the author's order stands.

- [#918](https://github.com/publicodes/publicodes/pull/918) [`8027034`](https://github.com/publicodes/publicodes/commit/8027034c28344037fcc6ed7e2e0bf4f0230c16be) Thanks [@johangirod](https://github.com/johangirod)! - A rule whose value is written as a literal no longer offers an empty sheet: the line shows its figure and opens nothing. `EquationView.note` is removed.

- [#918](https://github.com/publicodes/publicodes/pull/918) [`63c3e8b`](https://github.com/publicodes/publicodes/commit/63c3e8b6ec7c88ce994db1ff7c689e0e6cae609a) Thanks [@johangirod](https://github.com/johangirod)! - Introduce `@publicodes/autodoc-core` and `@publicodes/autodoc-react`: the documentation of a model computation, built from its compiled output and the trace of the evaluation.

- [#922](https://github.com/publicodes/publicodes/pull/922) [`1a9481d`](https://github.com/publicodes/publicodes/commit/1a9481d7414c4e445dfa6fe4289e1d158ac633d8) Thanks [@johangirod](https://github.com/johangirod)! - The JSON AST now carries replacements: each rule lists the `replaces` / `makes_not_applicable` clauses its author wrote, and a `ref`'s `parameters` names the rule it reads with the `replaced_by` / `made_not_applicable_by` tree resolved for its site. `publicodes compile -t json` emits them, and `@publicodes/autodoc-core` types them.

### Patch Changes

- [#955](https://github.com/publicodes/publicodes/pull/955) [`f316b79`](https://github.com/publicodes/publicodes/commit/f316b7956c70bd0fd8a3638056d291e3e2162b18) Thanks [@johangirod](https://github.com/johangirod)! - Fold `applicable si` when true, `non applicable si` when not applicable, and an undefined value overridden by `par défaut`; preserve units on references to `variations` rules.

- [#955](https://github.com/publicodes/publicodes/pull/955) [`422e849`](https://github.com/publicodes/publicodes/commit/422e8490154102a2a7a355d88dd8338b4e097f7d) Thanks [@johangirod](https://github.com/johangirod)! - Truncate long inline expression summaries with an ellipsis instead of wrapping.

- [`8143392`](https://github.com/publicodes/publicodes/commit/8143392be41c654a91109c25dec0cbfc4c92d0a6) Thanks [@EmileRolley](https://github.com/EmileRolley)! - refactor - 'aucune' unit renamed to 'ratio'

- [#918](https://github.com/publicodes/publicodes/pull/918) [`8027034`](https://github.com/publicodes/publicodes/commit/8027034c28344037fcc6ed7e2e0bf4f0230c16be) Thanks [@johangirod](https://github.com/johangirod)! - Improved performance: a 300-rule model goes from 754 ms to 1,2 ms per page.
