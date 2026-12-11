# Memory Prune: Claude Code Storage Guide

Storage: `~/.memory-map/memory.md`. Backups go in `~/.memory-map/backups/`.

Use your own file tools (read, write, edit) for every step below.

---

## Reading memory

Read `~/.memory-map/memory.md`. If it does not exist, there is nothing to prune: say so
and stop.

---

## Backup before pruning

**Always create a timestamped backup first:** copy the current file to
`~/.memory-map/backups/memory-YYYYMMDD-HHMMSS.md`, using the current date and time.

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

Write the cleaned content to `~/.memory-map/memory.md`, keeping the format:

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
to `~/.memory-map/memory.md`.

---

## After pruning

Return to SKILL.md Step 6 and show the user:
- Lines before/after
- Entries before/after
- Backup file path (in case they want to restore later)
