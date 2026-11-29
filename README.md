# Shashwat Engineering Skill

A portable, agent-independent engineering standard for AI coding agents.  
**Version:** `1.0.0` · **License:** [MIT](LICENSE) · **Format:** Agent Skills (`SKILL.md`)

`shashwat-engineering-skill` defines a disciplined software engineering workflow—covering planning, implementation, error handling, verification, diff review, and honest reporting—that can be distributed consistently across **OpenAI Codex**, **Claude Code**, and **Google Antigravity** from a single canonical source.

---

## Core Engineering Principles

The skill enforces eight non-negotiable engineering principles:

1. **Think before coding** — Understand the requested outcome and inspect relevant code, docs, and constraints before editing.
2. **Simplicity first** — Choose the smallest maintainable solution that satisfies the requirements without speculative abstractions.
3. **Surgical changes** — Keep diffs focused on the task; never refactor unrelated code or overwrite existing user work.
4. **Goal-driven execution** — Define observable acceptance criteria up front and verify against them.
5. **Codebase first** — Follow existing architecture, conventions, dependencies, and error-handling patterns.
6. **Evidence over claims** — Never report a test, build, command, or behavior as verified unless it was actually checked.
7. **Security by default** — Protect secrets, validate trust boundaries, and avoid unsafe commands or uninspected automation.
8. **Own the result** — Review the final diff, report limitations transparently, and leave the repository in a coherent state.

---

## Workflow Overview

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
| **8. Report honestly** | Summarize what changed, files touched, exact checks run, and any unverified limitations. |

---

## Supported Targets

The PowerShell installer distributes the canonical skill payload (`SKILL.md` and `references/`) and adds idempotent instruction entry points so each agent knows to load it.

| Agent | Global Skill Path | Global Instruction File | Project Skill Path | Project Instruction File |
|---|---|---|---|---|
| **OpenAI Codex** | `%USERPROFILE%\.agents\skills\shashwat-engineering-skill\` | `%USERPROFILE%\.codex\AGENTS.md` | `.agents\skills\shashwat-engineering-skill\` | `AGENTS.md` |
| **Claude Code** | `%USERPROFILE%\.claude\skills\shashwat-engineering-skill\` | `%USERPROFILE%\.claude\CLAUDE.md` | `.claude\skills\shashwat-engineering-skill\` | `CLAUDE.md` |
| **Google Antigravity** | `%USERPROFILE%\.gemini\config\skills\shashwat-engineering-skill\` | `%USERPROFILE%\.gemini\GEMINI.md` | `.agents\skills\shashwat-engineering-skill\` | `GEMINI.md` |

> [!NOTE]
> Edit the source files in this repository and rerun `install.ps1` to distribute updates. Avoid editing installed copies directly, as rerunning the installer overwrites them from this source.

---

## Installation (Windows)

### Prerequisites

- Windows PowerShell 5.1 or PowerShell 7+
- Git (for cloning and pulling updates)
- Standard user permissions (administrator rights are not required)

### 1. Clone the repository

```powershell
git clone https://github.com/Shashwat-Gohel/shashwat-engineering-skill.git
cd shashwat-engineering-skill
```

### 2. Install

Choose the installation scope that fits your workflow:

**Global only** (makes the skill available across all projects for the current user):

```powershell
.\install.ps1 -Scope Global
```

**Project only** (installs into a single repository):

```powershell
.\install.ps1 -Scope Project -ProjectPath "C:\path\to\your\project"
```

**Global and project** (recommended for active repositories):

```powershell
.\install.ps1 -Scope Both -ProjectPath "C:\path\to\your\project"
```

> [!TIP]
> If a destination skill folder already exists without a `SKILL.md` manifest, `install.ps1` stops to prevent accidental data loss. Review the folder and pass `-Force` only if you intend to replace it.

After installation, restart or reload your coding agent so it discovers the updated skill.

### 3. Update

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
├── SKILL.md                        # Canonical engineering standard & workflow
├── README.md                       # Documentation
├── LICENSE                         # MIT license
├── install.ps1                     # Idempotent Windows installer (Global / Project / Both)
├── uninstall.ps1                   # Clean uninstaller for skills and marked blocks
└── references/
    ├── compatibility.md            # Cross-agent compatibility notes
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

## License

Licensed under the MIT License. See [LICENSE](LICENSE) for details.
