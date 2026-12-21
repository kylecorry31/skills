---
name: review-findings
description: Use when reporting the findings of a review, such as a code or translation review.
---

Report only real problems: each finding needs a concrete trigger and impact. No findings is a fine result; then output only `No issues found.`, plus any note on partial coverage. When verifying supplied findings, list each one with whether it holds and why, including those that do not.

- **Blocking**: gives wrong, unsafe, or broken results in normal use, or is a serious regression. Needs a fix or an explanation of why it is not a problem.
- **Consider**: a real but rare, minor, or limited problem, or a trade-off the author may accept.

Number the findings and order them by severity. The review that uses this format says what a finding's location and details hold.

```
# <Review type> Results

## 1. [<Blocking|Consider>] <one-line description> (<location>)

<details>
```

If you covered only part of the scope or lacked needed expertise, say so at the end.

If asked to save the report without a filename, use `.scratch/<review-type>-<timestamp>-<slugified-short-description>.md`.
