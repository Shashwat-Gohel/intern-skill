# Compatibility & Environment Guidance

This document tells the agent how to work safely inside any existing project environment without breaking the codebase, conflicting with existing tooling, or introducing portability problems.

Read this before modifying code, running commands, or installing dependencies in an unfamiliar project.

---

## 1. Detect the Actual Stack Before Doing Anything

Never assume a project's language, framework, runtime version, or tooling. Always inspect first.

| What to look for | Where to look |
|---|---|
| Node.js / JavaScript | `package.json`, `.nvmrc`, `.node-version`, `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml` |
| Python | `pyproject.toml`, `setup.py`, `requirements.txt`, `Pipfile`, `.python-version`, `poetry.lock` |
| Java / Kotlin | `pom.xml`, `build.gradle`, `build.gradle.kts`, `.java-version` |
| Go | `go.mod`, `go.sum` |
| Rust | `Cargo.toml`, `Cargo.lock` |
| Ruby | `Gemfile`, `.ruby-version` |
| PHP | `composer.json` |
| .NET / C# | `*.csproj`, `*.sln`, `global.json` |
| Docker | `Dockerfile`, `docker-compose.yml` |
| Environment | `.env`, `.env.example`, `config/`, `settings/` |

Identify:
- The runtime version actually used (not the latest available).
- The package manager already in use — do not introduce a competing one.
- The test runner, linter, and formatter already configured.
- Build and start commands from `package.json` scripts, `Makefile`, or project docs.

---

## 2. Use the Project's Existing Tools — Never Introduce Competing Ones

If the project uses `npm`, do not run `yarn` or `pnpm`. If it uses `pytest`, do not add `unittest`. If it uses `eslint`, do not add a second linter.

**Before running any tool:**
- Verify it is installed and expected by the project.
- Check the project documentation or `package.json` scripts to find the correct command.
- Respect version constraints from lockfiles — do not silently upgrade locked dependencies.

**When a tool is missing:**
- Ask before installing it.
- Do not assume it is safe to install globally.

---

## 3. Environment Variables and Configuration

Many projects rely on environment variables for database URLs, API keys, feature flags, and service credentials.

Before running the application or tests:
- Check whether `.env.example` or similar documentation explains required variables.
- Never commit real secrets to source control.
- Never print secret values in output or reports.
- Do not overwrite an existing `.env` file.
- If a required variable is missing, explain what is needed and why — do not guess values.

If a project uses a secrets manager (Vault, AWS Secrets Manager, GCP Secret Manager, etc.), do not bypass it by hardcoding values.

---

## 4. Respect Existing Naming Conventions and Code Style

Every project has established conventions. Find them before writing code.

Check for:
- An `.editorconfig` file for indentation, line endings, and encoding.
- A linter configuration (`eslint`, `pylint`, `flake8`, `rubocop`, `golangci-lint`, etc.).
- A formatter configuration (`prettier`, `black`, `gofmt`, `rustfmt`, etc.).
- Naming patterns used in the existing codebase (camelCase, snake_case, PascalCase).
- File organization patterns (feature-based, layer-based, etc.).

Apply the existing conventions in new code. Do not reformat existing code unless that is the explicit task.

---

## 5. Cross-Platform Portability

If the project is intended to run on multiple operating systems, write portable code.

**Common portability mistakes to avoid:**

- **Hardcoded Windows paths:** Use path-joining utilities (`os.path.join`, `path.join`, `filepath.Join`) rather than hardcoded `\` or `/` separators.
- **Platform-specific shell commands:** Avoid Bash-only syntax in scripts that must run on Windows, and avoid PowerShell-only syntax in projects that must run on Linux/macOS.
- **Absolute home directory paths:** Use environment variables (`HOME`, `USERPROFILE`, `~`) rather than hardcoded user directories.
- **Line endings:** Be aware of CRLF vs LF differences — check `.gitattributes` for the project's policy.
- **Case-sensitive file systems:** macOS and Windows are often case-insensitive; Linux is case-sensitive. Use consistent file name casing.

---

## 6. Backward Compatibility

Do not silently break existing behavior when modifying code.

Before changing an API, function signature, database schema, or public interface:
- Identify all callers or consumers of that interface.
- Determine whether the change is backward-compatible.
- If it is breaking, explain the impact and ask for guidance before proceeding.
- Prefer additive changes (new optional parameters, new endpoints) over breaking ones.

When modifying a database schema:
- Write migration files; do not alter tables in place without a migration.
- Test that existing data is compatible with the new schema.
- Never drop columns or tables without explicit authorization.

---

## 7. Installing New Dependencies

Before adding any dependency, verify:

1. Does the project already have a utility that does this? (Check existing code first.)
2. Is the dependency well-maintained and actively supported?
3. Is it compatible with the project's existing runtime version?
4. Does its license allow use in this project?
5. Does it introduce known security vulnerabilities? (Check `npm audit`, `pip-audit`, `cargo audit`, etc.)
6. Does adding it conflict with any locked dependency versions?

Always explain why a new dependency is being added. Use the project's existing package manager to install it.

Do not add dependencies that are only needed for experimentation or debugging. Remove them before completing the task.

---

## 8. Running Commands Safely

Before running any command in a project:
- Confirm it is intended for the project's platform.
- Confirm it will not destroy data (e.g., database resets, `DROP TABLE`, destructive migrations).
- Prefer dry-run or preview flags when available.
- Never run destructive operations without explicit authorization.

When in doubt about what a script does, read it first.

---

## 9. Skill Discovery (Claude Code)

This skill is exclusively for Claude Code using the native Agent Skills format.

| Scope | Location |
|---|---|
| **Project-level** | `.claude/skills/SKILL.md` (inside the project) |
| **Global (user-level)** | `~/.claude/skills/SKILL.md` (applies to all projects) |

- `SKILL.md` at the skill root is the entry point Claude Code reads.
- `CLAUDE.md` in a project root is an optional project-level instruction file; never overwrite an existing one without permission.
- Invoke manually with `/intern-skill` or let Claude Code discover it automatically.
