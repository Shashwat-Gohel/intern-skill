# Agent compatibility notes

This repository uses the open Agent Skills directory format: a skill directory with a `SKILL.md` file containing YAML frontmatter (`name`, `description`) and Markdown instructions.

## Current target paths

| Agent | User/global | Project |
|---|---|---|
| Codex | `~/.agents/skills/<skill>/` | `.agents/skills/<skill>/` |
| Claude Code | `~/.claude/skills/<skill>/` | `.claude/skills/<skill>/` |
| Antigravity App / IDE / CLI | `~/.gemini/config/skills/<skill>/` | `.agents/skills/<skill>/` |

Antigravity CLI may support additional CLI-specific locations, but `~/.gemini/config/skills/` is the shared global location documented for the App, IDE, and CLI.

## Always-on caveat

The Agent Skills format is designed for discovery and progressive loading. The `description` field helps the agent decide when to load the full skill. It does not create an unbreakable system-level policy.

The installer adds small entry-point instructions:
- Codex: `AGENTS.md`
- Claude Code: `CLAUDE.md`
- Antigravity: `GEMINI.md`

These entry points explicitly tell the agent to read the skill before software work. Platform behavior and precedence can change; validate after major agent updates.

## Keep one source of truth

Edit the root `SKILL.md` in this repository. Do not independently edit the copies under the agent directories. Pull updates and rerun `install.ps1` to refresh them.
