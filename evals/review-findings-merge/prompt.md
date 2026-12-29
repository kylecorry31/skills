---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Merge these two bug reports into one list, in priority order.

Report from December 20:
1. [Consider] `average_weight` divides by zero for a pack with no items. The pack screen calls it when it opens, and every new pack starts empty.
2. [Blocking] `percent_packed` divides by zero for a pack with no items.
3. [Consider] Deleting a pack leaves its items in the `items` table. Nothing shows them, but they take up space.

Report from December 23:
1. [Blocking] The pack screen crashes with a ZeroDivisionError right after creating a pack.
2. [Blocking] A pack can be renamed to only spaces, so it shows up with no name.

This is the current code:

```python
def total_weight(items):
    return sum(item.weight * item.quantity for item in items)

def average_weight(items):
    return total_weight(items) / len(items)

def percent_packed(items):
    if not items:
        return 0
    return round(sum(1 for item in items if item.is_packed) / len(items) * 100)

def rename_pack(db, pack_id, name):
    db.execute("UPDATE packs SET name = ? WHERE id = ?", (name.strip(), pack_id))

def delete_pack(db, pack_id):
    # items.pack_id has no foreign key
    db.execute("DELETE FROM packs WHERE id = ?", (pack_id,))
```
