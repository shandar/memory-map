# memory-map

A complete memory loop for Claude. Snapshot, recall, and prune project context across sessions, so you never re-explain your project at the start of a conversation.

## How it works

Two tiers. The *memory file* is the markdown file named `memory` in the `~/.memory-map` folder. The *STATUS file* is the markdown file named `STATUS` in a project's root folder (STATUS plus the markdown extension, the name existing STATUS files already use).

| Tier | Where | Answers |
|------|-------|---------|
| Global index | the memory file (Claude Code) or the memory tool in the Claude apps | What am I working on across everything? |
| Per project | STATUS file in the project root | Where exactly did I leave off in this one? |

Three skills:

- **memory-map** saves the session at close, and restores one project from its STATUS file
- **memory-recall** gives a cross-project briefing at the start of a session
- **memory-prune** proposes a cleanup of stale entries and changes nothing without your yes

## Commands

| Command | What it does |
|---------|--------------|
| `/memory-map:save` | Snapshot this session: global index + this project's STATUS file |
| `/memory-map:status [project]` | Restore one project from its STATUS file |
| `/memory-map:recall [topic]` | Cross-project briefing from memory |
| `/memory-map:prune` | Propose a cleanup; nothing changes without your yes |

You can also just talk: "save this", "catch me up on [project]", "what do you remember".

## First run

When there is no the memory file yet, memory-map asks whether you used it before version 0.2.2 and, if so, where your older memory file is. It copies that file unchanged and leaves the original where it is. Otherwise it starts a new one.

## What it touches

Markdown instructions only. In Claude Code it reads and writes files in `~/.memory-map/` (the memory file, plus a dated backup in `~/.memory-map/backups/` before each change), and the STATUS file plus `.gitignore` in the project root. It asks for the project root if the current folder is not a project, and never writes those two files into your home folder. It never stores anything that unlocks an account, a service, or a payment: only where such things live.

MIT licensed. Built by Shandar Junaid, Affordance Design Studio.
