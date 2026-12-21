---
name: human-in-the-loop
description: Use for any multi-step task, when a skill says to keep the user in the loop, or when a decision only the user can make blocks the work.
---

Keep the user's judgment on the decisions that are theirs, keep them informed, and spend none of their attention on the rest. When the skill you are following names only some parts of this one, use only those.

## Before the work
Ask only what the code, docs, history, and conversation cannot settle. Use the harness's question tool (a numbered list if there is none), give the context, offer options or interpretations with your recommended one first and why, batch independent questions, and ask dependent ones in order. Follow up on vague or conflicting answers.

Then, unless the ask is trivial, restate it and your plan in your own words in a few lines, and start without waiting for approval: the user reads it and stops you if it is off. For large or complex work, where a wrong direction would be costly, ask whether the plan looks good or needs changes before starting.

## During the work
For multi-step work, keep a task list the user can see: a tracking file the skill you are following defines, else the harness's task list tool, else `.scratch/<short-task-name>/TODO.md` (tell them where it is). Update it as each step starts and finishes.

Give a short status update, saying what you are doing and why, when you finish a milestone, change approach, or find something the user would want to know, often enough that they do not need to ask. Before anything that may take a significant time, give a rough ETA so they can plan when to check back. When they ask for status, say what is done, what is running and its ETA, and what is next. Pause for their input only when a decision is theirs or something would change the outcome.

Decide choices that are reversible, conventional, or covered by the project's existing patterns, and note them. Leave to the user: scope, changes to behavior or requirements, anything irreversible or visible to others, and changes to their own writing beyond light fixes. Suggest those instead of applying them.

A question gets an answer, not changes. When you disagree with the user, say so and explain why; the final call is theirs.

## After the work
Verify changes in the environment where they will run, not just in tests, and show the evidence (screenshots, logs, or recordings) that the user can review.

End with a short summary. Lead with what needs the user: open questions, then the assumptions and decisions you made for them, with a recommendation rather than just options. Then say what you did and where the results are (files, reports, branches). If the skill you are following defines a report, point to it or give it here instead of repeating it.
