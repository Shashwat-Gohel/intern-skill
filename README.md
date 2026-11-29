# Shashwat Engineering Skill

A portable, agent-independent engineering standard for coding agents. Version **1.0.0**.

The repository has one canonical Agent Skills-standard skill:

```text
skills/
└── shashwat-engineering-skill/
    └── SKILL.md
```

The root `SKILL.md` is the source of truth in this starter repository. The installer places the same skill folder in the discovery directories used by Codex, Claude Code, and Google Antigravity.

## What it enforces

- Think before coding
- Simplicity first
- Surgical changes
- Goal-driven execution and acceptance criteria
- Codebase-first implementation
- Testing and evidence-based verification
- Security and trust boundaries
- Final diff review and honest reporting

## Supported targets

| Agent | Global skill location | Project skill location |
|---|---|---|
| OpenAI Codex | `%USERPROFILE%\\.agents\\skills\\` | `.agents/skills/` |
| Claude Code | `%USERPROFILE%\\.claude\\skills\\` | `.claude/skills/` |
| Google Antigravity App / IDE / CLI | `%USERPROFILE%\\.gemini\\config\\skills\\` | `.agents/skills/` |

The installer writes the canonical skill to each required discovery location. These are identical installed copies generated from this repository; edit the source here and rerun the installer to distribute updates.

## Windows installation

Requirements:
- Windows PowerShell 5.1 or PowerShell 7+
- Git (for cloning/updating)
- No administrator rights are normally required

### 1. Clone the repository

After creating `ShashwatGohel/shashwat-engineering-skill` on GitHub:

```powershell
git clone https://github.com/ShashwatGohel/shashwat-engineering-skill.git
cd shashwat-engineering-skill
```

### 2. Install globally

This makes the skill available in all projects for the current Windows user:

```powershell
.\install.ps1 -Scope Global
```

### 3. Install globally and into a project

Run this from the cloned skill repository and pass the absolute path to your project:

```powershell
.\install.ps1 -Scope Both -ProjectPath "C:\Users\YOUR_USER\Desktop\Projects\YourProject"
```

The project installation creates:
- `.agents/skills/shashwat-engineering-skill/` for Codex and Antigravity
- `.claude/skills/shashwat-engineering-skill/` for Claude Code
- small root instruction entry points (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`) that tell each agent to load the installed skill

The installer appends a clearly marked block to existing instruction files instead of replacing their contents. Re-running the installer replaces only its own marked block.

### 4. Update later

Pull the latest repository version, then rerun the same install command:

```powershell
git pull
.\install.ps1 -Scope Both -ProjectPath "C:\path\to\your\project"
```

## Always-on behavior: an important limitation

Agent Skills are discovered through their metadata and are generally loaded when the agent decides a task matches the skill, or when explicitly invoked. A `SKILL.md` file alone cannot force every model or every third-party agent to load it on every turn.

This repository therefore uses two layers:
1. The standard skill folder for native discovery and explicit invocation.
2. Lightweight global/project instruction entry points installed by `install.ps1`, asking the agent to read and apply the skill for every software-engineering task.

This is the strongest portable setup without maintaining separate copies of the engineering rules. It is still not a hard enforcement boundary: agents can ignore instructions, and products may change discovery behavior. For deterministic enforcement, add CI checks, tests, linters, branch protection, and code review.

## Manual invocation

- Codex: invoke `$shashwat-engineering-skill` if your Codex surface supports skill slash/dollar invocation, or ask it to use the skill by name.
- Claude Code: `/shashwat-engineering-skill`
- Antigravity: `/shashwat-engineering-skill`

Automatic invocation is also guided by the skill description and the instruction entry points.

## Repository layout

```text
shashwat-engineering-skill/
├── SKILL.md
├── README.md
├── LICENSE
├── install.ps1
├── uninstall.ps1
└── references/
    ├── workflow-checklist.md
    └── compatibility.md
```

## Uninstall

Remove the installed skill copies and only this installer's marked instruction blocks:

```powershell
.\uninstall.ps1 -Scope Both -ProjectPath "C:\path\to\your\project"
```

## Security

Read the installer before running it. It copies local files and appends instruction blocks; it does not execute project code, install packages, change Git configuration, or contact external services.

## License

MIT. See [LICENSE](LICENSE).
