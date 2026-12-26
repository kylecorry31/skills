---
name: streamline
description: Review products, code, screens, features, designs, workflows, APIs, or plans from first principles. Use when the user asks for a first-principles review, what you would change about a product or design, whether something is overengineered or necessary, or what could be removed, simplified, or automated. Skip routine implementation and refactoring requests unless the user also asks for this review.
argument-hint: "<what to review> [constraints]"
---

Ask questions as the `human-in-the-loop` skill describes.

Find the few changes that would help users most. Question requirements, delete, simplify, speed up, then automate, in that order. Skip work on anything an earlier step would delete. Measure complexity: cognitive load, number of actions, and moving parts, not visual polish. Make no changes unless the user asks you to apply suggestions.

# 1. Question the requirements
Who relies on this, and what question are they trying to answer or task are they trying to complete? State it in their words and situation. Check whether the design serves that need or a proxy for it. Require a reason beyond tradition or what other products do.

Challenge the purpose of the whole thing under review before judging its parts. What would people do without it? What evidence shows the problem is worth solving? If you started over with the same constraints, what would you build, if anything? Consider whether an existing alternative, a different approach, or a change in purpose would serve people better. Keep the question at the scope the user chose.

Walk the current flow end to end. Run it, use fresh screenshots, call the API, or follow the process as appropriate. For a plan, compare it with how people accomplish the task today. Check the code, UI text, and docs for what each option actually does. Count the actions on the common path. Inventory the elements, states, steps, options, endpoints, and required inputs. Trace each to the requirement that justifies it, using callers, config, tests, docs, and `git log`/`git blame`.

Find prior decisions and their reasons. Revisit a rejected idea only if you can name new evidence. If the code, docs, and history do not settle the primary workflow or why a requirement exists, ask before suggesting anything.

# 2. Delete
For each element, ask what breaks without it and whether it exists only to compensate for another element. Consider bold cuts you can defend. Typical candidates: repeated values, information nobody can act on, separate controls for something the user could manipulate directly, settings with no effect, options with no users or one value in practice; single-use or speculative abstractions (YAGNI); dependencies and wrappers covering a small need; retries, fallbacks, caches, and defensive checks hiding a fixable root cause; tests and code that exist only to support a complicated design; steps that could be dropped rather than automated.

Before calling something unused or redundant, trace all consumers, including other modes, widgets, notifications, exports, scripts, and external callers. Verify that apparently identical values agree across all relevant states.

Preserve safety information, security checks, accessibility, and error recovery unless a better replacement covers the same need. Keep what provides essential reliability, security, observability, or maintainability: the goal is minimal accidental complexity, not minimum code. Demote rather than remove a capability some users need.

# 3. Simplify
Simplify what remains. Merge steps and components, flatten structure, shorten wording, and drop rows that convey nothing. Recommend simple, idiomatic refactors for readability over line count. Report bugs separately.

Then speed up the main task. Put the answer in view on opening, move blocking work off the common path, and remove repeated waits and round trips.

Automate last. Default, remember, infer, detect, pre-fill, or sync inputs and automate decisions that need no user judgment. Do not infer or automate anything destructive, irreversible, or visible to others unless it can be undone, and do not bypass permission or consent prompts.

Return to the original need. If a gap remains, recommend the smallest addition that closes it, preferably using existing data.

Test each idea before recommending it. For layout changes, try a scratch copy on the smallest supported screen with the fullest realistic content, including conditional rows. Drop failed ideas and mention them only if the user would likely consider them too.

# Report

Open with a one- or two-sentence verdict on whether the target solves the right problem and what, if anything, you would change first. Briefly state what you could not run or inspect and flag stale evidence. Aim for at most five suggestions overall. Mark matters of taste and spell out any lost capability, information, or broken dependency. Show before and after images when easier to judge by eye and identify which changes you recommend.

Use exactly these headings, in this order, with each suggestion as a numbered item restarting at 1 under its heading so the user can refer to it as, for example, "Delete 2" or "2.2":

- `# 1. Question the requirements`, `# 2. Delete`, `# 3. Simplify`: one numbered item per suggestion, ordered by benefit to users weighed against risk. For comparable benefits, favor removing more complexity and user effort. Lead with the recommended change and give the evidence for why it helps. State any meaningful tradeoff. A straightforward suggestion can fit in one sentence.
- `# Kept`: what works and should survive, including anything that looked removable, with why.
- `# Later`: ideas that need new data, settings, or infrastructure.

Omit no heading. Write "None" under an empty one without inventing findings. End by asking which suggestions to apply if there are any.

If a recommendation turns out to be wrong, tell the user and hold that change even if previously approved.
