---
name: review-findings
description: Use when reviewing code or reporting bugs, even if nothing is wrong, or when asked to merge, reclassify, or prioritize findings. Skip when another skill defines the report format.
argument-hint: "[findings or reports to organize]"
---

Report only real problems, each with a concrete trigger and impact. Number them in priority order:

- **Blocking:** gives wrong, unsafe, or broken results in normal use, or is a serious regression.
- **Consider:** a real problem that is rare or minor, or a trade-off the user may accept.

```markdown
## 1. [<Blocking|Consider>] <one-line description> (<location>)
<trigger, impact, and a fix if it isn't obvious>
```

When merging earlier reports, check each finding against the current code. Drop fixed findings and combine duplicates, then reclassify and renumber the whole list. Say what you dropped and why.

If there are no real problems, say `No issues found.` Say what you didn't cover. If asked to save the report without a filename, use `.scratch/<review-type>-<slug>.md`.
