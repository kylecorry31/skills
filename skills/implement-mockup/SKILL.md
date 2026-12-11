---
name: implement-mockup
description: Implement or update one piece of a UI to match a drawing or mockup.
disable-model-invocation: true
argument-hint: "<mockup image or file> <which part of the UI to implement>"
---

Follow the `human-in-the-loop` skill.

Implement the named part of the UI shown in the mockup, creating it or updating the existing UI to match. Change only that part; ignore the rest of the mockup.

Build only the UI. Wire it to data and actions that already exist, but do not write business logic that is missing. Use placeholder data and no-op handlers for anything without a backing implementation.

Treat the mockup as a rough sketch of structure, content, and behavior, not a pixel spec. Use the project's existing components, theme, spacing, and conventions in place of the sketch's exact sizes, colors, fonts, and alignment, and adjust anything the sketch gets awkward or inconsistent with the rest of the app. Before building, ask about places where the sketch conflicts with the existing UI or leaves out a state that matters, such as empty, loading, or error.

In the final summary, list each place you deliberately deviated from the mockup and what is stubbed.
