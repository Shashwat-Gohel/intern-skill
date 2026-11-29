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

It works across supported AI coding agents without requiring separate engineering standards for each one.

## Supported AI Coding Agents

| Agent | Project skill directory | Supplementary instruction file |
|---|---|---|
| OpenAI Codex | `.agents/skills/` | `AGENTS.md` |
| Claude Code | `.claude/skills/` | `CLAUDE.md` |
| Google Antigravity | `.agents/skills/` | `GEMINI.md` |

The installer generates the appropriate agent-specific structure. The repository itself maintains only one canonical engineering skill.

---

# Getting Started

There are two ways to install the skill:

| Method | Best for |
|---|---|
| Global installation | Developers who want the skill available across multiple projects |
| Project-level installation | Developers who want the skill in one particular project |

## 1. Global Installation — Install Once, Use Everywhere

**Recommended for developers who regularly work on multiple projects.**

Clone the repository once, install the skill globally, and use `intern-skill` to activate it in individual projects.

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

Install for all supported agents:

```powershell
.\install.ps1 -Scope Global -Agent All
```

Or install for a specific agent:

```powershell
.\install.ps1 -Scope Global -Agent Claude

.\install.ps1 -Scope Global -Agent Antigravity

.\install.ps1 -Scope Global -Agent Codex
```

The installer:

- Stores the canonical skill payload under `%USERPROFILE%\.shashwat-skill\payload\`.
- Configures only the selected agent or agents.
- Registers the `intern-skill` command on your User PATH.
- Preserves existing user instructions and unrelated files.

### Step 3: Activate the skill in a project

Open a terminal inside an existing software project and run:

```powershell
intern-skill
```

By default, this activates the skill for all supported agents.

To activate it for a specific agent:

```powershell
intern-skill -Agent Claude

intern-skill -Agent Antigravity

intern-skill -Agent Codex
```

The command automatically:

- Detects the Git repository root, or uses the current directory if one cannot be found.
- Locates the globally installed canonical skill.
- Installs the skill into the selected agent's native discovery directory.
- Adds the selected agent's supplementary instruction entry point where configured.
- Preserves existing user instructions.
- Avoids duplicating managed instruction blocks when run repeatedly.

You can also specify a project explicitly:

```powershell
intern-skill -ProjectPath "C:\path\to\your\project"
```

To intentionally replace an unrecognized existing skill directory:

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

## 2. Project-Level Installation — Use It in One Project

**Recommended when you want the skill in a particular repository without installing it globally.**

### Step 1: Clone the skill repository

```powershell
git clone https://github.com/Shashwat-Gohel/shashwat-engineering-skill.git

cd shashwat-engineering-skill
```

### Step 2: Install into your project

Install for all agents:

```powershell
.\install.ps1 -Scope Project -Agent All -ProjectPath "C:\path\to\your\project"
```

Or install for an individual agent:

```powershell
.\install.ps1 -Scope Project -Agent Claude -ProjectPath "C:\path\to\your\project"

.\install.ps1 -Scope Project -Agent Antigravity -ProjectPath "C:\path\to\your\project"

.\install.ps1 -Scope Project -Agent Codex -ProjectPath "C:\path\to\your\project"
```

Replace the path with your actual project directory.

The installer distributes the canonical `SKILL.md` and `references/` into the selected agent's skill directory and generates only the required supplementary instruction entry point.

---

# 3. How to Use the Skill

Once installed, open your project in your preferred AI coding agent.

You can ask the agent to use Shashwat Engineering Skill explicitly when working on engineering tasks.

### Example prompts

**Starting a new project**

```text
Use Shashwat Engineering Skill to help me architect
a scalable backend application.
Inspect the requirements and propose a maintainable architecture
before implementing anything.
```

**Reviewing an existing codebase**

```text
Use Shashwat Engineering Skill to review this codebase.

Identify:
- Architectural problems
- Security vulnerabilities
- Code quality issues
- Performance bottlenecks
- Missing tests

Prioritize findings by severity.
```

**Building a feature**

```text
Follow Shashwat Engineering Skill while implementing
authentication using Node.js, Express and PostgreSQL.

Inspect the existing codebase first, define acceptance criteria,
implement the feature, and run appropriate tests.
```

**Code review**

```text
Review my changes using Shashwat Engineering Skill.

Check correctness, maintainability, security, edge cases,
and test coverage.

Do not modify files unless I ask you to.
```

**Debugging**

```text
Use Shashwat Engineering Skill to investigate this bug.

