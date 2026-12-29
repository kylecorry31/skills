---
name: streamline
description: Bounce ideas around from first principles to catch overthinking, identify a feature's core use, eliminate scope creep, or simplify existing behavior.
argument-hint: "<idea or feature to simplify> [constraints]"
---

Help the user find the simplest version that meets the core need. Say when you disagree, and recommend a path. Make changes only when asked.

1. Inspect the code, docs, or proposal.
2. Ask what the user uses it for, unless they already said. Do this before proposing solutions. Separate the core need from nice-to-haves, inherited assumptions, and speculative edge cases.
3. List the facts and assumptions that could change the decision, and a cheap way to check each assumption. Ask about priorities instead of assuming them.
4. Compare the options below. Give every recommendation one number (1.1, 1.2, 2.1) so the user can reply by number.
   - **From scratch:** derive the simplest design from first principles, and say what it drops. Treat the current layout, components, and behavior as optional. Reuse them only if they win on merit.
   - **Incremental:** what to cut, keep, or simplify in the current version. List changes that are ready to apply first, and mark them **Quick**. Include real risks to dependencies, accessibility, and error recovery.
