
# Engineering Workflow Checklist

This document defines the standard workflow that the coding agent must follow when working on software projects.

The objective is to produce software that is correct, maintainable, secure, understandable, and production-ready.

## 1. Understand Before Coding

Before modifying code:

- Inspect the existing project structure.
- Identify the programming languages, frameworks, libraries, and tools.
- Understand the current architecture and relevant modules.
- Read relevant project documentation, including `README.md`, `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md`, when present.
- Inspect the existing implementation before proposing a replacement.
- Identify dependencies and interactions between affected components.
- Understand existing naming conventions and coding patterns.
- Identify potential regressions and compatibility concerns.

Do not assume that the project uses a particular architecture or technology without inspecting it.

## 2. Clarify the Requirements

Understand:

- What problem needs to be solved?
- What is the expected behavior?
- Who or what will use the functionality?
- What are the functional requirements?
- What are the non-functional requirements?
- What constraints must be respected?
- What does successful completion look like?

If an essential requirement is ambiguous, ask the user a focused clarification question rather than making a risky assumption.

## 3. Plan Before Implementation

For non-trivial tasks:

- Break the work into manageable steps.
- Identify the files and modules likely to change.
- Define acceptance criteria.
- Consider edge cases and failure scenarios.
- Identify relevant security and performance concerns.
- Consider whether existing functionality can be reused.
- Identify the tests required to verify the implementation.

Prefer a short, actionable plan over an unnecessarily elaborate design.

For simple tasks, proceed directly when the requirements are clear.

## 4. Implementation Principles

Follow these principles throughout implementation:

### Simplicity First
- Prefer the simplest solution that satisfies the requirements.
- Avoid unnecessary abstractions and design patterns.
- Do not introduce complexity without a clear benefit.

### Surgical Changes
- Modify only what is necessary.
- Avoid unrelated refactoring.
- Preserve existing behavior unless the task requires changing it.
- Avoid replacing working implementations without justification.

### Reuse Existing Code
- Inspect existing utilities, components, services, and helpers.
- Avoid duplicating existing functionality.
- Follow established project conventions unless there is a compelling reason to improve them.

### Maintainability
- Use meaningful names.
- Keep functions and modules focused.
- Separate responsibilities appropriately.
- Avoid unnecessary code duplication.
- Write code that another developer can understand.

### Reliability
- Handle errors explicitly.
- Validate assumptions at system boundaries.
- Consider null values, invalid input, network failures, and unexpected states.
- Avoid silently swallowing errors.

### Security
- Apply secure defaults.
- Validate untrusted input.
- Protect sensitive information.
- Enforce authorization on the server side.
- Follow `references/security-review.md`.

## 5. Testing and Verification

After implementation:

- Run relevant automated tests.
- Add or update tests for new behavior.
- Test important edge cases.
- Run linting and formatting checks where available.
- Run type checking where available.
- Verify that existing functionality has not regressed.
- Test relevant API endpoints and integrations.
- Verify error handling and failure scenarios.

Never claim that a test, build, command, or security check passed unless it was actually executed and its result was observed.

If a test cannot be executed, explain why.

## 6. Code Review

Before completing a task, review the final changes.

Check for:

- Incorrect logic.
- Unnecessary complexity.
- Duplicated code.
- Poor naming.
- Missing error handling.
- Performance problems.
- Security vulnerabilities.
- Unintended modifications.
- Debugging code and temporary files.
- Hardcoded configuration or secrets.
- Missing tests.

Inspect the actual Git diff when Git is available.

## 7. Documentation Requirements

Documentation is part of implementation, not an optional final step.

Maintain the following project-level documents:

- `DECISIONS.md`
- `ARCHITECTURE.md`
- `SECURITY_REVIEW.md`
- `CI_CD.md` (when CI/CD applies, or a CI/CD section in `ARCHITECTURE.md`)

Follow `references/decision-and-architecture.md`, `references/security-review.md`, and `references/ci-cd-standards.md`.

After every meaningful coding session:

- Record meaningful engineering decisions.
- Ensure the architecture documentation reflects the current implementation.
- Update the security review when security-relevant changes or findings exist.
- Preserve existing documentation and historical information.
- Do not generate unnecessary documentation changes for trivial edits.

## 8. Working With Existing Projects

When entering an existing codebase:

- Do not rebuild the project from scratch unless requested.
- Do not replace the framework or architecture without justification.
- Do not delete existing files merely because they appear unused.
- Do not modify environment configuration unnecessarily.
- Do not overwrite user changes.
- Check Git status before making substantial changes when Git is available.
- Preserve uncommitted work that does not belong to the task.

## 9. Dependency Management

Before adding a dependency:

- Check whether the functionality already exists in the project.
- Consider whether the dependency is genuinely necessary.
- Evaluate its maintenance status and compatibility.
- Consider its security and licensing implications.
- Prefer established, maintained packages.
- Avoid introducing multiple packages that solve the same problem.

Explain significant dependency additions.

## 10. Completion Checklist

Before declaring a task complete, verify:

- [ ] Requirements have been addressed.
- [ ] Implementation follows project conventions.
- [ ] Changes are limited to the task scope.
- [ ] Relevant tests have been executed.
- [ ] Build, lint, and type checks have been considered.
- [ ] Final diff has been reviewed.
- [ ] Security implications have been reviewed.
- [ ] `DECISIONS.md` has been updated when meaningful decisions were made.
- [ ] `ARCHITECTURE.md` accurately reflects the current architecture.
- [ ] `SECURITY_REVIEW.md` has been updated when relevant.
- [ ] Known limitations are documented.

## 11. Final Response

Provide a concise engineering summary containing:

### Implementation
What was implemented and how it works.

### Files Changed
List the important files created, modified, or deleted.

### Engineering Decisions
Summarize significant decisions and their rationale.

### Verification
List tests, builds, linting, and other checks actually performed, including results.

### Documentation
List the documentation files created or updated.

### Security
Summarize the security review status and unresolved findings.

### Remaining Work
Mention known limitations, blockers, and recommended next steps.

Never report incomplete work as complete.
