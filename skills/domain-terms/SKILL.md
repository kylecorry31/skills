---
name: domain-terms
description: Use when the user describes something in roundabout words, analogies, or hedges ("sort of like", "not sure how to describe it") and a standard domain term would name it more precisely, or when asked what a domain term means or which term fits a description.
argument-hint: "<term to define, text to match to terms, or an area to list common terms for>"
---

Teach the user the domain vocabulary for what they are asking, so their next request is sharper. A precise term narrows the work and the search for references. Never change what they asked for; the rewording is a suggestion.

## Finding the terms
- Use the project's own vocabulary first (identifiers, docs, glossary, existing names), and confirm each one exists there. Then use the field's standard terms. When the two differ, show both.
- Say how sure you are. Mark the best match, list other candidates as possible, and say so when you are unsure a term exists. Look it up rather than guess.
- If the user guessed a term and it is wrong, say so plainly and give the right one with how they differ.

## The table
One row per candidate meaning. If it is not clear which term they mean, give several rows, best match first, each with a different rewrite so they can pick.

| You said | Likely term | What it means | Say it as |
| --- | --- | --- | --- |
| Their words, quoted and trimmed | The term (best match or possible) | A domain-rich definition: what it is, what controls or measures it, and how it differs from the terms people mix it up with | Their sentence rewritten with the term, in their voice |

For example, for "resonance (I think that's the term for persistence)":

| You said | Likely term | What it means | Say it as |
| --- | --- | --- | --- |
| "resonance... persistence" | Decay (best match) | How long a sound takes to fall from its peak to silence, shaped by an envelope. Resonance is a filter's emphasis near a frequency; it can cause ringing but is not the length of it. | "The real call decays more slowly." |
| | Reverb tail (possible) | The room's echoes continuing after the source stops. | "The real call has a longer reverb tail." |

## When it runs on its own
Run it when a request describes a concept in several words and a term exists that is clearly more precise. Skip it when their wording is already precise, the term is everyday, or you already gave it in this conversation.

Show the table, then carry on with the best match, and note which row you used. If the rows would lead to different work, ask which they mean as the `human-in-the-loop` skill describes.

## When invoked
- **A term:** define it as in the table, with the terms it is confused with.
- **Text:** match it to terms as above.
- **An area, or nothing:** list the common terms for that area, or for the project and work in the conversation. Group them and keep to the ones they are most likely to need, each with a meaning and an example phrase.
