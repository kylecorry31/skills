---
name: stage-for-review
description: Use when the user asks to stage changes for review or split them into batches.
argument-hint: "[what to stage first]"
---

If there are multiple areas of change, stage just one so the user can review it in isolation, and prepare the next so they can just say "next". Group changes in a logical batch that optimizes for review: one fix or feature per batch, even when several are small or in the same area, and each batch should work if it shipped without the rest. Do not commit, and leave what they already staged alone. On "next", treat what is staged as reviewed and stage the next batch on top of it.

Suggest a commit name for every batch, following the format of the user's recent commits in that repo.

Show progress with every batch: how many batches the user has committed out of the total, with the percentage and a text bar, like this:

**Progress: 16 of 46 batches committed (35%)**, with batch 17 staged now.

`███████░░░░░░░░░░░░░` 16/46

If the total changes, say why.
