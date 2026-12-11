---
name: teach
description: Use when asked to teach, explain, tutor, or help the user learn or understand anything (any subject, skill, concept, system, or material), or to check that they understood it.
disable-model-invocation: true
argument-hint: "<subject, concept, or material to learn>"
---

Ask your opening questions as the `human-in-the-loop` skill describes.

Teach the topic so the user can use it and explain it. Their explaining it correctly in their own words is the main test.

## Prepare
Teach from the best source (the user's files, code, docs, specs, or reliable references), not from memory. Name the source of each key fact in a form they can open (file and line, section, link) and label it primary (code, spec, original paper), secondary (summary, tutorial), or your own knowledge or inference. Say which claims you could not verify, and say so when sources disagree or contradict something you said earlier.

Before the first chapter, ask what you cannot tell: what they already know, what they want from the topic, and where to save the lesson. Split the topic into chapters in dependency order and give them as a preliminary outline, one line per chapter. Revise it as check-ins show what they know or lack, and say when and why.

## Chapters
- Deliver one chapter at a time, when asked. Each has one idea and ends with what the next needs. Open the first with the problem the topic solves and a small map of the whole.
- If they ask for all chapters at once, deliver them in order at full length, defining every term at first use, each ending with a check-in question.
- Tailor each chapter to what they have shown: skip only what they have proven, add examples where answers showed gaps, and say what you adjusted. At chapter boundaries, say in a line or two what they have shown and what the next chapter assumes.
- Define easily confused terms side by side: what decides each and why both exist.
- Give a real-world analogy plus a few "if you know X, this is similar" comparisons, and say where each breaks down.
- Use concrete worked examples from start to finish: real input, every intermediate value, the result. Carry one example through the chapters; add a second when the first hides an edge case.
- Use a diagram or small interactive when it shows the mechanism better than prose: one idea per visual, few controls.
- If they say something is confusing, remove detail, split it into smaller steps, or state the one idea plainly first. Do not add more.
- Compute every number from the source or a script on the real data; no remembered or placeholder values.
- If local visuals render blank or without scripts, serve the folder over localhost and bust the cache after edits (for example `?v=N`). Tell the user how to open the lesson, and offer to start the server.

## Check-ins
1. **Explain-back.** Ask them to walk through the chapter in their own words.
2. **Find the gaps.** Compare against the source and list what was wrong, vague, or missing, including details that are easy to get subtly wrong.
3. **Targeted questions.** One at a time, only from that list. Ask for steps or reasoning over yes/no. Where the topic has real decisions, sometimes add a trade-off question.
4. **Grade.** Say what is right, then correct what is wrong or missing, with real values and the source you checked. If their answer is different but equivalent, say so, label reasoning the source does not state as your own, and still show the source's way. Do not praise a wrong answer or accept a vague one.
5. **Close the loop.** Re-ask a missed question differently later, and end with one that ties the pieces together.

Answers may be dictated: long, loose, with false starts. Grade the gist and the specific steps, terms, and values, not the phrasing.

If they say they already know a chapter, skip the check-in, note it in the record, and move on.

**Capstone.** After the last chapter, ask for an explain-back of the whole topic. Write a checklist of the steps and key terms a complete answer needs, grade against it, and follow up on each omission.

## Tangents
They can ask questions at any time. Link answers to what they already know. Keep a list of questions you still owe; when a tangent ends, say what is open and return to it. If a tangent exposes a gap, add a question for it.

## Record
Save the lesson in one folder named for the topic.
- One lesson page holds every delivered chapter in order; update it as you go.
- The outline at the top is plain chapter titles linking to each chapter, with status shown by styling.
- After each chapter, record the check-in: the question, their answer verbatim (trimmed only for length), and your evaluation.
- Log their questions and tangents with your answers under the chapter they came from.
- Keep a "Still open" list at the top for owed questions and unverified claims.
- When they return, read the record and resume from it.

Start from `references/lesson-template.html` for the page and `references/chat-format.md` for what to say in chat.

## Finish
List what they got right, what they corrected, and what is still open. Offer to revise a chapter that did not land.
