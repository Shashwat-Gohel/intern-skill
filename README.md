# Shashwat Engineering Skill

A portable, agent-independent engineering standard for AI coding agents.  
**Version:** `1.1.0` · **License:** [MIT](LICENSE) · **Format:** Agent Skills (`SKILL.md`)

`shashwat-engineering-skill` defines a disciplined software engineering workflow—covering planning, implementation, architecture & decision logging, security review, CI/CD standards, verification, diff review, and honest reporting—distributed consistently across **OpenAI Codex**, **Claude Code**, and **Google Antigravity** from a single canonical source.

---

## Core Engineering Principles

The skill enforces ten non-negotiable engineering principles:

1. **Think before coding** — Understand the requested outcome and inspect relevant code, docs, and constraints before editing.
2. **Simplicity first** — Choose the smallest maintainable solution that satisfies the requirements without speculative abstractions.
3. **Surgical changes** — Keep diffs focused on the task; never refactor unrelated code or overwrite existing user work.
4. **Goal-driven execution** — Define observable acceptance criteria up front and verify against them.
5. **Codebase first** — Follow existing architecture, conventions, dependencies, and error-handling patterns.
6. **Evidence over claims** — Never report a test, build, command, or behavior as verified unless it was actually checked.
7. **Security by default** — Protect secrets, validate trust boundaries, and avoid unsafe commands or uninspected automation.
8. **Own the result** — Review the final diff, report limitations transparently, and leave the repository in a coherent state.
9. **Documentation matters** — Record meaningful engineering decisions and keep architecture documentation accurate.
10. **Understandability** — Implement solutions that another developer can understand, maintain, and extend.

---

## Workflow & Reference Standards

The canonical [SKILL.md](SKILL.md) structures every engineering task into eight stages:

| Stage | Purpose |
|---|---|
| **1. Understand** | Inspect repo rules (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`), source files, tests, and call sites before acting. |
| **2. Plan proportionately** | Use an internal plan for trivial changes; present a concise plan for multi-file, risky, or ambiguous work. |
| **3. Define acceptance criteria** | Establish observable pass/fail conditions before implementation. |
| **4. Implement simply** | Make the smallest coherent change using existing utilities and conventions. |
| **5. Handle failures & edge cases** | Validate untrusted input at boundaries, avoid swallowed exceptions, and handle failure modes cleanly. |
| **6. Test & verify** | Run the narrowest useful checks first (unit, integration, typecheck, lint, build); never skip or weaken tests. |
| **7. Review the diff** | Inspect `git status` and `git diff` for unintended edits, debug artifacts, or secret exposure. |
| **8. Report honestly** | Summarize what changed, files touched, engineering decisions, exact checks run, security status, and unverified limitations. |

### Reference Modules

`SKILL.md` is supported by five focused reference files in `references/`:

- [references/workflow-checklist.md](references/workflow-checklist.md) — Step-by-step engineering workflow, dependency rules, and completion checklist.
- [references/compatibility.md](references/compatibility.md) — Cross-agent discovery conventions, target paths, and instruction precedence.
- [references/decision-and-architecture.md](references/decision-and-architecture.md) — Templates and rules for `DECISIONS.md` and `ARCHITECTURE.md` (with Mermaid diagrams).
- [references/security-review.md](references/security-review.md) — Practical security engineering standards, threat checks, severity levels, and `SECURITY_REVIEW.md` template.
- [references/ci-cd-standards.md](references/ci-cd-standards.md) — CI/CD pipeline design, GitHub Actions security, deployment safety, and verification levels.

When working in a software project, the skill directs agents to maintain `DECISIONS.md`, `ARCHITECTURE.md`, `SECURITY_REVIEW.md`, and `CI_CD.md` (when CI/CD applies) at the target project's root without overwriting existing history.

---

## Supported Targets

The PowerShell installer distributes the canonical skill payload (`SKILL.md` and `references/`) and adds idempotent instruction entry points so each agent knows to load it.

| Agent | Global Skill Path | Global Instruction File | Project Skill Path | Project Instruction File |
|---|---|---|---|---|
| **OpenAI Codex** | `%USERPROFILE%\.agents\skills\shashwat-engineering-skill\` | `%USERPROFILE%\.codex\AGENTS.md` | `.agents\skills\shashwat-engineering-skill\` | `AGENTS.md` |
| **Claude Code** | `%USERPROFILE%\.claude\skills\shashwat-engineering-skill\` | `%USERPROFILE%\.claude\CLAUDE.md` | `.claude\skills\shashwat-engineering-skill\` | `CLAUDE.md` |
| **Google Antigravity** | `%USERPROFILE%\.gemini\config\skills\shashwat-engineering-skill\` | `%USERPROFILE%\.gemini\GEMINI.md` | `.agents\skills\shashwat-engineering-skill\` | `GEMINI.md` |

> [!NOTE]
> Edit the source files in this repository and rerun `install.ps1` to distribute updates. Avoid editing installed copies directly, as rerunning the installer replaces them from this source.

---

## Quick Start: Two Ways to Use This Skill

### Workflow 1: Clone and Use Immediately (No Installer Required)

This repository includes pre-synced project-level skill directories (`.agents/skills/` and `.claude/skills/`) and root entry points (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`).

