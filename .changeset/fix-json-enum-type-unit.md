---
"@publicodes/cli": patch
---

`publicodes compile -t json` now preserves the underlying type and unit on rules inferred as literal enums (such as `variations` or replacements).
