---
name: translation-review
description: Use when evaluating whether a translation is accurate.
argument-hint: "<source and translated text, files, or directories>"
---

Review whether a translation is accurate, and report with the `review-findings` skill. Do not edit the source or translated text.

You need both the source and the translated text; ask for whichever is missing.

Report only issues a reader of the translation would notice or be misled by.

- **Blocking** examples: changed meaning, reversed negation, changed number or unit, altered condition or warning, or a missing, altered, or misordered placeholder (`%s`, `%1$d`).
- **Consider** examples: added or omitted detail, a tone shift that changes user-facing meaning, a lost HTML or format tag, or a region-specific idiom or spin not in the source.

Not issues: grammatical restructuring, word order, pluralization, and articles or pronouns the target language requires.

Quote the source and translated text exactly as they appear in the input, and drop any finding those quotes cannot support. Judge the translation itself, not your back-translation: a literal back-translation can look wrong when the translation is natural. If you are unsure of a nuance in the target language, say so in the finding.

Each finding's location is the string's identifier or key, if available. Its details are:

```
Source: <source text snippet>
Translated: <translated text snippet>
Back-translation: <the translated snippet rendered back into the source language>

<Why it is an issue>
```
