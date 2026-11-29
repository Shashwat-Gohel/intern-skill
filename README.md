# Shashwat Engineering Skill

**A reusable software engineering standard for AI coding agents.**

Bring disciplined engineering practices to **OpenAI Codex, Claude Code, and Google Antigravity**.

Think before coding. Plan before implementing. Test before shipping.

[![Version](https://img.shields.io/badge/version-1.1.0-blue.svg)](https://github.com/Shashwat-Gohel/shashwat-engineering-skill/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## Why Shashwat Engineering Skill?

AI coding agents can generate code quickly, but speed alone doesn't guarantee maintainable software.

Shashwat Engineering Skill provides a consistent engineering workflow that guides AI agents to:

- Understand the existing codebase before making changes.
- Plan changes and define acceptance criteria.
- Follow existing architecture and coding conventions.
- Prefer simple, maintainable implementations.
- Handle errors, edge cases, and security risks.
- Write and run appropriate tests.
- Review diffs before completing a task.
- Document important architectural decisions.
- Report exactly what was changed and verified.

It is designed to work across supported AI coding agents without requiring you to maintain separate engineering standards for each one.

## Choose Your Installation Method

There are two primary ways to use this skill.

| Method | Best for |
|---|---|
| Global installation | Developers who want the skill available across multiple projects |
| Project-level installation | Developers who want the skill in one particular project |

---

# 1. Global Installation — Install Once, Use Everywhere

**Recommended if you regularly work on multiple software projects.**

Clone the repository once, install it globally, and use the `intern-skill` command to activate it in any project.

### Prerequisites

- Windows 10/11
- Windows PowerShell 5.1 or PowerShell 7+
- Git
- Standard user permissions (administrator access is not required)

### Step 1: Clone the repository

```powershell
git clone https://github.com/Shashwat-Gohel/shashwat-engineering-skill.git

cd shashwat-engineering-skill
```

### Step 2: Install globally

```powershell
.\install.ps1 -Scope Global
```

To install globally for a specific agent only:

```powershell
.\install.ps1 -Scope Global -Agent Claude
.\install.ps1 -Scope Global -Agent Antigravity
.\install.ps1 -Scope Global -Agent Codex
```

This installs the canonical skill payload in `%USERPROFILE%\.shashwat-skill\payload`, registers the `intern-skill` command on your User `PATH`, and configures only the selected agent(s).

### Step 3: Activate it in any project

Open a terminal inside any existing software project and run:

```powershell
intern-skill
```

Or activate for a specific agent only (default is `All`):

```powershell
intern-skill -Agent Claude
intern-skill -Agent Antigravity
intern-skill -Agent Codex
```

That's it.

The command automatically:

- Detects the Git repository root (or uses the current directory if it cannot find one).
- Installs the skill into `.agents/skills/` and `.claude/skills/`.
- Adds the required instruction entry points to `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md`.
- Preserves existing user instructions.
- Avoids duplicating managed instruction blocks when run repeatedly.

You can also specify a project explicitly:

```powershell
intern-skill -ProjectPath "C:\path\to\your\project"
```

To replace an unrecognized existing skill directory intentionally:

```powershell
intern-skill -Force
```

Only use `-Force` when you understand and intend to replace the existing destination.

### Your workflow from now on

```text
Install globally once
        |
        v
Open any project
        |
        v
Run: intern-skill
        |
        v
Open your AI coding agent
        |
        v
Work using Shashwat Engineering Skill
```

---

# 2. Project-Level Installation — Use It in One Project

**Recommended if you want the skill in a specific repository without installing it globally.**

You can keep a local copy of the skill repository and use its installer to distribute the skill into your target project.

### Step 1: Clone the skill repository

```powershell
git clone https://github.com/Shashwat-Gohel/shashwat-engineering-skill.git

cd shashwat-engineering-skill
```

### Step 2: Install into your project

```powershell
.\install.ps1 -Scope Project -Agent All -ProjectPath "C:\path\to\your\project"
```

Or install for a single agent so your project receives only that agent's files:

```powershell
.\install.ps1 -Scope Project -Agent Claude -ProjectPath "C:\path\to\your\project"
.\install.ps1 -Scope Project -Agent Antigravity -ProjectPath "C:\path\to\your\project"
.\install.ps1 -Scope Project -Agent Codex -ProjectPath "C:\path\to\your\project"
```

Replace the path with your actual project directory.

The installer distributes the canonical `SKILL.md` and `references/` into the selected agent's directory and adds only that agent's supplementary instruction entry point.

---

# 3. Supported AI Coding Agents

| Agent | Skill directory | Instruction entry point |
|---|---|---|
| OpenAI Codex | `.agents/skills/` | `AGENTS.md` |
| Claude Code | `.claude/skills/` | `CLAUDE.md` |
| Google Antigravity | `.agents/skills/` | `GEMINI.md` |

### Compatibility & Discovery Status

| Verification Type | Claude Code | Google Antigravity | OpenAI Codex |
|---|---|---|---|
| **Automated installer & SHA-256 tests** | Verified | Verified | Verified |
| **Documentation-based discovery paths** | Inferred (`references/compatibility.md`) | Verified (`agy-customizations/SKILL.md`) | Inferred (`references/compatibility.md`) |
| **Live agent session testing** | Not tested | Global loading observed; project-level not tested | Not tested |

### How does invocation work?

The skill can be loaded through agent discovery or explicit invocation where supported.

Examples:

- **Codex:** Reference `$shashwat-engineering-skill` where supported, or ask the agent to use the skill by name.
- **Claude Code:** `/shashwat-engineering-skill`
- **Antigravity:** `/shashwat-engineering-skill`, where supported.

Exact invocation and discovery behavior can vary by agent version and configuration.

**Important:** Agent Skills use prompt-level instructions. A skill cannot force every agent to load it for every request. Restart or reload your agent after installation if necessary.

---

# 4. What Does the Skill Actually Enforce?

The skill follows ten core engineering principles.

1. **Think before coding** — Understand the task and inspect relevant code before editing.
2. **Simplicity first** — Prefer the smallest maintainable solution.
3. **Surgical changes** — Avoid unnecessary modifications and unrelated refactoring.
4. **Goal-driven execution** — Define observable acceptance criteria.
5. **Codebase first** — Follow existing project architecture and conventions.
6. **Evidence over claims** — Never claim a test passed unless it was actually executed.
7. **Security by default** — Protect secrets and validate trust boundaries.
8. **Own the result** — Review the final diff and report limitations.
9. **Documentation matters** — Record meaningful engineering decisions.
10. **Understandability** — Write code other developers can maintain.

### The Engineering Workflow

Every substantial engineering task follows eight stages:

| Stage | Activity |
|---|---|
| 1 | Understand the codebase |
| 2 | Plan proportionately |
| 3 | Define acceptance criteria |
| 4 | Implement simply |
| 5 | Handle failures and edge cases |
| 6 | Test and verify |
| 7 | Review the diff |
| 8 | Report honestly |

---

# 5. Reference Modules

The main `SKILL.md` file is supported by five focused engineering references.

| Reference | What it covers |
|---|---|
| `workflow-checklist.md` | Engineering workflow and completion checklist |
| `compatibility.md` | Cross-agent compatibility and instruction precedence |
| `decision-and-architecture.md` | Architecture documentation, decision logs and Mermaid diagrams |
| `security-review.md` | Security engineering standards and threat checks |
| `ci-cd-standards.md` | CI/CD pipelines, GitHub Actions and deployment safety |

When applicable, the skill also guides agents to maintain the following documentation in your project:

- `DECISIONS.md`
- `ARCHITECTURE.md`
- `SECURITY_REVIEW.md`
- `CI_CD.md`

Existing project documentation should be preserved rather than overwritten.

---

# 6. Updating the Skill

To update your globally installed skill:

```powershell
cd path\to\shashwat-engineering-skill

git pull origin main

.\install.ps1 -Scope Global
```

To update a particular project:

```powershell
.\install.ps1 -Scope Project -ProjectPath "C:\path\to\your\project"
```

The installer synchronizes the skill payload from the canonical repository source.

Avoid editing installed copies directly. Make changes in the source repository and reinstall to distribute them.

---

# 7. Uninstallation

You can remove the skill without deleting unrelated project instructions.

### Remove specific or all agents

```powershell
# Remove a single agent from a project (preserves other installed agents)
.\uninstall.ps1 -Scope Project -Agent Claude -ProjectPath "C:\path\to\your\project"

# Remove all agents globally
.\uninstall.ps1 -Scope Global -Agent All

# Remove all agents from a project
.\uninstall.ps1 -Scope Project -Agent All -ProjectPath "C:\path\to\your\project"

# Remove both
.\uninstall.ps1 -Scope Both -Agent All -ProjectPath "C:\path\to\your\project"
```

The uninstaller uses explicit ownership tracking (`.shashwat-skill-owners.json`) so removing one agent never deletes shared directories (such as `.agents/skills/` or global `intern-skill` files) while another agent still depends on them. Unrelated instructions are preserved.

---

# 8. Repository Structure

```text
shashwat-engineering-skill/
│
├── adapters/
│   ├── antigravity/
│   │   └── adapter.json
│   ├── claude/
│   │   └── adapter.json
│   └── codex/
│       └── adapter.json
│
├── references/
│   ├── workflow-checklist.md
│   ├── compatibility.md
│   ├── decision-and-architecture.md
│   ├── security-review.md
│   └── ci-cd-standards.md
│
├── .github/
│   └── workflows/
│       └── validate.yml
│
├── adapter-lib.ps1
├── install.ps1
├── uninstall.ps1
├── intern-skill.ps1
├── SKILL.md
├── README.md
├── LICENSE
└── .gitignore
```

The root `SKILL.md` and `references/` directory are the **single canonical source of truth**. Lightweight JSON adapters in `adapters/` define only agent-specific discovery paths and metadata, making it straightforward to add new agents without duplicating engineering rules.

---

# 9. Security and Limitations

- Review the PowerShell scripts before executing them.
- The installer operates on local files and directories; it does not execute target project code or install external packages.
- Existing project instructions are preserved through managed markers.
- Agent behavior depends on the installed agent's supported discovery conventions.
- This skill provides engineering guidance, not a hard security enforcement boundary.

For deterministic quality controls, combine it with tests, linters, CI checks, branch protection, and human code review.

---

# 10. Contributing

Contributions are welcome! Keep all engineering workflows in root `SKILL.md` and `references/`, keep `adapters/` limited to agent metadata, and run isolated install/uninstall checks before opening a pull request.

---

# License

Released under the [MIT License](LICENSE).

---

**Built to make AI-assisted software engineering more disciplined, predictable, and maintainable.**

**Repository:** https://github.com/Shashwat-Gohel/shashwat-engineering-skill
