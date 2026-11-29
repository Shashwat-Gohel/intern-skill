# Decisions and Architecture Documentation (DA)

Goal: a developer can understand the system without reading all the code.
Write what was built and why.

## DA-1 `DECISIONS.md`
Keep one project-level file named `DECISIONS.md`. It records important technical decisions.

### DA-1.1 When to record
Record a decision if it affects:
- architecture
- framework or technology choice
- database design or data model
- API contracts
- authentication or authorization
- security mechanisms
- caching, performance, or scalability
- distributed system behavior
- third-party integrations
- infrastructure or deployment
- large refactoring
- important trade-offs

Do not record variable names, function bodies, formatting, or trivial choices.

### DA-1.2 Format
Use this template for each decision.

```markdown
## DEC-001: [Decision Title]

- **Date:** YYYY-MM-DD
- **Status:** Accepted / Proposed / Superseded / Rejected
- **Area:** Architecture / Backend / Frontend / Database / Security / Infrastructure

### Context
What problem or requirement caused this decision?

### Decision
What approach did you choose?

### Rationale
Why did you choose it?

### Alternatives Considered
What other approaches did you evaluate?

### Benefits
What does this approach give?

### Trade-offs
What are the costs and limits?

### Affected Components
Files, modules, services, APIs, or infrastructure.

### Verification
How did you implement and verify it?

### Related Decisions
Related decision IDs.
```

### DA-1.3 Rules
- Use sequential IDs (DEC-001, DEC-002).
- Keep all old decisions. Never delete them silently.
- Mark a replaced decision as `Superseded`. Link to the new decision.
- List an alternative only if you really considered it. Never invent one.
- Write so that a developer who was not present can understand.

## DA-2 `ARCHITECTURE.md`
Keep one project-level file named `ARCHITECTURE.md`.
It is the technical map of the project.
It must describe the architecture that exists now, not the plan.

### DA-2.1 Required sections
1. **Project Overview:** what the app does, its purpose, main capabilities, main users.
2. **Technology Stack:** only technologies that are in use. Do not list planned ones.
3. **High-Level Architecture:** major components and how they interact. Add a Mermaid diagram if it helps.
4. **Project Structure:** for each important module, give its responsibility, main files, dependencies, and interactions.
5. **Application Flow:** how requests and data move. Include frontend-to-backend and service-to-service calls.
6. **API Architecture:** entry points, important endpoints, request/response duties, middleware, authentication, error conventions.
7. **Database Architecture:** technology, entities, relationships, indexes, constraints, access patterns. Use a Mermaid ER diagram if it helps. Do not show credentials or real sensitive data.
8. **Authentication and Authorization:** mechanism, session or token handling, authorization model, role limits, important checks.
9. **External Integrations:** each service, what it is for, how the app talks to it.
10. **Background Jobs:** queues, workers, scheduled jobs, events, retry behavior, failure handling.
11. **Deployment and Infrastructure:** environment, build and start process, configuration, infrastructure dependencies, monitoring and logging (if they exist). Never write secrets.
12. **Known Limitations:** architecture limits and technical debt. Keep current limits separate from future ideas.

## DA-3 Diagrams
Use Mermaid. Add a diagram only if it makes the system easier to understand.

High-level architecture example:

```mermaid
flowchart TD
    U[User] --> F[Frontend]
    F --> API[Backend API]
    API --> AUTH[Authentication]
    API --> DB[(Database)]
    API --> EXT[External Services]
```

Request flow example:

```mermaid
sequenceDiagram
    actor User
    participant Frontend
    participant API
    participant Database
    User->>Frontend: Submit request
    Frontend->>API: HTTP request
    API->>Database: Query data
    Database-->>API: Return result
    API-->>Frontend: HTTP response
    Frontend-->>User: Display result
```

Database relationship example:

```mermaid
erDiagram
    USER ||--o{ ORDER : places
    ORDER ||--|{ ORDER_ITEM : contains
    PRODUCT ||--o{ ORDER_ITEM : referenced_by
```

Diagram rules:
- Adapt the examples to the real project.
- Show only real components and real data flows.
- Do not show planned features as built.
- Update a diagram when its structure changes.
- Prefer a few accurate diagrams to many repeated ones.

## DA-4 Documentation workflow
After each meaningful coding session:
1. Read the real code changes.
2. Decide if you made an important decision. If yes, update `DECISIONS.md`.
3. Check if architecture, data flows, APIs, or database structure changed.
4. Update `ARCHITECTURE.md` to match the current code.
5. Check that the diagrams are still correct.
6. Keep historical content.
7. Read the documentation diff.

If the architecture did not change, check that the documents are still correct. Do not rewrite them without need.

## DA-5 Quality rules
Documentation must be:
- accurate
- short but complete
- clear to developers
- consistent with the code
- free of invented details

Label each feature as one of: Implemented, Partially implemented, Planned, Deprecated. Write known limitations separately.

## DA-6 Explain a component
When you explain a component or decision, answer these questions:
1. What does it do?
2. Why does it exist?
3. How does it work?
4. Which components does it use?
5. What data does it receive and produce?
6. What happens when it fails?
7. What can break if you change it?
8. What alternatives exist?
