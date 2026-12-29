---
name: stage-for-review
description: Use when the user asks to stage changes for review or split them into batches.
argument-hint: "[what to stage first]"
---

Stage one fix or feature at a time so the user can review it alone. Do not commit, and leave already staged changes alone. When the user says "next", stage the next batch on top.

Do not run tests or builds for each batch. Test the full change once, and reuse current results if you have them.

For each batch, give:
- **Progress:** `X of Y batches committed (Z%)` with a text bar (`███░░░`). Count only batches you can find in Git history. List staged batches separately, and explain any change in the total.
- **Summary:** what changed and why.
- **Review order:** the order to read the files in.
- **Focus areas:** where to look most closely. Start each one with its `file:line`, then say what to check there.
- **Suggested commit message:** in the style of the repo's recent commits.