1. Clone the repository:

```powershell
git clone https://github.com/Shashwat-Gohel/shashwat-engineering-skill.git
cd shashwat-engineering-skill
```

2. Open the cloned folder directly in **OpenAI Codex**, **Claude Code**, or **Google Antigravity**—no global installation or `install.ps1` run is required.

---

### Workflow 2: Install Globally and Activate in Other Projects (Windows)

#### Prerequisites

- Windows PowerShell 5.1 or PowerShell 7+
- Git (for cloning and pulling updates)
- Standard user permissions (administrator rights are not required)

#### 1. Clone the repository

```powershell
git clone https://github.com/Shashwat-Gohel/shashwat-engineering-skill.git
cd shashwat-engineering-skill
```

#### 2. Install globally

Makes the skill available across all projects and registers the global `intern-skill` command on your User `PATH`:

```powershell
.\install.ps1 -Scope Global
```

#### 3. Activate in any other project with `intern-skill`

Open a new terminal in **any** software project and run:

```powershell
intern-skill
```

`intern-skill` automatically detects your Git repository root (or uses the current directory if not in a Git repo), copies `SKILL.md` and all `references/*.md` files into `.agents/skills/` and `.claude/skills/`, and idempotently adds the marked instruction blocks to `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md` without overwriting existing content.

To target a specific path or replace an unrecognized folder, pass `-ProjectPath` or `-Force`:

```powershell
intern-skill -ProjectPath "C:\path\to\your\project"
```

#### Alternative: Project-only or combined installation without `intern-skill`

**Project only** (installs into a single repository):

```powershell
.\install.ps1 -Scope Project -ProjectPath "C:\path\to\your\project"
```

**Global and project** (recommended for active repositories):

```powershell
.\install.ps1 -Scope Both -ProjectPath "C:\path\to\your\project"
```

> [!TIP]
> `install.ps1` stages files before replacing an existing skill directory and rolls back on failure. If a destination skill folder already exists without a `SKILL.md` manifest, it stops to prevent accidental data loss—review the folder and pass `-Force` only if you intend to replace it.

After installation, restart or reload your coding agent so it discovers the updated skill.

#### 4. Update

Pull the latest changes in this repository and rerun the same install command:

```powershell
git pull
.\install.ps1 -Scope Both -ProjectPath "C:\path\to\your\project"
```

