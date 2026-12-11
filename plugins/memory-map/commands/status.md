---
disable-model-invocation: true
description: Restore one project's context from its STATUS file
argument-hint: "[project]"
---

Use the memory-map skill in READ mode.

Project: $ARGUMENTS

If no project is given, use the STATUS file in the current folder. If there is none, say so and offer /memory-map:recall for the cross-project view. Present the 30-second briefing, not a report.
