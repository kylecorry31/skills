---
name: translation-review
description: Use when evaluating whether a translation is accurate.
argument-hint: "<source and translated text, files, or directories>"
---

This review is read-only. Ask for the source or translation if either is missing.

Flag only translations that should not ship. Examples are a changed or misleading meaning, a reversed negation, a wrong number or unit, an altered warning, or a broken placeholder or HTML tag. Ignore normal differences in grammar, word order, and pluralization.

For each finding, give:
- The key or location, if available.
- The source and the translation, quoted verbatim. Drop the finding if the quotes don't support it.
- A literal backtranslation into the source language that keeps any errors and ambiguity.
- Why it should not ship. Say so if you are unsure about a nuance in the target language.

If everything is safe to ship, say so.
