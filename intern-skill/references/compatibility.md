# Compatibility and Environment (CP)

Read this before you change code, run commands, or install packages in an unfamiliar project.
Goal: do not break the project, its tools, or its portability.

## CP-1 Find the real stack first
Never assume the language, framework, runtime version, or tools. Check the files.

| Stack | Files to check |
|---|---|
| Node.js | `package.json`, `.nvmrc`, `.node-version`, `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml` |
| Python | `pyproject.toml`, `setup.py`, `requirements.txt`, `Pipfile`, `.python-version`, `poetry.lock` |
| Java / Kotlin | `pom.xml`, `build.gradle`, `build.gradle.kts`, `.java-version` |
| Go | `go.mod`, `go.sum` |
| Rust | `Cargo.toml`, `Cargo.lock` |
| Ruby | `Gemfile`, `.ruby-version` |
| PHP | `composer.json` |
| .NET | `*.csproj`, `*.sln`, `global.json` |
| Docker | `Dockerfile`, `docker-compose.yml` |
| Environment | `.env`, `.env.example`, `config/`, `settings/` |

Find these items:
- the runtime version the project uses (not the newest version)
- the package manager in use
- the test runner, linter, and formatter
- the build and start commands (`package.json` scripts, `Makefile`, docs)

## CP-2 Use the project's tools
- Do not add a second tool for the same job. If the project uses `npm`, do not use `yarn` or `pnpm`. If it uses `pytest`, do not add `unittest`. If it uses `eslint`, do not add another linter.
- Before you run a tool, check that it is installed and that the project expects it.
- Find the correct command in the docs or scripts.
- Keep lockfile versions. Do not upgrade locked dependencies silently.
- If a tool is missing, ask before you install it. Do not install globally without approval.

## CP-3 Environment variables
Before you run the app or tests:
1. Read `.env.example` or the docs for the required variables.
2. Do not commit real secrets.
3. Do not print secret values.
4. Do not overwrite an existing `.env` file.
5. If a variable is missing, say what is needed and why. Do not guess a value.
6. If the project uses a secrets manager (Vault, AWS Secrets Manager, GCP Secret Manager), use it. Do not hardcode values.

## CP-4 Code style
Find the project style before you write code. Check:
- `.editorconfig` (indentation, line endings, encoding)
- linter config (`eslint`, `pylint`, `flake8`, `rubocop`, `golangci-lint`)
- formatter config (`prettier`, `black`, `gofmt`, `rustfmt`)
- naming style (camelCase, snake_case, PascalCase)
- file layout (by feature or by layer)

Use the same style in new code. Do not reformat old code unless the task asks for it.

## CP-5 Portability
If the project runs on more than one operating system, write portable code.
- **Paths:** Use path functions (`os.path.join`, `path.join`, `filepath.Join`). Do not hardcode `\` or `/`.
- **Shell:** Do not use Bash-only syntax in scripts that must run on Windows. Do not use PowerShell-only syntax in scripts that must run on Linux or macOS.
- **Home directory:** Use `HOME`, `USERPROFILE`, or `~`. Do not hardcode a user path.
- **Line endings:** CRLF and LF are different. Check `.gitattributes`.
- **File names:** Linux is case-sensitive. Windows and macOS are usually not. Use consistent casing.

## CP-6 Backward compatibility
Do not break existing behavior silently.

Before you change an API, function signature, schema, or public interface:
1. Find all callers.
2. Decide if the change is backward-compatible.
3. If it is a breaking change, explain the impact and ask before you continue.
4. Prefer additive changes (new optional parameter, new endpoint).

For a database schema change:
1. Write a migration file. Do not alter tables in place.
2. Test that existing data fits the new schema.
3. Never drop a column or table without explicit approval.

## CP-7 New dependencies
Before you add a dependency, check:
1. The project has no existing utility for the job.
2. The package is maintained.
3. It works with the project runtime version.
4. Its license is allowed.
5. It has no known vulnerabilities (`npm audit`, `pip-audit`, `cargo audit`).
6. It does not conflict with locked versions.

Tell the user why you add it. Use the project's package manager.
Do not keep packages that you added only to test or debug. Remove them before you finish.

## CP-8 Run commands safely
Before you run a command:
1. Confirm it is for the project platform.
2. Confirm it does not destroy data (database reset, `DROP TABLE`, destructive migration).
3. Use a dry-run or preview flag if one exists.
4. Never run a destructive command without explicit approval.
5. If you do not know what a script does, read it first.

## CP-9 Skill location (Claude Code)
This skill uses the Claude Code Agent Skills format.

| Scope | Location |
|---|---|
| Project | `.claude/skills/<skill-name>/SKILL.md` |
| Global (all projects) | `~/.claude/skills/<skill-name>/SKILL.md` |

- `SKILL.md` is the entry point.
- `CLAUDE.md` in a project root is an optional project instruction file. Never overwrite an existing one without permission.
- Start the skill with `/intern-skill`, or let Claude Code find it.
