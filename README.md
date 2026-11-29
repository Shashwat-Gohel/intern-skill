# Intern Skill

A self-contained, portable **Claude Code** engineering mentor skill for software engineering interns.

**Version:** `1.1.0` · **License:** [MIT](LICENSE) · **Agent:** Claude Code

---

## 1. What the Skill Does

When you start a software engineering internship, the hardest part isn't writing syntax—it's understanding an unfamiliar codebase, debugging without guessing, writing clean tests, and shipping code a senior engineer would approve.

**Intern Skill** turns Claude Code into a disciplined senior engineering mentor that teaches you *what* is happening, *why* an approach is chosen, and *how* to verify your work.

---

## 2. Key Capabilities

- **Codebase Onboarding:** Inspects project structure, languages, frameworks, dependencies, entry points, and traces request flows.
- **Teaching While Implementing:** Explains the problem, underlying concepts, trade-offs, and verification steps for every meaningful change.
- **Systematic Debugging:** Reproduces issues, traces execution, forms hypotheses, and fixes root causes instead of guessing.
- **Senior-Level Code Review:** Reviews diffs for bugs, security issues, missing tests, and maintainability problems prioritized by severity.
- **Documentation & Security Discipline:** Guides updates to `DECISIONS.md`, `ARCHITECTURE.md`, and `SECURITY_REVIEW.md` when appropriate.

---

## 3. Repository Structure

```text
intern-skill/                  (repository root)
├── intern-skill/              <-- Copy ONLY this folder into your project
│   ├── SKILL.md
│   └── references/
│       ├── compatibility.md
│       ├── decision-and-architecture.md
│       ├── security-review.md
│       └── workflow-checklist.md
├── README.md
├── LICENSE
└── .gitignore
```

> **Note:** You only need the `intern-skill/` folder—not the entire repository.

---

## 4. Installation Instructions

### Project-Level Installation (Recommended)

1. Clone this repository:

```bash
git clone https://github.com/Shashwat-Gohel/intern-skill.git
```

2. Copy the `intern-skill/` folder into your project's `.claude/skills/` directory so it sits at:

```text
YOUR_PROJECT/
└── .claude/
    └── skills/
        └── intern-skill/
            ├── SKILL.md
            └── references/
                ├── compatibility.md
                ├── decision-and-architecture.md
                ├── security-review.md
                └── workflow-checklist.md
```

### Global Installation (All Projects)

Copy the `intern-skill/` folder into your user-level Claude Code skills directory:

- **Windows:** `%USERPROFILE%\.claude\skills\intern-skill\`
- **macOS / Linux:** `~/.claude/skills/intern-skill/`

---

## 5. How to Use in Claude Code

Restart or reload Claude Code after placing the `intern-skill/` folder, then invoke it with:

```text
/intern-skill
```

Claude Code will also discover and load the skill automatically when you ask engineering questions.

### Example Prompts
- *"Help me understand this codebase as if I just joined the team."*
- *"Walk me through how a request travels from the frontend to the database."*
- *"Help me debug this issue without immediately changing the code."*
- *"Let's implement this feature step by step."*
- *"Review my implementation like a senior engineer reviewing an intern's PR."*

---

## 6. Download Directly from GitHub

1. Click **Code → Download ZIP** on GitHub.
2. Extract the archive.
3. Copy only the `intern-skill/` folder into `YOUR_PROJECT/.claude/skills/intern-skill/`.

---

## 7. Updating the Skill

1. Pull the latest changes in your cloned copy of the repository:

```bash
git pull origin main
```

2. Replace `YOUR_PROJECT/.claude/skills/intern-skill/` (or `~/.claude/skills/intern-skill/`) with the updated `intern-skill/` folder.

---

## License

Released under the [MIT License](LICENSE).
