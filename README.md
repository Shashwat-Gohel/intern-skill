# Shashwat Engineering Skill

**One engineering skill. Multiple AI coding agents.**

Bring disciplined software engineering practices to your AI-assisted development workflow.

Supports:

- OpenAI Codex
- Claude Code
- Google Antigravity

Think before coding. Plan before implementing. Build with engineering discipline.

---

## What is Shashwat Engineering Skill?

Shashwat Engineering Skill gives your AI coding agent a structured engineering workflow to follow when working on software projects.

It guides your agent to:

- Understand the existing codebase before making changes.
- Plan implementations before coding.
- Follow clean code and software architecture principles.
- Write maintainable and scalable code.
- Handle errors, edge cases, and security.
- Review changes and verify implementations.
- Maintain appropriate project documentation.

The same engineering standards work across all supported AI coding agents.

---

# 1. Installation

There are two ways to install the skill.

| Installation  | When to use                            |
| ------------- | -------------------------------------- |
| Global        | Use the skill across multiple projects |
| Project-level | Use the skill in one specific project  |

### Prerequisites

- Windows 10/11
- Windows PowerShell 5.1 or PowerShell 7+
- Git
- Claude Code, Google Antigravity, or OpenAI Codex

## Option A: Global Installation (Recommended)

Install the skill once and use it across your projects.

**Step 1. Clone the repository**

```powershell
git clone https://github.com/Shashwat-Gohel/shashwat-engineering-skill.git

cd shashwat-engineering-skill
```

**Step 2. Install the skill**

For all supported agents:

```powershell
.\install.ps1 -Scope Global -Agent All
```

Or choose a specific agent:

```powershell
# Claude Code
.\install.ps1 -Scope Global -Agent Claude

# Google Antigravity
.\install.ps1 -Scope Global -Agent Antigravity

# OpenAI Codex
.\install.ps1 -Scope Global -Agent Codex
```

The installer configures the skill for your selected agent and makes the `intern-skill` command available.

**Step 3. Activate it in your project**

Open your project directory in a terminal and run:

```powershell
intern-skill
```

This installs the skill into the current project for all supported agents.

To select a specific agent:

```powershell
intern-skill -Agent Claude

intern-skill -Agent Antigravity

intern-skill -Agent Codex
```

That's it! Open your AI coding agent and start working.

---

## Option B: Project-Level Installation

Use this option if you want the skill only in a particular project.

**Step 1. Clone the repository**

```powershell
git clone https://github.com/Shashwat-Gohel/shashwat-engineering-skill.git

cd shashwat-engineering-skill
```

**Step 2. Install into your project**

For all agents:

```powershell
.\install.ps1 -Scope Project -Agent All -ProjectPath "C:\path\to\your\project"
```

For an individual agent:

```powershell
# Claude Code
.\install.ps1 -Scope Project -Agent Claude -ProjectPath "C:\path\to\your\project"

# Google Antigravity
.\install.ps1 -Scope Project -Agent Antigravity -ProjectPath "C:\path\to\your\project"

# OpenAI Codex
.\install.ps1 -Scope Project -Agent Codex -ProjectPath "C:\path\to\your\project"
```

Replace the path with your actual project directory.

The installer automatically creates the appropriate agent-specific skill directory.

---

# 2. How to Use the Skill

Once installed, open your project in your preferred AI coding agent.

You can ask your agent to use **Shashwat Engineering Skill** when performing engineering tasks.

### Example prompts

**Building a new application**

```text
Use Shashwat Engineering Skill to help me design
and build a scalable backend application.

First understand the requirements, propose the architecture,
and create an implementation plan before coding.
```

**Implementing a feature**

```text
Use Shashwat Engineering Skill to implement
user authentication in this project using Node.js,
Express and PostgreSQL.

Follow proper architecture and coding practices.
```

**Understanding an existing codebase**

```text
Use Shashwat Engineering Skill to analyze this codebase.

Explain its architecture, important components,
data flow, dependencies and potential improvements.
```

**Debugging**

```text
Use Shashwat Engineering Skill to investigate this bug.

Identify the root cause before implementing a fix.
Avoid unnecessary changes and verify the solution.
```

**Code review**

```text
Review my code using Shashwat Engineering Skill.

Look for architectural problems, security issues,
poor coding practices and potential edge cases.
```

**Improving software architecture**

```text
Use Shashwat Engineering Skill to evaluate
the architecture of this application.

Identify scalability and maintainability issues
and suggest improvements.
```

### How to invoke the skill

You can explicitly invoke it where supported:

| Agent              | Invocation                                     |
| ------------------ | ---------------------------------------------- |
| Claude Code        | `/shashwat-engineering-skill`                  |
| OpenAI Codex       | `$shashwat-engineering-skill`, where supported |
| Google Antigravity | `/shashwat-engineering-skill`, where supported |

You can also simply ask your agent to use Shashwat Engineering Skill by name.

---

# 3. Updating the Skill

To update your global installation, navigate to your cloned repository:

```powershell
cd path\to\shashwat-engineering-skill
```

Pull the latest changes:

```powershell
git pull origin main
```

Reinstall the updated skill:

```powershell
.\install.ps1 -Scope Global -Agent All
```

To update a specific project:

```powershell
.\install.ps1 -Scope Project -Agent All -ProjectPath "C:\path\to\your\project"
```

You can also specify an individual agent instead of `All`.

---

# 4. Uninstallation

You can remove the skill whenever you want.

**Remove a specific agent from a project:**

```powershell
.\uninstall.ps1 -Scope Project -Agent Claude -ProjectPath "C:\path\to\your\project"
```

**Remove all agents globally:**

```powershell
.\uninstall.ps1 -Scope Global -Agent All
```

**Remove all agents from a project:**

```powershell
.\uninstall.ps1 -Scope Project -Agent All -ProjectPath "C:\path\to\your\project"
```

**Remove both global and project installations:**

```powershell
.\uninstall.ps1 -Scope Both -Agent All -ProjectPath "C:\path\to\your\project"
```

The uninstaller preserves unrelated user files and other agents' installations.

---

## One Skill. Better Engineering. Everywhere.

**Repository:** [https://github.com/Shashwat-Gohel/shashwat-engineering-skill](https://github.com/Shashwat-Gohel/shashwat-engineering-skill)
