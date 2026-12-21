---
name: bug-investigation
description: Use when asked to identify the root cause of a bug or write a bug report. Do not use if the bug is already known or trivial.
argument-hint: "<bug report, issue URL, stack trace, logs, or suspected finding>"
---

Follow the `human-in-the-loop` skill.

Reproduce the reported bug and find its root cause. Confirm the cause with a failing test or script unless the code makes it obvious. Do not fix the bug, and remove your temporary tests and scripts when you finish.

Then write a report in the format below. It may be pasted into an issue tracker for readers without the code, so it must stand alone: do not reference your tests or their paths, and write reproduction steps a person can follow by hand or turn into a regression test.

```markdown
A brief description of the bug.

## Actual Behavior
...

## Expected Behavior
...

## Root Cause
...

## Introduced
The commit or release that introduced the bug (if easy to find or the user explicitly asked for it).

## Ruled Out
If you were unable to reproduce the bug or identify its root cause, explain what you tried and why it didn't work.

## Reproduction Steps
1. ...

## Stack Trace
If applicable.

## Suggested Fix
A description of the proposed solution to fix the bug, if applicable.
```

If asked to save the report without a filename, use `.scratch/bug-investigation-<slugified-short-description>.md`.
