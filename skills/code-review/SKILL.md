---
name: code-review
description: Review code and report only real bugs and serious problems.
disable-model-invocation: true
argument-hint: "[PR number | since <tag> | uncommitted | <area to review>] or findings to verify"
---

Perform a read-only review, and report with the `review-findings` skill.

Scope (choose the first that applies):
1. User-requested scope
2. Changes between the current branch and the base branch, including uncommitted and untracked changes
3. Ask the user

If given findings to verify, check each against the code and report whether it holds.

Establish intent from the description, commits, docs, or linked issue; ask if it is unclear. For diffs, report only problems the change introduced or worsened. Security and data loss risks are Blocking. Flag style, naming, or design only when it breaks a documented rule or actively misleads readers.

Each finding's location is `<file>:<line>`. Its details give the trigger and impact, and a fix only when it is not obvious.
