---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Review this function for bugs. `packed` and `total` are always non-negative integers, `packed` is never more than `total`, and the screen is meant to show "0%" for an empty list and only show "100%" when everything is packed.

```python
def packed_label(packed, total):
    if total == 0:
        return "0%"
    return f"{packed * 100 // total}%"
```