Find the root cause before proposing a fix.
Avoid unnecessary refactoring and verify the solution with tests.
```

### How invocation works

The skill can be loaded through the agent's native discovery mechanism or explicit invocation where supported.

Examples:

- **Claude Code:** `/shashwat-engineering-skill`
- **Codex:** Reference `$shashwat-engineering-skill` where supported, or ask the agent to use the skill by name.
- **Antigravity:** `/shashwat-engineering-skill`, where supported.

Exact invocation and discovery behavior can vary by agent version and configuration.

**Important:** Agent Skills provide prompt-level instructions, not an enforcement boundary. A skill cannot guarantee that every agent loads it for every request. Restart or reload your agent after installation if necessary.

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

If you cloned the canonical repository and want to update your global installation:

```powershell
cd path\to\shashwat-engineering-skill

git pull origin main

.\install.ps1 -Scope Global -Agent All
```

To update a particular agent, specify its name:

```powershell
.\install.ps1 -Scope Global -Agent Claude
```

To update a particular project:

```powershell
.\install.ps1 -Scope Project -Agent All -ProjectPath "C:\path\to\your\project"
```

The installer synchronizes the skill payload from the canonical repository source.

Avoid editing installed copies directly. Make changes in the source repository and reinstall to distribute them.

---

# 7. Uninstallation

You can remove the skill without deleting unrelated project instructions.

### Remove a specific agent from a project

```powershell
.\uninstall.ps1 -Scope Project -Agent Claude -ProjectPath "C:\path\to\your\project"
```

### Remove all agents globally

```powershell
.\uninstall.ps1 -Scope Global -Agent All
```

### Remove all agents from a project

```powershell
.\uninstall.ps1 -Scope Project -Agent All -ProjectPath "C:\path\to\your\project"
```

### Remove both global and project installations

```powershell
.\uninstall.ps1 -Scope Both -Agent All -ProjectPath "C:\path\to\your\project"
```

The uninstaller uses explicit ownership tracking (`.shashwat-skill-owners.json`) so removing one agent does not delete shared directories or global CLI files while another installed agent still depends on them.

Unrelated user instructions and files are preserved.

---

# 8. Universal Architecture

Shashwat Engineering Skill uses a single canonical source with lightweight agent-specific adapters.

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

### How the universal architecture works

- **One canonical `SKILL.md`:** All engineering knowledge lives in one place.
- **One `references/` directory:** Supporting engineering standards are shared across agents.
- **Lightweight JSON adapters:** Define agent-specific discovery paths and installation metadata.
- **One universal installer:** Generates the appropriate agent-specific installation.
- **Shared installation logic:** Avoids duplicating agent-specific implementation across scripts.

Adding support for another AI coding agent should require a new adapter and any necessary compatibility updates, rather than rewriting the engineering instructions.

The repository does not maintain pre-generated copies of the skill for individual agents.

---

# 9. Compatibility, Security and Limitations

### Compatibility status

Installation validation and actual agent discovery are different things. The following table distinguishes them.

| Verification type | Claude Code | Google Antigravity | OpenAI Codex |
|---|---|---|---|
| Automated installer and SHA-256 tests | Verified | Verified | Verified |
| Documentation-based discovery paths | Inferred | Verified | Inferred |
| Live agent session testing | Not tested | Global loading observed; project-level not tested | Not tested |

Discovery behavior should be verified against the installed agent version and its official documentation.

### Security considerations

- Review the PowerShell scripts before executing them.
- The installer operates on local files and directories; it does not execute target project code or install external packages.
- Existing project instructions are preserved through managed markers.
- Agent behavior depends on the installed agent's supported discovery conventions.
- This skill provides engineering guidance, not a hard security enforcement boundary.

For deterministic quality controls, combine it with tests, linters, CI checks, branch protection, and human code review.

---

# 10. Contributing

Contributions are welcome!

When contributing:

1. Keep engineering workflows in the root `SKILL.md` and `references/`.
2. Keep `adapters/` limited to agent-specific metadata.
3. Avoid duplicating engineering instructions.
4. Preserve compatibility with existing supported agents.
5. Run isolated installation and uninstallation checks.
6. Validate changes before opening a pull request.

---

# License

Released under the [MIT License](LICENSE).

---

**Built to make AI-assisted software engineering more disciplined, predictable, and maintainable.**

**Repository:** https://github.com/Shashwat-Gohel/shashwat-engineering-skill