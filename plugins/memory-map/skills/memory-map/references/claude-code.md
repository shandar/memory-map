# Memory Map: Claude Code Storage Guide

Storage: `~/.memory-map/memory.md`, a structured markdown file that persists across
all Claude Code sessions. Backups go in `~/.memory-map/backups/`.

Use your own file tools (read, write, edit) for every step below.

---

## First run

If `~/.memory-map/memory.md` does not exist:

1. Ask the user once: "Do you have a memory file from an earlier version of memory-map
   that you want to bring over? If so, tell me where it is."
2. If they give a path, read that file and write its content unchanged to
   `~/.memory-map/memory.md`. Leave the original file where it is.
3. Otherwise, create `~/.memory-map/memory.md` with the header from "File format" below.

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
   `~/.memory-map/backups/memory-YYYYMMDD-HHMMSS.md`, using the current date and time.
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
