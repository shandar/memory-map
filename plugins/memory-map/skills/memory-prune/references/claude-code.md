# Memory Prune: Claude Code Storage Guide

**Files.** The *memory file* is the markdown file named `memory` in the `~/.memory-map` folder. Backups are markdown files in `~/.memory-map/backups`.

Storage: the memory file. Backups go in `~/.memory-map/backups/`.

Use your own file tools (read, write, edit) for every step below.

---

## Reading memory

Read the memory file. If it does not exist, ask the user once: "Did you use memory-map before version 0.2.2? If so, tell me where your older memory file is."
If they give a path, run memory-map's first-run step to bring it over, then continue.
Otherwise there is nothing to prune: say so and stop.

---

## Backup before pruning

**Always create a backup first:** copy the current file to
`~/.memory-map/backups/memory-YYYYMMDD-N`: today's date, and N the lowest number
not already used for today (1, 2, 3...). Never overwrite an existing backup. Read the
backup and confirm it matches the original line for line.

This protects the user from accidental data loss. Backups can be removed later if
not needed.

---

## Applying approved changes

Pruning changes many entries at once, so write the cleaned file in one go rather
than editing section by section.

### Step 1: Build the cleaned content

Construct the new file content with:
- All entries the user approved to keep, word for word
- Consolidated entries replacing the originals
- Renumbered headings (`## 1.`, `## 2.`, etc.) starting from 1
- Updated `Last updated:` date

### Step 2: Write the new file

Write the cleaned content to the memory file, keeping the format:

```markdown
# Claude Memory Map
Last updated: [date]

## 1. CURRENT STATE SNAPSHOT (date)
[content]

## 2. [LABEL]
[content]
```

### Step 3: Verify

Read the file again. Compare the line count and entry count with the backup.

---

## Restoring from backup

If anything went wrong, copy the most recent file from `~/.memory-map/backups/` back
to the memory file.

---

## After pruning

Return to Step 6 of the main skill file and show the user:
- Lines before/after
- Entries before/after
- Backup file path (in case they want to restore later)
