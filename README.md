# Intern Skill

A **Claude Code** engineering mentor skill for software engineering interns.

**Version:** `1.1.0` · **License:** [MIT](LICENSE) · **Agent:** Claude Code only

---

## What Is This?

When you start a software engineering internship, the hardest part isn't writing syntax—it's understanding an unfamiliar codebase, debugging without guessing, writing clean tests, and shipping code a senior engineer would approve.

**Intern Skill** turns Claude Code into a disciplined senior engineering mentor that helps you:

- Understand unfamiliar repositories, architecture, and request flows.
- Learn engineering concepts and trade-offs while implementing features.
- Debug systematically from root cause instead of randomly editing files.
- Review your own code like a senior engineer before opening a pull request.
- Verify everything with real tests, linters, and `git diff` checks.

---

## Installation (Claude Code)

No installer scripts or setup steps are required. Clone this repository directly into Claude Code's skills directory.

### Option 1: Project-Level Installation (Recommended)

Clone directly into your project's `.claude/skills/intern-skill` folder:

```powershell
cd C:\Path\To\MyProject
git clone https://github.com/Shashwat-Gohel/intern-skill.git .claude/skills/intern-skill
```

The skill is immediately discoverable by Claude Code. No additional setup required.

### Option 2: Download ZIP Manually

1. Download the repository ZIP from GitHub.
2. Extract it so the files sit at:

```text
MyProject/
└── .claude/
    └── skills/
        └── intern-skill/
            ├── SKILL.md
            ├── compatibility.md
            ├── decision-and-architecture.md
            ├── security-review.md
            └── workflow-checklist.md
```

### Option 3: Global Installation (All Projects)

Clone into your user-level Claude Code skills directory:

```powershell
# Windows
git clone https://github.com/Shashwat-Gohel/intern-skill.git "$env:USERPROFILE\.claude\skills\intern-skill"

# macOS / Linux
git clone https://github.com/Shashwat-Gohel/intern-skill.git ~/.claude/skills/intern-skill
```

---

## How to Invoke

Restart or reload Claude Code after placing the folder, then invoke the skill with:

```text
/intern-skill
```

Claude Code can also discover and load it automatically when you ask engineering questions.

---

## Example Prompts for Interns

- *"Help me understand this codebase as if I just joined the engineering team."*
- *"Explain the architecture of this project."*
- *"Walk me through how a request travels from the frontend to the database."*
- *"Explain this function line by line."*
- *"Help me debug this issue without immediately changing the code."*
- *"Let's implement this feature step by step."*
- *"Review my implementation like a senior engineer reviewing an intern's PR."*
- *"Explain the engineering concepts behind this implementation."*

---

## Updating

Pull the latest changes inside the skill directory:

```powershell
cd .claude/skills/intern-skill
git pull origin main
```

(Or inside `~/.claude/skills/intern-skill` for global installations.)

---

## License

Released under the [MIT License](LICENSE).
