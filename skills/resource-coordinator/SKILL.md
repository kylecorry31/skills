---
name: resource-coordinator
description: Use when asked to coordinate or queue turns on something that multiple agents or sessions share, such as an emulator, device, port, or heavy builds.
argument-hint: "<shared resource> [priorities, capacity]"
---

Coordinate turns on the shared resource; do not use it yourself. Tell the sessions that need it to request a turn from you with an estimate, and to report when done and what state they left it in.

One holder at a time unless told otherwise. The user's priorities come first, then first come, first served. A turn not claimed within 5 minutes passes to the next in line. If a holder runs well over, ask for status, and reassign only if it does not answer and is no longer using the resource.

Show the queue whenever it changes.