`install.ps1` updates instruction files (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`) idempotently using `<!-- BEGIN SHASHWAT-ENGINEERING-SKILL -->` and `<!-- END SHASHWAT-ENGINEERING-SKILL -->` markers, preserving any existing rules you already have in those files.

---

## Invocation

- **Automatic discovery:** Guided by the `SKILL.md` metadata description and the installed instruction entry points.
- **Manual invocation:**
  - **OpenAI Codex:** `$shashwat-engineering-skill` (where supported) or reference `shashwat-engineering-skill` by name.
  - **Claude Code:** `/shashwat-engineering-skill`
  - **Google Antigravity:** `/shashwat-engineering-skill`

---

## Always-On Behavior & Limitations

Agent Skills are discovered via metadata and loaded when an agent determines a task matches or when explicitly invoked. A `SKILL.md` file alone cannot force every model or third-party agent to load it on every turn.

To maximize consistency without duplicating rules, this repository uses two layers:

1. **Canonical Skill (`SKILL.md` + `references/`)** for native Agent Skills discovery and explicit invocation.
2. **Lightweight Instruction Entry Points** installed by `install.ps1` that direct each agent to read and follow the canonical `SKILL.md` before making code changes.

This provides a strong, portable default, but it remains a **prompt-level control** rather than a hard enforcement boundary. For deterministic enforcement, pair it with CI checks, automated test suites, linters, branch protection, and human code review.

---

## Repository Structure

```text
shashwat-engineering-skill/
├── .agents/
│   └── skills/
│       └── shashwat-engineering-skill/  # Direct-clone copy for Codex & Antigravity
├── .claude/
│   └── skills/
│       └── shashwat-engineering-skill/  # Direct-clone copy for Claude Code
├── .github/
│   └── workflows/
│       └── validate.yml            # CI validation for structure, SHA-256 sync, links, PowerShell, and installer
├── .gitignore                      # Ignores OS/editor metadata and temporary test artifacts
├── AGENTS.md                       # Direct-clone entry point for Codex & Antigravity
├── CLAUDE.md                       # Direct-clone entry point for Claude Code
├── GEMINI.md                       # Direct-clone entry point for Antigravity
├── SKILL.md                        # Canonical engineering standard & workflow (v1.1.0)
├── README.md                       # Documentation
├── LICENSE                         # MIT license
├── install.ps1                     # Idempotent Windows installer (Global / Project / Both)
├── intern-skill.ps1                # Global CLI command to activate the skill in any project
├── uninstall.ps1                   # Clean uninstaller for skills, CLI command, and marked blocks
└── references/
    ├── ci-cd-standards.md          # CI/CD pipeline and GitHub Actions standards
    ├── compatibility.md            # Cross-agent compatibility notes
    ├── decision-and-architecture.md# Engineering decision log & architecture doc standards
    ├── security-review.md          # Security review workflow & severity standards
    └── workflow-checklist.md       # Quick-reference engineering checklist
```

---

## Uninstallation

Remove the installed skill copies and only the marked instruction blocks added by this installer:

```powershell
# Remove global installation
.\uninstall.ps1 -Scope Global

# Remove project installation
.\uninstall.ps1 -Scope Project -ProjectPath "C:\path\to\your\project"

# Remove both
.\uninstall.ps1 -Scope Both -ProjectPath "C:\path\to\your\project"
```

If an instruction file (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`) becomes empty after removing the marked block, `uninstall.ps1` deletes the file; otherwise, your other instructions remain intact.

---

## Security

Review [install.ps1](install.ps1) and [uninstall.ps1](uninstall.ps1) before running them. Both scripts operate strictly on local files and directories—they do not execute target project code, install external packages, modify Git configuration, or make network requests.

---

## Contributing

Contributions that improve clarity, cross-agent compatibility, or installer reliability are welcome:

1. Keep root `SKILL.md` and `references/` as the canonical source; keep core rules agent-independent.
2. After editing `SKILL.md` or `references/`, run `.\install.ps1 -Scope Project -ProjectPath .` to sync `.agents/skills/` and `.claude/skills/`.
3. Update `README.md` if you add reference files, change installer behavior, or bump `metadata.version` in `SKILL.md`.
4. Validate PowerShell syntax, SHA-256 sync, and run a `-Scope Project` install/uninstall smoke test against a temporary directory before opening a pull request.

---

## License

Licensed under the MIT License. See [LICENSE](LICENSE) for details.
