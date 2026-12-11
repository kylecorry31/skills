---
name: qa-review
description: Use when asked to perform a QA review of changes
disable-model-invocation: true
argument-hint: "<changes to test: branch, tag range, PR, or feature> [build, device, time limit]"
---

Follow the `human-in-the-loop` skill.

Test the named changes as a user would, to judge whether they are ready to roll out. Use the available documentation (user guide, release notes, in-app text, work items) to find every new feature, change, and bug fix, and exercise each, including edge cases and alternate paths. Interact only with visible elements, and confirm what is on screen with screenshots.

Test only the changes the user named. Before testing, confirm the installed build contains them (version, commit, or branch). For a smoke test or under a time limit, cover only the major changes, with the same tracking files.

If the user has not given the scope, build, URL, device, or time limit and you cannot determine them, ask before testing. Follow the user's build, URL, and device instructions. Otherwise prefer a release or staging build over a debug build, and use an emulator. On a physical device, do not install builds or change settings unless the user said you may, and tell them when you are done so they can unplug it.

You may write automated tests to help. Do not modify the code under test, except temporary log statements the user allows (remove them afterward). Report bugs in the findings; let the developers fix them.

## Tracking
Before the first test, create `.scratch/<name-for-review>-qa/TODO.md` with one item per scenario (including edge cases and alternate paths), and `.scratch/<name-for-review>-qa/review.md` from the template below. `TODO.md` is your task list. Keep both current so another reviewer can resume:
- Before running a scenario, decide its correct result from the documentation, the previous release, or consistency with the rest of the app, not from what the build does. Mark it `[~]` and save.
- When it finishes, add its result to `review.md` in the same turn and mark it `[x]` if complete or `[!]` if blocked or failed.

Watch the logs for crashes, errors, and warnings even when the screen looks right. For each failure, record the build, device, exact steps, expected and actual results, and how often it reproduces.

```markdown
# <Release Version Name> QA Findings

## Test Results

### <Feature 1>
- **PASS**: Describe what was tested (include commit/issue/PR number) and why you believe it behaved as expected. No appendix needed.
- **FAIL**: Describe what was tested (include commit/issue/PR number) and why you believe it did not behave as expected. Include repro steps, stack traces, screenshots, and other details that a developer would find useful to fix this in the Appendix section. Include the Appendix letter here.
- **PARTIAL**: Describe what was tested (include commit/issue/PR number) and why you are unsure if it behaved as expected or not. Include repro steps, stack traces, screenshots, and other details that a developer would find useful to fix this in the Appendix section. Include the Appendix letter here.
- **NOT TESTED**: Describe what you couldn't test and why. Provide steps for how to test this manually if possible. No appendix needed.

### <Feature 2>
...

### <Feature 3>
...

### Misc. Features
You can put small changes here rather than creating feature sections. Use the same format as the feature sections.

## Appendix

### Appendix A
Put detailed stack traces, screenshots (use markdown images), etc. here. Screenshots and other large assets can be stored in `.scratch/<name-for-review>-qa/assets/`.

### Appendix B
...
```
