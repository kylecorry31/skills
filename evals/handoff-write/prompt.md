---
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

I need to stop here, write a handoff for the temporary path cleanup, call it temporary-path-cleanup. Backtrack makes paths automatically and they pile up, so we're deleting the temporary ones after 30 days. The setting for the number of days is done in settings.py, the cleanup itself isn't written yet. I tried running it every time the app opens but that made startup slow, so it needs to be a daily background job. Never delete a path the user renamed, that's a decision I made because people lose paths they care about. I don't want this to touch beacons at all.
