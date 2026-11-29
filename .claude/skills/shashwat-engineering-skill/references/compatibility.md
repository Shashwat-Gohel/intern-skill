# Compatibility & Environment Guidance (Claude Code)

This skill is designed exclusively for **Claude Code** using the native Agent Skills format (`SKILL.md` + `references/`).

## 1. Claude Code Skill Discovery

| Scope | Skill Location |
|---|---|
| **Project-level** | `.claude/skills/shashwat-engineering-skill/` |
| **Global (user-level)** | `~/.claude/skills/shashwat-engineering-skill/` |

- `SKILL.md` at the skill root is the canonical entry point.
- `CLAUDE.md` in a project is optional and belongs to the project team; never overwrite existing `CLAUDE.md` rules.
- Invoke manually with `/shashwat-engineering-skill` or let Claude Code load it automatically when relevant.

## 2. Working Safely in Existing Codebases

When entering an unfamiliar company or open-source repository:

1. **Detect the actual stack first:** Inspect package manifests (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `pom.xml`), lockfiles, and runtime configs before assuming versions or commands.
2. **Respect existing tooling:** Use the project's configured package manager, test runner, linter, and formatter rather than introducing competing tools.
3. **Preserve backward compatibility:** Avoid breaking public APIs, database schemas, or existing CLI contracts unless explicitly requested.
4. **Keep changes portable:** Avoid OS-specific assumptions (e.g., hardcoded Windows paths) in cross-platform codebases.
5. **Check dependencies before adding new ones:** Prefer existing project utilities or standard library features; evaluate license, maintenance, and security before adding packages.
