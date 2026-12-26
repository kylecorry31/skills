---
name: streamline
description: Review a product, feature, screen, workflow, API, plan, or code from first principles with the user. Use when asked what should change, whether something needs to exist, or where a design could be simpler. Skip routine implementation and refactoring unless a review is requested.
argument-hint: "<what to review> [constraints]"
---

Help the user distinguish genuine needs from assumptions inherited from the current design so they can decide what, if anything, should change.

Apply the analysis at the level the user is reviewing. For a design, question what the feature should do and how people use it. For an implementation, question how the required behavior is achieved. For both, establish the underlying need first.

Use `human-in-the-loop` for questions. Give your own recommendation and explain where you disagree. Make changes only when asked.

Run this as a conversation. Stop at each requested reply. Wait until the problems are confirmed and the assumptions examined before proposing solutions.

# 1. Learn how the user uses it

First inspect the feature, code, documentation, issues, and history available to you. Walk through the current behavior where possible. For a proposal, look at how people manage today. Note gaps in what you could inspect.

Then ask an open question such as “When you use this tool, what do you use it for?” Wait for their answer before sharing your hypotheses, even when the documentation seems clear. If they already described their use cases, build on those instead of repeating the question. For someone who doesn't use it personally, ask for concrete situations they've seen others encounter.

# 2. Confirm the problem statements

Combine their examples with needs you found independently. Present **Problem statements** as a short list, one per distinct outcome. Use the person's perspective and keep the current solution out of it. For example:

- As a backpacker, I want to finish setting up camp while I can still see.
- As a hiker, I want to reach the trailhead before I lose sight of the trail.

Flag inferred needs and avoid inventing roles. Preserve different situations when they could lead to different design choices. Ask “Does this capture what people need? What's missing or off?” Wait for confirmation. Revise with the user until the list reflects their intent.

# 3. Establish the design goals

For design reviews, once the problem statements are confirmed, ask “What are your design goals for this feature? How should it feel, and what should the experience prioritize?” Wait for the reply. If the user already shared their goals, summarize them and ask only about gaps that would affect the review.

Keep these goals distinct from user needs, facts, and assumptions. If a goal conflicts with a confirmed need or another goal, explain the tradeoff and let the user decide which takes priority.

# 4. Check the facts and assumptions

Before proposing solutions, present two separate Markdown tables. Include only points that could change the decision.

**Facts**

| Fact | Evidence |
|---|---|
| The hiker wants to reach the trailhead before visibility drops. | The hiker described this goal in the interview. |

**Assumptions**

| Assumption | What changes if it's false | How to check |
|---|---|---|
| Sunset is a useful cutoff for trail visibility. | A sunset countdown alone may leave hikers unsure when to turn back. | Compare sunset with reported visibility on representative trails. |

Check assumptions where possible. Keep deliberate requirements separate and honor them unless the user changes them. Agreement on a problem establishes review scope. Its prevalence needs separate evidence.

Ask and wait when the user's experience, priorities, or constraints would change the answer. Explain the choice in everyday terms. For uncertainties requiring observation, suggest a cheap test and state how the result would affect your recommendation. If no user judgment is needed, continue without asking for blanket approval.

# 5. Compare two ways forward

Evaluate both the rebuild and the incremental changes against the stated design goals. Explain where each approach supports or compromises those goals.

Derive a solution from the confirmed needs and constraints before deciding what to change today. Justify complexity by the benefit it delivers. For comparable outcomes, prefer fewer steps, shorter waits, less input, and fewer moving parts. Test both approaches against the same typical and demanding cases. Identify where today's approach wins and challenge assumptions introduced by your proposal.

For user interfaces, explain what people need to notice, understand, and do in each approach. Leave layout, styling, and component choices to the user unless they ask for design work. Consider usability, visual hierarchy, aesthetics, motion, feedback, and delight. A visual or animation can make a product feel polished and distinctive even when it adds no functionality. Before recommending removal, explain what the experience would lose and weigh that against any concrete costs, such as distraction, accessibility barriers, or slower interactions.

Give the final answer under these headings:

## If rebuilt from scratch

Describe what you would build and walk through how it serves the confirmed needs. Explain the key tradeoffs. Create mockups only when explicitly requested. If requested, use realistic data and interactions grounded in the product.

## If the current version is adjusted

Recommend a practical path that works within the existing design or architecture. Explain what to retain, what to change, and which needs would still be underserved. For potential losses, check dependencies, safety, accessibility, and error recovery. Distinguish known uses from plausible ones and weigh ways to preserve their value against the cost of doing so. Say which path you recommend and why.

## Quick changes

Give a numbered list of small, low-risk improvements worth making independently of a redesign, highest payoff for the effort first. Each item should be specific enough to request by number. Name the exact change, where it applies, and the benefit. Skip anything that depends on an open decision. If none qualify, say so.

## Design checklist

For UI reviews, end the report with a scannable reference the user can design from. Translate the design goals into concrete checks for information priority, visuals, and interactions. Omit this section for implementation-only reviews.

- **Information hierarchy** — Group specific values and context by what must be visible at a glance, what should be easy to reach, and what can wait until requested. Use compact tables with realistic example values. When priorities vary by task, show what matters in each situation.
- **Visuals** — List what people should be able to see or understand visually, including cues, relationships, changes over time, and polish worth preserving.
- **Interactions** — List key actions and what should stay visible or unchanged as people perform them.

Use short checkboxes for visuals and interactions. Tie priorities to confirmed needs. For example, “See remaining daylight and the local sunset time together” gives the designer more freedom than specifying a countdown card.
