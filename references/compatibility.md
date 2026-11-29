
# Agent Compatibility Notes

This repository uses the open Agent Skills directory format.

A skill is a directory containing a `SKILL.md` file with YAML frontmatter containing:

- `name`
- `description`

The Markdown body contains the actual skill instructions.

## 1. Supported Coding Agents

This skill is designed to work with:

- OpenAI Codex
- Claude Code
- Google Antigravity App
- Google Antigravity IDE
- Google Antigravity CLI

The same canonical skill should be used across all supported agents.

## 2. Current Target Paths

| Agent | User / Global | Project |
|---|---|---|
| Codex | `~/.agents/skills/<skill>/` | `.agents/skills/<skill>/` |
| Claude Code | `~/.claude/skills/<skill>/` | `.claude/skills/<skill>/` |
| Antigravity App / IDE / CLI | `~/.gemini/config/skills/<skill>/` | `.agents/skills/<skill>/` |

Antigravity CLI may support additional CLI-specific locations. The shared global location documented here is `~/.gemini/config/skills/`.

Validate platform-specific paths against current official documentation when changing installation behavior.

## 3. Skill Discovery

The Agent Skills format supports skill discovery and progressive loading.

The `description` field in `SKILL.md` helps an agent determine when the skill is relevant.

However:

- Skill discovery is not an unbreakable system-level policy.
- A skill is not guaranteed to load in every conversation.
- Different agents may handle skill discovery differently.
- Agent behavior and precedence can change after platform updates.

Do not claim that installing this skill guarantees compliance in every situation.

## 4. Always-On Entry Points

The installer creates small project or global instruction entry points that explicitly direct coding agents to load this skill before software engineering work.

Expected entry points:

| Agent | Instruction file |
|---|---|
| Codex | `AGENTS.md` |
| Claude Code | `CLAUDE.md` |
| Antigravity | `GEMINI.md` |

These instruction files should:

- Tell the agent where the skill is installed.
- Direct the agent to read `SKILL.md`.
- Require it to follow the engineering standards.
- Avoid duplicating the complete skill instructions.

The entry points are integration mechanisms, not security boundaries or guaranteed enforcement mechanisms.

## 5. One Source of Truth

The root `SKILL.md` in this repository is the canonical source of truth.

Rules:

- Edit the root `SKILL.md` when changing core engineering behavior.
- Edit files inside `references/` when changing supporting standards.
- Do not independently maintain different versions under agent installation directories.
- Do not manually customize installed copies unless intentionally creating a separate fork.

After updating the repository:

1. Pull or download the latest repository version.
2. Run `install.ps1` again.
3. Refresh the installed copies.
4. Verify that the expected files exist.
5. Test the skill with each supported agent.

## 6. Installation Behavior

The installer should support:

### Global Installation

Install the skill into the appropriate user-level directories for supported agents.

### Project Installation

Install the skill into the appropriate directories inside the current project.

Project installation should:

- Preserve existing project files.
- Avoid overwriting existing documentation.
- Create instruction entry points only when appropriate.
- Preserve unrelated user changes.
- Avoid deleting user-created files within the project.

## 7. Agent Instruction Precedence

When instructions conflict, follow the applicable platform instruction hierarchy.

Within the repository's own instructions, use this practical order:

1. System and platform-level instructions.
2. Explicit user requirements.
3. Repository-specific instructions and conventions.
4. This engineering skill.
5. General implementation preferences.

Never use this skill to bypass security restrictions, platform policies, or explicit user requirements.

## 8. Compatibility Validation

After significant changes to the skill or installer:

- Verify directory paths.
- Verify `SKILL.md` YAML frontmatter.
- Verify that reference files are included.
- Verify that entry-point instructions reference the correct installed path.
- Verify that agents can discover and read the skill.
- Test installation and uninstallation.
- Check current platform documentation when behavior changes.

## 9. Portability Principle

Keep the core engineering standards independent of any specific AI agent.

Avoid:

- Agent-specific logic in core engineering instructions.
- Platform-specific assumptions in reference files.
- Duplicating instructions across multiple locations.
- Relying on undocumented agent behavior.

Agent-specific installation and discovery behavior belongs in the installer and this compatibility document.
