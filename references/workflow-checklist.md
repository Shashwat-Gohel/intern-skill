# Engineering workflow checklist

Use this as a compact review aid. The main instructions remain in `../SKILL.md`.

## Before changes
- [ ] Read repository instructions and relevant docs.
- [ ] Inspect implementation, call sites, tests, and package scripts.
- [ ] Identify expected behavior and compatibility constraints.
- [ ] Define acceptance criteria.
- [ ] Choose the smallest safe plan.

## During changes
- [ ] Keep edits scoped to the request.
- [ ] Reuse established patterns and dependencies.
- [ ] Handle realistic invalid and failure states.
- [ ] Preserve user changes and avoid destructive operations.
- [ ] Add or update meaningful tests.

## Before handoff
- [ ] Run focused tests and appropriate broader checks.
- [ ] Inspect final Git diff and status.
- [ ] Remove accidental debug artifacts and secrets.
- [ ] State exactly what was tested.
- [ ] Disclose limitations and unverified behavior.
