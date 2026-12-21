---
name: automated-testing
description: Use when writing, updating, reviewing, or fixing unit tests or end-to-end tests, fixing bugs, or refactoring.
---

## Automated Testing Guidelines

- Reduce duplication with parameterized tests, helper functions, and test fixtures.
- Prefer unit tests over e2e tests.
- Test through public interfaces and the ways users interact with the product, not internal methods or helpers.
- Seed the starting state of expensive e2e tests instead of driving setup through the UI.
- Use TDD: write a failing regression test before fixing a bug; before refactoring, ensure characterization tests cover the behavior.
- Before finishing tests you wrote or changed, run mutation testing on the code they cover: kill surviving mutants, revert the mutations, and report findings.