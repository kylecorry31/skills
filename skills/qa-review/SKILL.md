---
name: qa-review
description: Use when asked to perform a QA review of changes.
disable-model-invocation: true
argument-hint: "<changes: branch, tag range, PR, or feature> [build, device, time limit]"
---

Run acceptance tests on the named changes, including edge cases and alternate paths, based on the docs, release notes, and issues. Interact only with visible elements. Take screenshots often, and watch the logs for crashes, errors, and warnings.

- Confirm the installed build contains the target changes. Choose reasonable defaults, and ask only when a missing detail would change the testing.
- Prefer a release/staging build and an emulator. On a physical device, get permission before you install builds or change settings, and tell the user when you are done with it.
- Do not change the code under test, except for approved temporary logging that you remove afterward. You may add helper tests.

## Manual checklist
If the user wants to test it themselves, don't run the tests. Write `.scratch/qa/<name>/checklist.md` with checkboxes, each giving the steps and expected result. Group checks by where they happen, such as at a desk or outdoors, and combine checks that can be done together. List any setup first. Skip the sections below.

## Live tracking
Before testing, create `.scratch/qa/<name>/TODO.md`, with one line per scenario or edge case, and `.scratch/qa/<name>/review.md`. Update both after every test so the user can follow along.
- **Before each test:** decide the expected behavior from docs and conventions, not from the current build. Mark the test `[~]` and save.
- **After each test, before starting the next:** save its screenshots to `.scratch/qa/<name>/assets/`. Add its result and gallery row to `review.md`. Mark it `[x]` for done or `[!]` for failed or blocked in `TODO.md`.

## `review.md` format
```markdown
# <Release/Change> QA Findings

## Test Results
### <Feature>
- **PASS / FAIL / PARTIAL / NOT TESTED**: What was tested (commit/issue/PR) and result. For FAIL/PARTIAL, link Appendix letter with repro steps, build/device, repro rate, logs, and screenshots. List blocked scenarios as NOT TESTED here and in the gallery, with why and how to test manually.

## Appendix
### Appendix A
<Repro steps, stack traces, logs, screenshots>

## Screenshot Gallery
| Test | Status | Screenshot | What was verified |
| --- | --- | --- | --- |
| <Scenario> | PASS/FAIL/PARTIAL/NOT TESTED | ![label](assets/file.png) or reason blocked | <brief note> |
```
