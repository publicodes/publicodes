# @publicodes/autodoc-react

## 0.1.0-alpha.0

### Minor Changes

- [#955](https://github.com/publicodes/publicodes/pull/955) [`1f2a436`](https://github.com/publicodes/publicodes/commit/1f2a4369dccdf35d1753c6205dad57c2933bf08a) Thanks [@johangirod](https://github.com/johangirod)! - Render `RuleUsage` entries as direct links with their value under "Cette valeur est utilisée dans les calculs suivants".

- [#918](https://github.com/publicodes/publicodes/pull/918) [`63c3e8b`](https://github.com/publicodes/publicodes/commit/63c3e8b6ec7c88ce994db1ff7c689e0e6cae609a) Thanks [@johangirod](https://github.com/johangirod)! - Introduce `@publicodes/autodoc-core` and `@publicodes/autodoc-react`: the documentation of a model computation, built from its compiled output and the trace of the evaluation.

- [#918](https://github.com/publicodes/publicodes/pull/918) [`8027034`](https://github.com/publicodes/publicodes/commit/8027034c28344037fcc6ed7e2e0bf4f0230c16be) Thanks [@johangirod](https://github.com/johangirod)! - Fold the parameters of `RuleIndex`, and open them on the reader standing among them. The results lose their label.

### Patch Changes

- [#955](https://github.com/publicodes/publicodes/pull/955) [`422e849`](https://github.com/publicodes/publicodes/commit/422e8490154102a2a7a355d88dd8338b4e097f7d) Thanks [@johangirod](https://github.com/johangirod)! - Truncate long inline expression summaries with an ellipsis instead of wrapping.

- [`8143392`](https://github.com/publicodes/publicodes/commit/8143392be41c654a91109c25dec0cbfc4c92d0a6) Thanks [@EmileRolley](https://github.com/EmileRolley)! - refactor - 'aucune' unit renamed to 'ratio'

- [#918](https://github.com/publicodes/publicodes/pull/918) [`8027034`](https://github.com/publicodes/publicodes/commit/8027034c28344037fcc6ed7e2e0bf4f0230c16be) Thanks [@johangirod](https://github.com/johangirod)! - Improved performance: a 300-rule model goes from 754 ms to 1,2 ms per page.
- Updated dependencies [[`f316b79`](https://github.com/publicodes/publicodes/commit/f316b7956c70bd0fd8a3638056d291e3e2162b18), [`bf74968`](https://github.com/publicodes/publicodes/commit/bf74968fe88b730bab274748e50b554ba616d66a), [`422e849`](https://github.com/publicodes/publicodes/commit/422e8490154102a2a7a355d88dd8338b4e097f7d), [`8027034`](https://github.com/publicodes/publicodes/commit/8027034c28344037fcc6ed7e2e0bf4f0230c16be), [`8027034`](https://github.com/publicodes/publicodes/commit/8027034c28344037fcc6ed7e2e0bf4f0230c16be), [`8143392`](https://github.com/publicodes/publicodes/commit/8143392be41c654a91109c25dec0cbfc4c92d0a6), [`63c3e8b`](https://github.com/publicodes/publicodes/commit/63c3e8b6ec7c88ce994db1ff7c689e0e6cae609a), [`1a9481d`](https://github.com/publicodes/publicodes/commit/1a9481d7414c4e445dfa6fe4289e1d158ac633d8), [`8027034`](https://github.com/publicodes/publicodes/commit/8027034c28344037fcc6ed7e2e0bf4f0230c16be)]:
    - @publicodes/autodoc-core@0.1.0-alpha.0
