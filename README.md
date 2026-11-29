# Intern Skill

A **Claude Code plugin** containing the **Intern Engineering Skill** (`intern-skill`), a structured software engineering assistant that teaches developers to think, debug, design, review, and implement software like a Senior Staff Software Engineer.

**Plugin Name:** Intern Skill · **Developer:** Shashwat Gohel · **Category:** Engineering / Developer Tools · **Version:** `1.0.0` · **License:** [MIT](LICENSE)

---

## 1. Introduction

**Intern Skill** is a Claude Code plugin bundling an Agent Skill designed to turn Claude Code into a disciplined **Senior Staff Software Engineer** mentor. Its key differentiator is **evidence-driven engineering rather than blindly generating code**—helping developers understand unfamiliar codebases, make sound architectural decisions, evaluate compatibility, perform security reviews, and ship clean, tested, maintainable software.

---

## 2. Purpose & Target Audience

- **Software Engineering Interns:** Learn how production codebases are structured, how to debug systematically without guessing, and how to write code that passes senior-level code review.
- **Junior Developers:** Build strong engineering habits around testing, trade-off analysis, and security awareness.
- **Individual Contributors:** Enforce a repeatable, evidence-driven engineering workflow in Claude Code.
- **Engineering Teams:** Provide consistent onboarding, architectural documentation (`DECISIONS.md`, `ARCHITECTURE.md`), and security review (`SECURITY_REVIEW.md`) standards across projects.

---

## 3. Main Capabilities

- **Codebase Onboarding (Learning Mode):** Traces execution flows from entry point to output using actual files and symbols without modifying code unless asked.
- **Guided Implementation (Implementation Mode):** Explains the problem, underlying concepts, proposed approach, and trade-offs before making small, focused, verifiable changes.
- **Senior-Level Code Review (Review Mode):** Evaluates diffs and pull requests for bugs, security issues, missing tests, performance concerns, and maintainability problems prioritized by severity (**Critical**, **High**, **Medium**, **Low**).
- **Systematic Debugging:** Reproduces issues, traces execution, forms hypotheses, identifies root causes, and verifies fixes with real checks.
- **Architectural & Security Discipline:** Guides updates to `DECISIONS.md`, `ARCHITECTURE.md`, and `SECURITY_REVIEW.md` when meaningful changes occur.

---

## 4. Detailed Features

The bundled `intern-skill` Agent Skill includes four focused reference guides loaded as needed:

| Reference | Purpose |
| :--- | :--- |
| [`workflow-checklist.md`](skills/intern-skill/references/workflow-checklist.md) | Step-by-step engineering workflow, task execution, and completion checklist. |
| [`compatibility.md`](skills/intern-skill/references/compatibility.md) | Safe practices for working with existing languages, frameworks, dependencies, and environments. |
| [`decision-and-architecture.md`](skills/intern-skill/references/decision-and-architecture.md) | Architecture comprehension, design trade-offs, `DECISIONS.md`, and `ARCHITECTURE.md` standards. |
| [`security-review.md`](skills/intern-skill/references/security-review.md) | Practical security review standards and `SECURITY_REVIEW.md` guidelines. |

---

## 5. Plugin Folder Structure

```text
intern-skill/
├── .claude-plugin/
│   └── plugin.json
├── skills/
│   └── intern-skill/
│       ├── SKILL.md
│       └── references/
│           ├── compatibility.md
│           ├── decision-and-architecture.md
│           ├── security-review.md
│           └── workflow-checklist.md
├── .gitignore
├── LICENSE
└── README.md
```

---

## 6. Installation

This plugin is hosted publicly on GitHub and is intended for submission to **Anthropic's official Claude Plugin Directory**.

- **After publication:** Users will be able to discover and install **Intern Skill** directly through the official Claude Plugin Directory.
- **Local testing before publication:** Clone this repository and load it locally using Claude Code's supported plugin development or local installation workflow (such as `claude --plugin-dir`).

---

## 7. How to Invoke the Skill

Once the plugin is installed or loaded in Claude Code, invoke the namespaced skill directly:

```text
/intern-skill:intern-skill
```

Claude Code also discovers the skill automatically when you ask engineering, debugging, architecture, or code review questions.

---

## 8. Example Use Cases

- *"Help me understand this codebase as if I just joined the team."*
- *"Walk me through how a request travels from the API route to the database."*
- *"Help me debug this failing test systematically without guessing."*
- *"Let's implement this feature step by step and explain the trade-offs."*
- *"Review my changes like a senior engineer reviewing an intern's PR."*
- *"Perform a security review on this authentication flow."*

---

## 9. Updating Instructions

Published plugin updates will follow the distribution and versioning process supported by Claude Code.

---

## 10. Author

**Shashwat Gohel**  
GitHub: [https://github.com/Shashwat-Gohel/intern-skill](https://github.com/Shashwat-Gohel/intern-skill)

---

## 11. License

This project is licensed under the **MIT License**. See [LICENSE](LICENSE) for details.
