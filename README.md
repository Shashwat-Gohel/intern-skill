# Intern Skill

A standalone, portable **Claude Code Agent Skill** designed to help newcomers entering the software industry—as well as experienced engineers—navigate unfamiliar codebases, debug systematically, make sound architectural decisions, and deliver clean, tested, production-ready code.

**Skill Name:** `intern-skill` · **Version:** `1.1.0` · **Author:** Shashwat Gohel · **License:** [MIT](LICENSE)

> **Distribution Note:** This repository is distributed as a standalone, local Claude Code Agent Skill rather than a published Claude Code plugin. Clone or download the repository and place the `intern-skill/` directory into your project or global skills folder.

---

## 1. Introduction

Stepping into a real-world software engineering role—whether as an intern writing your first production pull request or an experienced developer onboarding onto a new system—rarely comes down to syntax alone. The real challenge is understanding how a codebase fits together, diagnosing issues without guesswork, weighing architectural trade-offs, and meeting the quality bar of a senior engineering review.

**Intern Skill** was built to bridge that gap. It configures Claude Code to operate as a disciplined **Senior Staff Software Engineer** mentor: guiding you through *what* the system is doing, *why* a particular design choice is appropriate, and *how* to verify your work with real evidence.

---

## 2. Purpose & Target Audience

- **Software Engineering Interns:** Build confidence in unfamiliar repositories, learn systematic debugging, and develop habits that hold up in senior-level code reviews.
- **Junior Developers:** Strengthen foundational skills in testing, trade-off analysis, and security-conscious implementation.
- **Experienced Engineers:** Maintain a consistent, evidence-driven workflow when exploring new codebases, planning changes, or reviewing pull requests.
- **Engineering Teams:** Establish shared standards for onboarding, architectural documentation (`DECISIONS.md`, `ARCHITECTURE.md`), and security reviews (`SECURITY_REVIEW.md`).

---

## 3. Core Capabilities

- **Codebase Onboarding:** Traces execution from entry point to output using actual files and symbols, building a clear mental model without modifying code unless requested.
- **Guided Implementation:** Explains the problem, underlying concepts, proposed approach, and trade-offs before making small, focused, verifiable changes.
- **Systematic Debugging:** Reproduces failures, traces execution paths, forms hypotheses, identifies root causes, and validates fixes with real checks.
- **Senior-Level Code Review:** Evaluates diffs and pull requests for bugs, security risks, missing tests, performance concerns, and maintainability issues, prioritized by severity (**Critical**, **High**, **Medium**, **Low**).
- **Architecture & Security Discipline:** Guides structured trade-off analysis and keeps `DECISIONS.md`, `ARCHITECTURE.md`, and `SECURITY_REVIEW.md` accurate when meaningful changes occur.

---

## 4. Reference Documentation

The `intern-skill/` directory includes four focused reference guides that Claude Code loads as needed:

| Reference | Scope |
| :--- | :--- |
| [`workflow-checklist.md`](intern-skill/references/workflow-checklist.md) | Step-by-step engineering workflow, execution standards, and completion checklist. |
| [`compatibility.md`](intern-skill/references/compatibility.md) | Safe practices for working within existing languages, frameworks, dependencies, and environments. |
| [`decision-and-architecture.md`](intern-skill/references/decision-and-architecture.md) | Architecture comprehension, design trade-offs, `DECISIONS.md`, and `ARCHITECTURE.md` standards. |
| [`security-review.md`](intern-skill/references/security-review.md) | Practical security review standards and `SECURITY_REVIEW.md` guidelines. |

---

## 5. Repository Structure

```text
intern-skill/
├── intern-skill/
│   ├── SKILL.md
│   └── references/
│       ├── compatibility.md
│       ├── decision-and-architecture.md
│       ├── security-review.md
│       └── workflow-checklist.md
├── .gitignore
├── LICENSE
└── README.md
```

---

## 6. Installation

Run the following commands from the **root of your project**:

### Windows (PowerShell)

```powershell
git clone https://github.com/Shashwat-Gohel/intern-skill.git

New-Item -ItemType Directory -Force ".claude/skills"

Copy-Item -Recurse `
  ".\intern-skill\intern-skill" `
  ".\.claude\skills\intern-skill"
```

### Linux / macOS

```bash
git clone https://github.com/Shashwat-Gohel/intern-skill.git

mkdir -p .claude/skills

cp -r intern-skill/intern-skill .claude/skills/
```

---

## 7. Global Installation (Optional)

To make the skill available across all of your Claude Code projects, copy the `intern-skill` directory into your user-level Claude Code skills directory:

```text
~/.claude/skills/intern-skill/
```

---

## 8. Usage

Invoke the skill directly in Claude Code:

```text
/intern-skill
```

Claude Code will also discover and activate the skill automatically when your request involves codebase exploration, debugging, implementation, architecture, or code review.

---

## 9. Example Prompts

- *"Help me understand this codebase as if I just joined the team."*
- *"Walk me through how a request travels from the API route to the database."*
- *"Help me debug this failing test systematically without guessing."*
- *"Let's implement this feature step by step and explain the trade-offs."*
- *"Review my changes like a senior engineer reviewing an intern's PR."*
- *"Perform a security review on this authentication flow."*

---

## 10. Updating

To update to the latest version, pull or download the latest changes from GitHub and replace your existing `.claude/skills/intern-skill/` (or `~/.claude/skills/intern-skill/`) directory.

---

## 11. Author & License

- **Author:** Shashwat Gohel
- **GitHub:** [https://github.com/Shashwat-Gohel/intern-skill](https://github.com/Shashwat-Gohel/intern-skill)
- **License:** [MIT](LICENSE)
