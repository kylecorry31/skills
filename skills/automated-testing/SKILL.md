---
name: automated-testing
description: Use when writing, updating, reviewing, or fixing unit tests or end-to-end tests.
---

## Automated Testing Guidelines

- Reduce duplication with parameterized tests, helper functions, and shared setup.
- Prefer unit tests over e2e tests.
- Seed the starting state of expensive e2e tests instead of driving setup through the UI.
- Use TDD: before fixing a bug, write a test that fails because of it; before refactoring, make sure tests cover the behavior and pass.
- Use mutation testing: before finishing, apply plausible mutations one at a time, strengthen tests for surviving mutants, revert, and report findings.