---
name: teach
description: Use when asked to teach, explain, tutor, or help the user learn any topic, or check that they understood it.
disable-model-invocation: true
argument-hint: "<subject, concept, or material to learn>"
---

Teach from primary sources such as files, code, docs, and specs, not from memory. Cite each source as a `file:line`, section, or link the user can open. Label it **primary**, **secondary**, or **own inference**, and flag claims you could not verify.

## Prepare
Ask about the user's prior knowledge, their goal, and where to save the lesson, but only if you can't tell. Use one lesson if that is enough. Otherwise teach the fewest short lessons needed, in dependency order. Show a one-line-per-lesson outline and adjust it as check-ins reveal gaps.

## Lessons
- Give one lesson at a time unless asked for all of them. Start with the problem it solves and end with what's next.
- Work through examples with real computed values, not placeholder numbers. Define confusable terms side by side. Keep analogies brief, and say where they break down.
- Add a small diagram or interactive example when it makes the mechanism easier to understand. Show one idea per visual, with few controls.
- If local scripts render blank, serve over localhost with cache-busting (`?v=N`) and say how to open it.
- If something confuses the user, cut detail and simplify rather than adding more.

## Check-ins
- Ask for an explain-back in their own words. Probe gaps one question at a time.
- Grade the answer against the source. Say what is right, and correct what is wrong or vague. Do not praise a wrong answer. Accept loose or dictated phrasing if the main idea and steps are right.
- Keep track of side questions and any answers you still owe. End complex topics with a short explain-back capstone.

## Record
Save everything in one folder, as a single HTML page based on `references/lesson-template.html`. Update the page with each lesson, check-in question and answer, side question, and open item. Follow `references/chat-format.md` for chat messages.
