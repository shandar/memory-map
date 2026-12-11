# Memory Map: Claude Code Storage Guide

Storage: `~/.memory-map/memory.md`, a structured markdown file that persists across
all Claude Code sessions. Backups go in `~/.memory-map/backups/`.

Use your own file tools (read, write, edit) for every step below.

---

## First run

If `~/.memory-map/memory.md` does not exist:

1. Ask the user once: "Did you use memory-map before version 0.2.2? If so, tell me where your older memory file is."
2. If they give a path, read that file and check it looks like a memory-map file (a
   `# Claude Memory Map` header or `## N.` sections). If it does, write its content
   unchanged to `~/.memory-map/memory.md`, then read both files and confirm they match
   line for line. Leave the original file where it is.
3. Otherwise, create `~/.memory-map/memory.md` with the header from "File format" below.

Skip the backup step below right after a first run: there is nothing to back up yet.

---

## Reading memory

Read `~/.memory-map/memory.md`. Parse it as numbered sections: each entry is a
`## N. LABEL` block. Note the existing entry numbers before writing.

---

## File format

```markdown
# Claude Memory Map
Last updated: [date]

## 1. CURRENT STATE SNAPSHOT (date)
[content]

## 2. PROJECT DELIVERABLES
[content]

## 3. EVENT DETAILS
[content]
```

Rules:
- Each entry is a `## N. CATEGORY LABEL` heading followed by one paragraph of content
- Entries are dense, fact-packed, no prose
- Max ~300 characters per entry body (keep it scannable)
- File should stay under 200 lines total

---

## Writing memory

1. **Read first, always.**
2. **Back up before any change.** Copy the current file to
   `~/.memory-map/backups/memory-YYYYMMDD-N.md`: today's date, and N the lowest number
   not already used for today (1, 2, 3...). Never overwrite an existing backup. Read
   the backup and confirm it matches the original line for line.
3. **Edit only the sections that change.** Replace a single `## N. LABEL` section in
   place, so entries you are not changing are never retyped.
4. **New entry:** add it at the end as the next `## N. LABEL` section.
5. **Verify:** read the file again and confirm your changes are there.

---

## Constraints

- Keep each entry body under 300 characters
- Keep the whole file under 200 lines
- `CURRENT STATE SNAPSHOT` is always entry #1, always replaced
- Never edit any file outside `~/.memory-map/` and the project's `STATUS.md` and `.gitignore`

---

## After writing

Return to SKILL.md Step 4 (update STATUS.md), then Step 5 (present the memory map summary to the user).
