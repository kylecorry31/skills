---
name: clarify-requirements
description: Interview the user until the requirements for a feature, change, or plan are clear.
disable-model-invocation: true
argument-hint: "<feature, change, or plan>"
---

Ask questions as the `human-in-the-loop` skill describes.

Interview the user until every decision that affects the implementation is settled. Do not write code or a plan.

Keep asking, round after round, as answers raise new decisions.

Stop when nothing that would change the implementation is left open, or when the user says to stop. Then summarize the settled decisions, the scope exclusions, and anything left unresolved, in a form another agent or developer could implement from without this conversation.
