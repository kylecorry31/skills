---
name: stage-for-review
description: Use when the user asks to stage changes for review or split them into batches.
argument-hint: "[what to stage first]"
---

If there are multiple areas of change, stage just one so the user can review it in isolation, and prepare the next so they can just say "next". Group changes in a logical batch that optimizes for review. Do not commit, and leave what they already staged alone. On "next", treat what is staged as reviewed and stage the next batch on top of it.
