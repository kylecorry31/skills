---
name: streamline
description: Question requirements and suggest what to delete, default, automate, or refactor to reduce the complexity of code and the steps, decisions, and input a system asks of its users.
disable-model-invocation: true
argument-hint: "<code, feature, or workflow> [constraints]"
---

Ask questions as the `human-in-the-loop` skill describes.

Review the target in three steps, in order. Eliminate before improving: do not suggest simplifying anything an earlier step would delete. Measure complexity: cognitive load, number of actions, and moving parts, not visual polish. Make no changes unless the user asks you to apply suggestions.

# 1. Question the requirements
Walk the real flow in the code, UI text, and docs, reading what each option does rather than what its label says. Count the actions on the common path. Trace each element, and each input a person must supply, to the requirement that justifies it, using callers, config, tests, docs, and `git log`/`git blame`.

If the code, docs, and history do not settle the primary workflow or why a requirement exists, ask before suggesting anything.

# 2. Delete
For each element, ask what breaks without it and whether it exists only to compensate for another element. Typical candidates: options with no users or one value in practice; abstractions serving one caller or a hypothetical need; dependencies and wrappers covering a small need; retries, fallbacks, caches, and defensive checks hiding a fixable root cause; tests and code that exist only to support a complicated design; steps that could be dropped rather than automated.

Keep what provides essential reliability, security, observability, or maintainability: the goal is minimum necessary complexity, not minimum code. Demote rather than remove a capability some users need.

# 3. Simplify
Simplify what remains, preferring skipping work over speeding it up or automating it: merge steps and flatten structure; default, infer, detect, pre-fill, or sync inputs instead of asking for them; automate decisions that need no user; move blocking work off the common path, and remove repeated waits and round trips. Make the remaining code as simple and idiomatic as possible, preserving behavior (report bugs separately rather than fixing them) and optimizing for readability, not line count.

Do not infer or automate anything destructive, irreversible, or visible to others unless it can be undone, and do not bypass permission or consent prompts.

# Report

Use exactly these headings, in this order, with each suggestion as a numbered item restarting at 1 under its heading so the user can refer to it as, for example, "Delete 2" or "2.2":

- `# 1. Question the requirements`, `# 2. Delete`, `# 3. Simplify`: one numbered item per suggestion, ordered by removal and interaction saved per risk. Each item states the requirement it challenges, its evidence, the current behavior, the proposed behavior, what it removes (code, dependencies, concepts, common-path actions), the tradeoff, and your recommendation.
- `# Kept`: anything that looked removable but was kept, with why.
- `# Later`: ideas that need new data, settings, or infrastructure.

Omit no heading; write "None" under an empty one.
