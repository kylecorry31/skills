---
name: proof-of-concept
description: Use when asked to create, clean up, or set aside a proof-of-concept or prototype.
argument-hint: "<idea, feature, or issue URL>"
---

Build a working proof of concept to test feasibility. Skip lint, tests, error handling, docs, and polish. Ask a question only if the answer would change what you build.

End with how it works and what it proves. If it failed, say what you tried and why it didn't work.

If asked to clean it up later, refactor it into a readable reference implementation, and remove debug and temporary code.

If asked to set it aside, save a patch that includes new files to `.scratch/proof-of-concept/<slug>/` in the main checkout, with a short note on what it proved. Check that the patch applies, then remove only the prototype's changes from the working tree.
