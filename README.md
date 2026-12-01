# intern-skill

**An open source Agent Skill that makes Claude Code act like a senior engineer mentoring you, not a code generator.**

![version](https://img.shields.io/badge/version-1.1.0-blue) ![license](https://img.shields.io/badge/license-MIT-green)

AI makes it easy to ship code you don't understand. `intern-skill` makes Claude explain the codebase, the approach, and the trade-offs first, so you can defend every change when your team lead asks "why did you do it this way?"

Built by a final-year CS student who wanted a mentor while starting an internship, and open to contributions from people who've been there.

> **Demo:** _Add a screenshot or short GIF of the skill running here._

## Modes

| Mode | What it does |
|------|--------------|
| **Learning** | Walks you through an unfamiliar codebase using real files and execution flows, without modifying anything. |
| **Implementation** | Explains the problem, approach, and trade-offs, then makes small, focused changes and verifies them with real tests or linters. |
| **Review** | Reviews your diff for bugs, security risks, missing tests, and maintainability, ranked by severity (Critical, High, Medium, Low). |

It also does systematic debugging: reproduce the failure, form a hypothesis, find the root cause, verify the fix. No random trial-and-error edits.

## Who it's for

- **Interns and new grads:** build confidence in unfamiliar repositories and develop habits that hold up in code review.
- **Junior developers:** strengthen testing, trade-off analysis, and security-conscious implementation.
- **Experienced engineers:** keep an evidence-driven workflow when onboarding or reviewing.
- **Teams:** share standards for onboarding and for `ARCHITECTURE.md`, `DECISIONS.md`, and `SECURITY_REVIEW.md`.

## Reference guides

Claude loads these from `intern-skill/references/` as needed:

| Guide | Scope |
|-------|-------|
| `workflow-checklist.md` | Understand before coding, plan, make surgical edits, verify with real tests. |
| `compatibility.md` | Detect your actual stack and lockfiles; avoid competing tools and breaking changes. |
| `decision-and-architecture.md` | Architecture comprehension, trade-offs, `ARCHITECTURE.md` (with Mermaid diagrams), `DECISIONS.md`. |
| `security-review.md` | Auth, access control, input validation, and `SECURITY_REVIEW.md` guidelines. |

## Installation

Run from the root of your project. The skill is a single folder with no dependencies.

**Linux / macOS**

```bash
git clone https://github.com/Shashwat-Gohel/intern-skill.git
mkdir -p .claude/skills
cp -r intern-skill/intern-skill .claude/skills/
rm -rf intern-skill
```

**Windows (PowerShell)**

```powershell
git clone https://github.com/Shashwat-Gohel/intern-skill.git
New-Item -ItemType Directory -Force ".claude/skills"
Copy-Item -Recurse ".\intern-skill\intern-skill" ".\.claude\skills\intern-skill"
Remove-Item -Recurse -Force ".\intern-skill"
```

**Global install (optional):** copy the inner `intern-skill/` folder to `~/.claude/skills/intern-skill/` to use it in every project.

## Usage

Run it directly:

```
/intern-skill
```

Claude Code also activates it automatically when your request involves codebase exploration, debugging, implementation, architecture, or code review.

### Example prompts

- "Help me understand this codebase as if I just joined the team."
- "Walk me through how a request travels from the API route to the database."
- "Help me debug this failing test systematically without guessing."
- "Let's implement this feature step by step and explain the trade-offs."
- "Review my changes like a senior engineer reviewing an intern's PR."
- "Perform a security review on this authentication flow."

## Updating

Pull the latest changes and replace your existing `.claude/skills/intern-skill/` (or `~/.claude/skills/intern-skill/`) folder:

```bash
git clone https://github.com/Shashwat-Gohel/intern-skill.git /tmp/intern-skill-latest
rm -rf .claude/skills/intern-skill
cp -r /tmp/intern-skill-latest/intern-skill .claude/skills/
```

## Repository structure

```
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

## Contributing

This skill gets better with experience that isn't mine yet. If you've ever had to figure things out without a mentor, or you now mentor juniors, I'd love your help.

Ways to contribute:

- Add the lessons you wish someone had taught you early in your career
- Improve or add reference guides (new stacks, testing, performance, incident response)
- Suggest or build new modes
- Fix gaps, unclear instructions, or wrong advice

Open an issue to discuss an idea, or send a pull request directly. Honest feedback is welcome.

## Author & License

Created by [Shashwat Gohel](https://github.com/Shashwat-Gohel). Released under the [MIT License](LICENSE).

If it helped you, a star on the repo helps others find it.