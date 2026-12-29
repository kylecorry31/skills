---
name: handoff
description: Use when asked to write or continue a handoff, or to save unfinished work for a later session.
argument-hint: "<work to hand off, or handoff file to continue>"
---

**Writing:** Save to `.scratch/handoffs/<slug>.md` in the main checkout, so it survives worktree cleanup. Write it for an agent with no access to this conversation:

- **Goal:** the intended outcome and non-goals.
- **State:** what is done, what isn't, and which branch, worktree, or patch has the code. Save uncommitted work, including new files, as a patch beside the handoff.
- **Decisions:** what the user decided, and why.
- **Failed attempts:** what you tried, and why it didn't work.
- **Next step:** what to do first, open questions, and how to verify the result.

**Continuing:** Check the handoff against the current code before relying on it. When the work is finished, mark the handoff `Status: Done` at the top.
