---
name: automated-testing
description: Use when writing, updating, reviewing, or fixing unit tests or end-to-end tests.
---

## Automated Testing Guidelines

- Reduce duplication with parameterized tests, helper functions, and test fixtures.
- Prefer unit tests over e2e tests.
- Seed the starting state of expensive e2e tests instead of driving setup through the UI.
- Use TDD: write a failing regression test before fixing a bug; before refactoring, ensure characterization tests cover the behavior.
- Run mutation testing before finishing: kill surviving mutants, revert the mutations, and report findings.