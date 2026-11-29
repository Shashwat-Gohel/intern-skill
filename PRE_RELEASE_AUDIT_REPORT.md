# Pre-Release Engineering Audit Report

**Repository:** `shashwat-engineering-skill` (`https://github.com/Shashwat-Gohel/shashwat-engineering-skill`)
**Audited Version:** `1.1.0`
**Audit Date:** 2026-11-29

---

## 1. Executive Summary

`shashwat-engineering-skill` is well-structured, cleanly scoped, and free of secrets or personal data exposure. During the audit, we identified and fixed several **High** and **Medium** issues before release:

- **PowerShell reserved-variable bugs** in `install.ps1` (mixed `$userHome` and `$home` in `Install-Global`) and `uninstall.ps1` (`$home = $HOME` attempting to overwrite PowerShell's read-only automatic `$HOME` variable).
- **Non-atomic installation replacement** in `install.ps1` that deleted an existing skill folder before copying new files, risking a broken partial install on copy failure.
- **Version and documentation drift** in `README.md` (still referencing `v1.0.0` and only 2 of the 5 `references/*.md` files) and minor naming/frontmatter inconsistencies in `SKILL.md` and `references/workflow-checklist.md`.
- **Missing repository hygiene and CI validation**: `.gitignore` had been deleted in an earlier commit and no `.github/workflows/` CI pipeline existed.

All verified local checks pass after fixes. Global-scope installation (`-Scope Global`), GitHub Actions execution on GitHub runners, and live discovery inside OpenAI Codex and Claude Code were **not executed** in this environment.

---

## 2. Repository Inventory

| File | Purpose |
|---|---|
| `SKILL.md` | Canonical Agent Skills manifest (`v1.1.0`) and core engineering workflow |
| `README.md` | User-facing documentation, installation, invocation, and structure |
| `LICENSE` | MIT License (`Copyright (c) 2026 Shashwat Gohel`) |
| `install.ps1` | Windows PowerShell installer (`Global`, `Project`, `Both`, `-Force`) |
| `uninstall.ps1` | Windows PowerShell uninstaller (`Global`, `Project`, `Both`) |
| `references/workflow-checklist.md` | Detailed step-by-step engineering workflow and completion checklist |
| `references/compatibility.md` | Cross-agent discovery paths, entry points, and precedence rules |
| `references/decision-and-architecture.md` | Templates and rules for `DECISIONS.md` and `ARCHITECTURE.md` |
| `references/security-review.md` | Security review workflow, threat areas, severity levels, and report template |
| `references/ci-cd-standards.md` | CI/CD pipeline design, GitHub Actions security, and verification levels |
| `.gitignore` | *(Added)* Ignores OS/editor metadata and temporary test artifacts |
| `.github/workflows/validate.yml` | *(Added)* GitHub Actions CI workflow for structure, links, PowerShell, and installer smoke tests |

---

## 3. Issues Found

### Issue 1: Reserved `$HOME` variable assignment in `uninstall.ps1` and inconsistent `$home` in `install.ps1`
- **Severity:** High
- **File and location:** `uninstall.ps1:33`, `install.ps1:105-107`
- **Problem:** `uninstall.ps1` assigned `$home = $HOME`, which fails in PowerShell because `$HOME` is a read-only automatic variable (case-insensitive). `install.ps1` defined `$userHome = $HOME` but still referenced `$home` on lines 105â€“107.
- **Why it matters:** Running `-Scope Global` or `-Scope Both` in `uninstall.ps1` throws a terminating error (`Cannot overwrite variable HOME because it is read-only or constant`).
- **Fix applied:** Replaced all `$home` references with `$userHome` in both `install.ps1` and `uninstall.ps1`.

### Issue 2: Non-atomic skill replacement in `install.ps1`
- **Severity:** High
- **File and location:** `install.ps1:36-49`
- **Problem:** `Install-SkillCopy` deleted `$Destination` before copying `SKILL.md` and `references/`.
- **Why it matters:** Any copy failure mid-operation leaves the user with a deleted or partial installation.
- **Fix applied:** Added staging (`$Destination.tmp-$PID`), post-copy verification of `SKILL.md`, and backup/rollback (`$Destination.bak-$PID`) on failure.

### Issue 3: Partial `-Scope Both` execution on missing `-ProjectPath`
- **Severity:** Medium
- **File and location:** `install.ps1:133-139`, `uninstall.ps1:32-45`
- **Problem:** `-Scope Both` modified global directories before validating `-ProjectPath`.
- **Why it matters:** Omitting or mistyping `-ProjectPath` mutated global state before throwing an error.
- **Fix applied:** Added `Resolve-ValidatedProjectPath` upfront before making any filesystem changes.

### Issue 4: Regex replacement edge cases and `-LiteralPath` omissions in `install.ps1`
- **Severity:** Medium
- **File and location:** `install.ps1:25,29,31,36,46,56,72,80`
- **Problem:** `[regex]::Replace($existing, $pattern, "\`r\`n$block")` prepended a leading blank line when the block started at line 1 and could misinterpret `$` characters in `$SkillPath` as regex backreferences. Several `Test-Path` calls omitted `-LiteralPath`.
- **Why it matters:** Paths with brackets (`[`, `]`) or `$` characters could fail or corrupt instruction files.
- **Fix applied:** Switched to a `MatchEvaluator` delegate in `[regex]::Replace` and used `-LiteralPath` consistently.

### Issue 5: `README.md` version drift and missing reference documentation
- **Severity:** Medium
- **File and location:** `README.md` (entire file)
- **Problem:** `README.md` still stated `1.0.0` while `SKILL.md` was upgraded to `1.1.0`, and omitted `ci-cd-standards.md`, `decision-and-architecture.md`, `security-review.md`, and contributing guidelines.
- **Why it matters:** Users and contributors receive outdated documentation that does not match the actual repository.
- **Fix applied:** Updated `README.md` to `1.1.0`, documented all 5 reference files, project-level docs, `.gitignore`, `.github/workflows/validate.yml`, and added a Contributing section.

### Issue 6: `SKILL.md` leading blank line before YAML frontmatter and `CI-CD.md` vs `CI_CD.md` inconsistency
- **Severity:** Low
- **File and location:** `SKILL.md:1`, `SKILL.md:231`, `references/workflow-checklist.md:134-140`
- **Problem:** `SKILL.md` had a blank line before `---` on line 1, and listed `CI-CD.md` while `references/ci-cd-standards.md` used `CI_CD.md` (when applicable). `references/workflow-checklist.md` omitted `CI_CD.md` and `references/ci-cd-standards.md`.
- **Why it matters:** Strict YAML frontmatter parsers require `---` on line 1, and inconsistent filenames confuse agents.
- **Fix applied:** Removed leading blank line in `SKILL.md`, standardized on `CI_CD.md` (when CI/CD applies), and updated `references/workflow-checklist.md`.

### Issue 7: Missing `.gitignore` and CI/CD workflow
- **Severity:** Medium
- **File and location:** Repository root
- **Problem:** `.gitignore` was deleted in commit `21e6f1f`, and no automated validation workflow existed.
- **Why it matters:** Increases risk of committing OS/temp files and leaves PRs without automated syntax, structure, or installer checks.
- **Fix applied:** Added `.gitignore` and `.github/workflows/validate.yml`.

---

## 4. Changes Made

| File | Action | Reason |
|---|---|---|
| `SKILL.md` | Modified | Removed leading blank line before YAML frontmatter; standardized `CI_CD.md` naming |
| `references/workflow-checklist.md` | Modified | Added `CI_CD.md` and `references/ci-cd-standards.md` to documentation requirements |
| `install.ps1` | Modified | Fixed `$home` reference, added upfront `-ProjectPath` validation, atomic staging/rollback, `MatchEvaluator` regex replacement, and `-LiteralPath` |
| `uninstall.ps1` | Modified | Fixed `$home = $HOME` bug, added upfront `-ProjectPath` validation, cleaner instruction block removal |
| `README.md` | Modified | Synced version to `1.1.0`, documented all 5 reference files, CI workflow, `.gitignore`, and Contributing section |
| `.gitignore` | Created | Ignore OS/editor metadata and temporary test artifacts |
| `.github/workflows/validate.yml` | Created | Lightweight GitHub Actions CI for structure, links, PowerShell syntax, and project-scope installer/uninstaller smoke tests |
| `PRE_RELEASE_AUDIT_REPORT.md` | Created | Pre-release audit report |

---

## 5. Test Results

| Test | Status | Evidence |
|---|---|---|
| Markdown validation | PASS | Verified `SKILL.md` starts with `---`, `metadata.version` (`1.1.0`) matches `README.md`, all 12 required files exist, and all relative Markdown links in `README.md` and `SKILL.md` resolve to existing files. |
| PowerShell syntax | PASS | `[System.Management.Automation.Language.Parser]::ParseFile` returned 0 syntax errors on `install.ps1` and `uninstall.ps1`; static check confirmed no `$home =` assignment. |
| Installer | PASS (Project scope) / NOT TESTED (Global scope) | Ran `.\install.ps1 -Scope Project` on `.tmp-test\proj1`; verified `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.agents/skills/...`, `.claude/skills/...`, and non-skill directory protection (`proj2` blocked without `-Force`). `-Scope Global` was not executed to avoid modifying files outside the repository. |
| Uninstaller | PASS (Project scope) / NOT TESTED (Global scope) | Ran `powershell -ExecutionPolicy Bypass -File .\uninstall.ps1 -Scope Project` on `.tmp-test\proj1` (note: direct `.\uninstall.ps1` hit local `RemoteSigned` policy in the sandbox). Verified skill folders removed, empty `CLAUDE.md`/`GEMINI.md` deleted, `AGENTS.md` `# Custom Rules` preserved, `notes.txt` untouched, and second run exited 0 gracefully. |
| Idempotency | PASS | Re-ran `.\install.ps1 -Scope Project` on `.tmp-test\proj1`; verified `AGENTS.md` contained exactly 1 `BEGIN SHASHWAT-ENGINEERING-SKILL` block and preserved `# Custom Rules`. |
| File copying | PASS | Verified `SKILL.md` and all 5 `references/*.md` files were copied to both `.agents\skills\shashwat-engineering-skill\` and `.claude\skills\shashwat-engineering-skill\`. |
| Compatibility | PARTIAL / SEE MATRIX | Antigravity skill loading observed in this session; Codex and Claude Code live agent discovery not tested here. |
| Security checks | PASS | Scanned `*.md`, `*.ps1`, `references/*.md` with `Select-String` for `C:\Users`, `hp\`, `token`, `secret`, `password`, `api_key`, `BEGIN PRIVATE KEY` â€” zero real secrets or personal paths found. `.github/workflows/validate.yml` uses `permissions: contents: read`. |
| CI/CD workflow | NOT TESTED (on GitHub) | `.github/workflows/validate.yml` was created and its PowerShell validation steps were run locally, but the workflow has not yet executed on GitHub Actions runners. |

---

## 6. Compatibility Matrix

| Agent | Global Path | Project Path | Status | Notes |
|---|---|---|---|---|
| **Google Antigravity** | `~/.gemini/config/skills/shashwat-engineering-skill/` | `.agents/skills/shashwat-engineering-skill/` | **Verified** (global loading observed) / **Inferred** (project path) | Active session loaded `SKILL.md` from `%USERPROFILE%\.gemini\config\skills\shashwat-engineering-skill\SKILL.md`. |
| **OpenAI Codex** | `~/.agents/skills/shashwat-engineering-skill/` | `.agents/skills/shashwat-engineering-skill/` | **Inferred from documentation** / **Not tested live** | Installer creates expected directories and `AGENTS.md` entry points; live Codex runtime not available in this environment. |
| **Claude Code** | `~/.claude/skills/shashwat-engineering-skill/` | `.claude/skills/shashwat-engineering-skill/` | **Inferred from documentation** / **Not tested live** | Installer creates expected directories and `CLAUDE.md` entry points; live Claude Code runtime not available in this environment. |

---

## 7. Remaining Risks

1. **`-Scope Global` was not executed live** during this audit to respect the restriction against modifying files outside this repository.
2. **GitHub Actions workflow execution** (`validate.yml`) has not run on GitHub yet; it will run on the first push to `main`.
3. **Action pinning:** `.github/workflows/validate.yml` uses `actions/checkout@v4`; for stricter supply-chain hardening, pin it to a full commit SHA.
4. **PowerShell execution policy:** On machines with `RemoteSigned` or `AllSigned`, downloaded/unsigned `.ps1` scripts may require `Unblock-File` or `-ExecutionPolicy Bypass`.

---

## 8. Final Recommendation

**READY AFTER MANUAL REVIEW**

All critical/high PowerShell bugs, documentation drift, and missing CI/gitignore gaps have been resolved and verified locally. Before tagging `v1.1.0` publicly, review `git diff`, run a quick `.\install.ps1 -Scope Global` check on your local machine if desired, and confirm `.github/workflows/validate.yml` passes on GitHub after pushing.

---

## 9. Exact Git Commands for Final Publication

Run these commands after reviewing the changes:

```powershell
# 1. Review all changes
git status
git diff

# 2. Stage and commit
git add .agents .claude .github .gitignore AGENTS.md CLAUDE.md GEMINI.md PRE_RELEASE_AUDIT_REPORT.md README.md SKILL.md install.ps1 intern-skill.ps1 uninstall.ps1 references/workflow-checklist.md
git commit -m "chore: pre-release audit fixes, direct-clone support, intern-skill CLI, CI workflow, and v1.1.0 docs"

# 3. Push to GitHub
git push origin main

# 4. (Optional) Tag v1.1.0 after CI passes on GitHub
git tag -a v1.1.0 -m "Release v1.1.0"
git push origin v1.1.0
```

---

## 10. Additional Audit: Universal `intern-skill` Command

### 10.1 Initial State
- **Did `intern-skill` exist prior to this audit?** **No.** Searching `*.md`, `*.ps1`, `references/*.md`, and `.github/workflows/*.yml` returned zero matches.
- **Did `install.ps1` register it globally?** **No.** It was not implemented.

### 10.2 Implementation & Exact Registration Mechanism
Implemented `intern-skill.ps1` in the repository root and updated `install.ps1` and `uninstall.ps1`:
- **Payload & CLI storage:** `install.ps1 -Scope Global` (and `-Scope Both`) installs the canonical skill payload (`SKILL.md`, `references/`, and `install.ps1`) to `%USERPROFILE%\.shashwat-skill\payload` and installs `intern-skill.ps1` plus a batch wrapper `intern-skill.cmd` to `%USERPROFILE%\.shashwat-skill\bin`.
- **Wrapper invocation:** `intern-skill.cmd` runs:
  ```cmd
  @echo off
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0intern-skill.ps1" %*
  exit /b %ERRORLEVEL%
  ```
  This ensures `intern-skill` works in fresh PowerShell 5.1, PowerShell 7+, and `cmd.exe` sessions without requiring execution policy changes or PowerShell `$PROFILE` edits.
- **User `PATH` registration:** `install.ps1` idempotently appends `%USERPROFILE%\.shashwat-skill\bin` to the Windows **User `PATH`** via `[Environment]::SetEnvironmentVariable("Path", ..., "User")` (and prepends it to `$env:Path` for the current session). `uninstall.ps1 -Scope Global` removes the `PATH` entry and deletes `%USERPROFILE%\.shashwat-skill`.
- **Project-root detection & safety:** `intern-skill` walks up from the current directory to locate `.git` (or falls back to the current working directory if not inside a Git repo), verifies that `SKILL.md` and all 5 `references/*.md` files exist in `payload/`, and delegates to `payload\install.ps1 -Scope Project -ProjectPath <root>`.

### 10.3 Test Evidence (Clean Isolated User Environment)
Executed in an isolated test environment (`.tmp-test\clean-user` with `-UserHome` and `-SkipPathUpdate` so the host user's profile and `HKCU\Environment\Path` were not modified):

| Check | Status | Evidence |
|---|---|---|
| PowerShell AST syntax (`intern-skill.ps1`, `install.ps1`, `uninstall.ps1`) | PASS | 0 syntax errors reported by `[System.Management.Automation.Language.Parser]::ParseFile`. |
| Isolated global install & CLI registration | PASS | `.\install.ps1 -Scope Global -UserHome <clean-user> -SkipPathUpdate` created `bin\intern-skill.cmd`, `bin\intern-skill.ps1`, and `payload\SKILL.md` + all 5 `references/*.md`. |
| Fresh PowerShell session activation from nested subdir | PASS | Launched `powershell.exe -NoProfile` with `bin` on `PATH` inside `other-project\src\nested`; `intern-skill` auto-detected `other-project` (`.git` root), copied `SKILL.md` + all 5 `references/*.md` to `.agents\skills\...` and `.claude\skills\...`, created `CLAUDE.md` and `GEMINI.md`, and appended to `AGENTS.md` while preserving `# Existing Team Rules`. |
| Idempotency | PASS | Re-running `intern-skill` in `other-project` left `AGENTS.md` with exactly 1 `BEGIN SHASHWAT-ENGINEERING-SKILL` block and preserved `# Existing Team Rules`. |
| Command not found | PASS | Running `intern-skill` without `bin` on `PATH` failed with non-zero exit code and `not recognized` error. |
| Invalid `-ProjectPath` | PASS | `intern-skill -ProjectPath 'C:\definitely-missing-dir-99999'` exited non-zero with `does not exist`. |
| Unrecognized project-local folder protection | PASS | Running `intern-skill` in `unrecognized-proj` (containing `.agents\skills\shashwat-engineering-skill\custom.txt` without `SKILL.md`) exited non-zero (`not a recognized skill folder`) and left `custom.txt` untouched. |
| Missing reference file | PASS | Removing `ci-cd-standards.md` from `payload\references\` caused `intern-skill` to fail with `incomplete`. |
| Missing global installation | PASS | Removing `payload\` caused `intern-skill` to fail with `not found`. |
| Isolated global uninstall | PASS | `uninstall.ps1 -Scope Global -UserHome <clean-user> -SkipPathUpdate` removed `.shashwat-skill` and all global skill folders. |

### 10.4 Compatibility by Agent
- **OpenAI Codex:** `intern-skill` installs `.agents\skills\shashwat-engineering-skill\` and `AGENTS.md` (inferred from documentation; live Codex runtime not tested here).
- **Claude Code:** `intern-skill` installs `.claude\skills\shashwat-engineering-skill\` and `CLAUDE.md` (inferred from documentation; live Claude Code runtime not tested here).
- **Google Antigravity:** `intern-skill` installs `.agents\skills\shashwat-engineering-skill\` and `GEMINI.md` (project-local structure aligns with `references/compatibility.md`; global Antigravity skill loading observed in this session).

### 10.5 Remaining Limitations
1. **User `PATH` registry persistence (`SetEnvironmentVariable(..., "User")`)** was verified by code inspection rather than live registry mutation in order to respect the restriction against modifying state outside this repository.
2. **Windows-only:** `intern-skill` uses `.cmd` + PowerShell (`install.ps1`); macOS/Linux `.sh` equivalents are not implemented.
3. **New terminal required after first install:** Already-open terminals outside the installing shell must be reopened (or have `$env:Path` refreshed) to pick up the updated User `PATH`.

---

## 11. Final Audit: Direct Clone vs Global Installation

### Summary Matrix

| Area | Status | Evidence |
|---|---|---|
| **Direct clone** | **PASS (root payload) / NOT TESTED (live agent discovery)** | Local `git clone --quiet . .tmp-test\direct-clone` (without running `install.ps1`) verified `SKILL.md` and all 5 `references/*.md` exist at the clone root. Note: the cloned repo does **not** pre-populate `.agents/skills/`, `.claude/skills/`, `AGENTS.md`, `CLAUDE.md`, or `GEMINI.md` unless `install.ps1 -Scope Project` is run. `install.ps1 -Scope Project` was verified independently on `.tmp-test\proj-only` without `intern-skill`, producing identical SHA-256 hashes for `SKILL.md` and all 5 `references/*.md`. |
| **Global installation** | **PASS (isolated) / NOT TESTED (host registry `PATH`)** | `.\install.ps1 -Scope Global -UserHome <clean-user> -SkipPathUpdate` created all global skill folders (`.agents`, `.claude`, `.gemini\config`), global instruction files (`.codex\AGENTS.md`, `.claude\CLAUDE.md`, `.gemini\GEMINI.md`), and `.shashwat-skill\payload` + `.shashwat-skill\bin\intern-skill.{ps1,cmd}`. `uninstall.ps1 -Scope Global` cleanly removed all of them. Persistent Windows `HKCU\Environment\Path` mutation was **not tested** live to avoid modifying host state outside the repository. |
| **`intern-skill` activation** | **PASS** | In a fresh `powershell.exe -NoProfile` session with `bin` on `$env:Path` inside `other-project\src\nested`, `intern-skill` auto-detected `other-project` (`.git` root), copied `SKILL.md` + all 5 `references/*.md`, created `CLAUDE.md`/`GEMINI.md`, preserved `# Existing Team Rules` in `AGENTS.md`, remained idempotent on repeat runs, and passed all 5 error-handling tests. |
| **Agent discovery** | **PARTIAL (Antigravity global observed; Codex, Claude Code, and direct-clone discovery NOT TESTED)** | Antigravity global skill loading from `%USERPROFILE%\.gemini\config\skills\shashwat-engineering-skill\SKILL.md` was directly observed in this session. Opening the direct clone or project-installed copy in separate live OpenAI Codex, Claude Code, and Antigravity sessions could not be executed from this tool environment (**NOT TESTED**). |
| **CI validation** | **PASS (local equivalent) / NOT TESTED (GitHub-hosted runner)** | Reviewed `.github/workflows/validate.yml`: targets `windows-latest` with `shell: pwsh`, `permissions: contents: read`, and `$env:RUNNER_TEMP` isolation. All underlying PowerShell validation checks passed locally; live execution on GitHub-hosted `windows-latest` runners will occur on first push to `main`. |

### Key Distinction Between Workflows

1. **Direct clone / Project-only (`install.ps1 -Scope Project`):** Does **not** depend on `intern-skill` or any global installation. Cloning the repo provides `SKILL.md` and `references/` at the repo root; running `.\install.ps1 -Scope Project -ProjectPath <target>` distributes exact SHA-256-identical copies into any project's `.agents/skills/`, `.claude/skills/`, `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md`.
2. **Global installation + `intern-skill`:** Running `.\install.ps1 -Scope Global` once registers `intern-skill` on User `PATH`, allowing developers to activate the skill in any Git repository from a fresh terminal with `intern-skill`.

---

## 12. Final Change: Direct-Clone Readiness

### 12.1 What Changed
- Populated project-level skill directories (`.agents/skills/shashwat-engineering-skill/` and `.claude/skills/shashwat-engineering-skill/`) and root entry points (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`) using `.\install.ps1 -Scope Project -ProjectPath .`.
- Verified Antigravity's project-level discovery convention from `agy-customizations/SKILL.md`: `.agents/skills/*/SKILL.md` with `GEMINI.md` and `AGENTS.md` at the workspace root.
- Added a SHA-256 sync check step to `.github/workflows/validate.yml` comparing all 12 project-level files against canonical root `SKILL.md` and `references/*.md` (and rejecting stale/extra files).
- Updated `README.md` with two clearly separated workflows: **Workflow 1: Clone and Use Immediately** and **Workflow 2: Install Globally and Activate in Other Projects**.

### 12.2 Verification Evidence
- **SHA-256 sync check:** **PASS** â€” All 12 copied files in `.agents/skills/shashwat-engineering-skill/` and `.claude/skills/shashwat-engineering-skill/` matched canonical `SKILL.md` and `references/*.md` by SHA-256, with 0 stale files.
- **Simulated fresh direct clone (no `install.ps1`):** **PASS** â€” Copied the uncommitted working tree into `.tmp-test\fresh-clone` (since `git clone` only clones committed `HEAD` and changes are intentionally uncommitted) and verified all 28 required files, 12/12 SHA-256 hashes, and `AGENTS.md`/`CLAUDE.md`/`GEMINI.md` entry points.
- **Global + `intern-skill` independence:** **PASS** â€” Isolated `.\install.ps1 -Scope Global -UserHome <clean-user> -SkipPathUpdate` followed by `intern-skill` in a separate Git repo succeeded independently.
- **Live agent discovery on direct clone:** **NOT TESTED** â€” Opening `.tmp-test\fresh-clone` in separate interactive OpenAI Codex, Claude Code, and Antigravity sessions could not be executed from this tool environment.
