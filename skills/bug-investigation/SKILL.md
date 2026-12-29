---
name: bug-investigation
description: Use when asked to identify the root cause of a bug or write a bug report. Do not use if already known or trivial.
argument-hint: "<bug report, issue URL, stack trace, or logs>"
---

Reproduce the bug and find its root cause. Confirm the cause with a failing test or script unless it is obvious. Do not fix the bug. Delete temporary tests and scripts afterward.

Write a standalone issue report with manual reproduction steps. Leave out temporary tests and paths. If asked to save it without a filename, use `.scratch/bugs/bug-investigation-<slug>.md`.

```markdown
<Brief description>

## Actual Behavior
## Expected Behavior
## Root Cause
Cite evidence. Label unconfirmed explanations as hypotheses.
## Introduced
If readily available or requested, give the commit that introduced it, the first affected release, and how long ago that shipped. Say so if it is unreleased.
## Ruled Out
If the cause is unresolved, list what you tried and why it didn't work.
## Reproduction Steps
1. ...
## Stack Trace
If applicable.
## Suggested Fix
If applicable.
```
