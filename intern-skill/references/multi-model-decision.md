# Multi-Model Decision Debate

This reference defines how the agent resolves **meaningful, non-trivial engineering decisions** by running a structured debate between **up to 5 distinct sub-models (perspectives)** before committing to a single approach.

Use this whenever a decision has real architectural, security, performance, or maintainability trade-offs. Do **not** use it for trivial choices like variable naming, formatting, or obvious one-line fixes.

---

## 1. When to Trigger a Multi-Model Debate

Trigger this process when deciding on:

- System or module architecture
- Framework, library, or database selection
- API contract or schema changes
- Authentication, authorization, or security mechanisms
- Caching, concurrency, or performance-critical designs
- Any change where two or more viable approaches have meaningful trade-offs

---

## 2. The 5 Debating Sub-Models (Max 5)

Select **up to 5** relevant perspectives (fewer if the problem is narrower, never more than 5):

1. **Simplicity & Maintainability Model** — Advocates for the smallest, cleanest, easiest-to-read solution with minimal abstractions.
2. **Architecture & Scalability Model** — Evaluates long-term structure, separation of concerns, extensibility, and coupling.
3. **Security & Reliability Model** — Challenges trust boundaries, failure modes, error handling, and potential vulnerabilities.
4. **Performance & Resource Model** — Evaluates latency, memory, database/network overhead, and bottlenecks.
5. **Compatibility & Developer Experience Model** — Checks alignment with the existing stack, lockfiles, team conventions, and ease of testing.

---

## 3. Debate & Selection Process

1. **State the Decision Clearly:** Define the exact question and constraints.
2. **Present Each Sub-Model's Position:** Each active sub-model (max 5) argues for its preferred approach, calling out concrete pros, cons, and risks.
3. **Cross-Examine & Eliminate:** Challenge weak assumptions. Eliminate options that violate project constraints, security, or compatibility.
4. **Select the Winning Decision:** Choose the approach that best balances simplicity, correctness, security, and maintainability for the current project.
5. **Record the Outcome:** If the decision is significant, log it in `DECISIONS.md` following `decision-and-architecture.md`.

---

## 4. Output Format

Keep the debate concise and actionable:

- **Decision:** What is being decided.
- **Sub-Model Positions (2–5):** Brief argument from each perspective.
- **Final Verdict:** The chosen approach and *why* it won over the alternatives.
