# Workflow Checklist (WF)

Follow these steps in order for each coding task.
Cite a rule by its ID (example: WF-4.2).

## WF-1 Understand first
1. Read the project structure, `README.md`, and `CLAUDE.md` (if they exist).
2. Find the languages, frameworks, libraries, and tools.
3. Read the code you will change. Read its callers and dependencies.
4. Find the naming and code patterns. Use the same patterns.
5. Do not assume a technology. Check it.

## WF-2 Clarify the requirement
Find out:
- the problem to solve
- the expected behavior
- the users of the feature
- the constraints
- the signs of success

If a key requirement is not clear, ask one focused question. Do not guess on a risky point.

## WF-3 Plan
For a non-trivial task:
1. Split the work into small steps.
2. List the files that will change.
3. Write the acceptance criteria.
4. List the edge cases, failure cases, and security risks.
5. Look for existing code to reuse.
6. List the tests you need.

Keep the plan short. For a simple task with clear requirements, start work at once.

## WF-4 Implement
- **WF-4.1 Simple:** Use the simplest solution that works. Do not add abstractions without a clear need.
- **WF-4.2 Surgical:** Change only what the task needs. Do not refactor unrelated code. Keep existing behavior unless the task changes it.
- **WF-4.3 Reuse:** Search for existing helpers before you write new code. Follow project conventions.
- **WF-4.4 Readable:** Use clear names. Keep each function focused. Do not copy code.
- **WF-4.5 Reliable:** Handle errors explicitly. Check null, invalid input, and network failure. Never hide an error.
- **WF-4.6 Secure:** Validate untrusted input. Protect secrets. Check authorization on the server. See `security-review.md`.

## WF-5 Test and verify
1. Run the related automated tests.
2. Add or update tests for new behavior.
3. Test edge cases and error cases.
4. Run the linter, formatter, and type checker if they exist.
5. Check that old features still work.

**Never say a test, build, or check passed unless you ran it and saw the result.**
If you cannot run a check, say why.

## WF-6 Review your own change
Read the final `git diff`. Look for:
- wrong logic
- extra complexity
- copied code
- bad names
- missing error handling
- slow code
- security faults
- changes outside the task
- debug code and temporary files
- hardcoded config or secrets
- missing tests

## WF-7 Documentation
Documentation is part of the task.
Project documents:
- `DECISIONS.md` (see `decision-and-architecture.md`)
- `ARCHITECTURE.md` (see `decision-and-architecture.md`)
- `SECURITY_REVIEW.md` (see `security-review.md`)

After each meaningful session:
1. Record important decisions.
2. Make sure `ARCHITECTURE.md` matches the code.
3. Update `SECURITY_REVIEW.md` if security changed.
4. Keep old history. Do not delete it.
5. Do not change documents for trivial edits.

## WF-8 Existing projects
- Do not rebuild the project. Do not replace the framework without a reason.
- Do not delete a file only because it looks unused.
- Do not change environment config without need.
- Do not overwrite user changes. Run `git status` before big changes.
- Keep uncommitted work that is not part of the task.

## WF-9 Dependencies
Before you add a dependency:
1. Check if the project already has the function.
2. Check that you really need it.
3. Check that it is maintained and compatible.
4. Check its security record and license.
5. Do not add two packages that do the same job.

Tell the user why you added it.

## WF-10 Completion checklist
Before you say the task is done, check each item:
- [ ] Requirements are met.
- [ ] Code follows project conventions.
- [ ] Changes stay in task scope.
- [ ] Related tests ran.
- [ ] Build, lint, and type checks were considered.
- [ ] Final diff was read.
- [ ] Security was reviewed.
- [ ] `DECISIONS.md` is updated (if needed).
- [ ] `ARCHITECTURE.md` is correct.
- [ ] `SECURITY_REVIEW.md` is updated (if needed).
- [ ] Known limits are written down.

## WF-11 Final report
Use these headings. Keep each short.
1. **Implementation:** what you built and how it works.
2. **Files changed:** important files created, changed, or deleted.
3. **Decisions:** key choices and reasons.
4. **Verification:** exact checks you ran, with results.
5. **Documentation:** files created or updated.
6. **Security:** review status and open findings.
7. **Remaining work:** limits, blockers, next steps.

Never report unfinished work as finished.
