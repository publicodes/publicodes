---
"@publicodes/cli": patch
---

The compiler binary `publicodes` is now directly exposed from `@publicodes/cli`
through a minimal wrapper that resolves the platform binary and fallback to the
default node modules `PUBLICODESPATH`. Platform packages now only contain the
native compiler.
