---
name: streamline
description: Review products, code, screens, features, designs, workflows, APIs, or plans from first principles. Use when the user asks for a first-principles review, what you would change about a product or design, whether something is overengineered or necessary, or what could be removed, simplified, or automated. Skip routine implementation and refactoring requests unless the user also asks for this review.
argument-hint: "<what to review> [constraints]"
---

Ask questions as the `human-in-the-loop` skill describes.

Review from first principles: establish the problem users are trying to solve, separate what must be true from what is assumed or inherited, and reason up from there to what should exist. Compare that with what does exist, then question requirements, delete, simplify, speed up, then automate, in that order. Skip work on anything an earlier step would delete. Complexity means cognitive load, number of actions, and moving parts, not visual polish. Make no changes unless the user asks you to apply suggestions.

# 1. Question the requirements
Start with the problem users are trying to solve. Look for it in the code, UI text, docs, issues, and history, then write a problem statement of one or two sentences: who has the problem, in what situation, and what they are trying to find out or get done. Use their words and leave the current solution out of it: "How long can I still see?", not "users need a sunset countdown".

If the evidence is missing, conflicting, or only describes what the feature does, work the problem out with the user before going further. Share what you found, offer the likely problem statements with your best guess first, and ask about real situations: who last needed this, what prompted it, and what they did next. Refine the statement with their answers until they agree it is right. If the evidence is clear, state the problem and its source and continue without asking.

Judge everything that follows against that statement. Check whether the design solves that problem or a proxy for it. Require a reason beyond tradition or what other products do.

Challenge the purpose of the whole thing under review before judging its parts. What would people do without it? What evidence shows the problem is worth solving? Which constraints are real (physics, platform limits, law, user needs), and which are habits or past choices? If you started over with only the real ones, what would you build, if anything? Consider whether an existing alternative, a different approach, or a change in purpose would serve people better. Keep the review at the scope the user chose, but if the real fix lies outside it, say so in a sentence.

Walk the current flow end to end. Run it, use fresh screenshots, call the API, or follow the process as appropriate. For a plan, compare it with how people accomplish the task today. Check the code, UI text, and docs for what each option actually does. Count the actions on the common path. Inventory the elements, states, steps, options, endpoints, and required inputs. Trace each to the requirement behind it, the person who asked for it, and their reason, using callers, config, tests, docs, and `git log`/`git blame`. Question every requirement no matter who it came from, including constraints the user gives you; respect those in your suggestions unless the user drops them.

Find prior decisions and their reasons, and check whether each reason still holds. A past decision is not a reason by itself. If you cannot find why a requirement exists, challenge it in the report rather than assuming it is needed.

# 2. Delete
Assume each element goes unless the problem statement needs it. Ask what breaks without it and whether it exists only to compensate for another element. Add back only what proves necessary; if nothing had to come back, you probably did not cut enough. Typical candidates: repeated values, information nobody can act on, separate controls for something the user could manipulate directly, settings with no effect, options with no users or one value in practice; single-use or speculative abstractions (YAGNI); dependencies and wrappers covering a small need; retries, fallbacks, caches, and defensive checks hiding a fixable root cause; tests and code that exist only to support a complicated design; steps that could be dropped rather than automated.

Before calling something unused or redundant, trace all consumers, including other modes, widgets, notifications, exports, scripts, and external callers. Verify that apparently identical values agree across all relevant states.

Preserve safety information, security checks, accessibility, and error recovery unless a better replacement covers the same need. Keep what provides essential reliability, security, observability, or maintainability: the goal is minimal accidental complexity, not minimum code. Demote a capability only if solving the problem needs it occasionally; otherwise delete it.

# 3. Simplify
Simplify what remains. Merge steps and components, flatten structure, shorten wording, and drop rows that convey nothing. Recommend simple, idiomatic refactors for readability over line count. Report bugs separately.

Then speed up the main task. Put the answer in view on opening, move blocking work off the common path, and remove repeated waits and round trips.

Automate last. Default, remember, infer, detect, pre-fill, or sync inputs and automate decisions that need no user judgment. Do not infer or automate anything destructive, irreversible, or visible to others unless it can be undone, and do not bypass permission or consent prompts.

Return to the problem statement. If a gap remains, recommend the smallest addition that closes it, preferably using existing data.

Test each idea before recommending it. For layout changes, try a scratch copy on the smallest supported screen with the fullest realistic content, including conditional rows. Drop failed ideas and mention them only if the user would likely consider them too.

# Report

Open with the problem statement, labeled `**Problem:**`, and whether it came from evidence (cite it), the user, or your own assumption. Next, labeled `**From scratch:**`, say in a sentence or two what you would build using only the real constraints, if anything. Follow with a one- or two-sentence verdict on whether the target solves that problem and what, if anything, you would change first. Under it, give the before and after totals if every suggestion were applied, using the counts that matter for the target, such as "14 elements to 5, 6 taps to 2". Count the before, and mark any after you estimated. Briefly state what you could not run or inspect and flag stale evidence. Aim for at most five suggestions overall. Mark matters of taste and spell out any lost capability, information, or broken dependency. Show before and after images when easier to judge by eye and identify which changes you recommend.

Use exactly these headings, in this order, with each suggestion as a numbered item restarting at 1 under its heading so the user can refer to it as, for example, "Delete 2" or "2.2":

- `# 1. Question the requirements`, `# 2. Delete`, `# 3. Simplify`: one numbered item per suggestion, ordered by benefit to users weighed against risk. Lead with the recommended change and give the evidence for why it helps. State any meaningful tradeoff. A straightforward suggestion can fit in one sentence.
- `# Kept`: only what looked removable but should survive, with why.
- `# Later`: ideas that need new data, settings, or infrastructure.

Omit no heading. Write "None" under an empty one without inventing findings. End by asking which suggestions to apply if there are any.

If a recommendation turns out to be wrong, tell the user and hold that change even if previously approved.
