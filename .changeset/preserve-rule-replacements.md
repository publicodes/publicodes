---
'@publicodes/tools': patch
---

Preserve all `remplace` and `rend non applicable` entries, their scopes and explicit zero priorities when serializing rules. Regenerate compiled JSON from the original sources and check results before deploying. Previously compiled models may have lost replacements or gained an unintended one.
