# Memory Recall: Claude Code Storage Guide

**Files.** The *memory file* is the markdown file named `memory` in the `~/.memory-map` folder.

Storage: the memory file

---

## Reading memory

Read the memory file with your file tools.

If the file does not exist, ask the user once: "Did you use memory-map before version 0.2.2? If so, tell me where your older memory file is."
If they give a path, run memory-map's first-run step to bring it over, then continue.
Otherwise memory is empty. Respond:

> No stored memory yet. I will start tracking once we build something worth remembering. Say "save this" or use memory-map at the close of a productive session.

---

## Parsing the file

The file uses this structure:

```markdown
# Claude Memory Map
Last updated: [date]

## 1. CURRENT STATE SNAPSHOT (date)
[content]

## 2. PROJECT DELIVERABLES
[content]
```

Parse each `## N. CATEGORY LABEL` heading and its body. Sort by priority:

**Tier 1 (always surface):**
- `## 1. CURRENT STATE SNAPSHOT (...)`, which should always be entry #1
- Entries containing "pending", "next", "upcoming", "imminent"

**Tier 2 (surface on context request):**
- `[PROJECT] DELIVERABLES` / `EVENT` / `EMAILS` / `EDITIONS` / `BRIEF`

**Tier 3 (surface only if directly relevant):**
- Personal operating preferences
- Design system details
- Historical context, completed work

---

## After reading

Return to Step 3 of the main skill file and present the recall in the appropriate format
based on the trigger (proactive / on-demand / specific).
