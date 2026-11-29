
# Engineering Decisions and Architecture Documentation

This document defines how coding agents must record engineering decisions and maintain architecture documentation.

The objective is to make software understandable to developers without requiring them to inspect the entire codebase.

Documentation must explain not only what was implemented, but also why it was implemented that way.

## 1. Engineering Decision Log

Maintain a project-level file:

`DECISIONS.md`

This file records meaningful technical and engineering decisions made throughout the project.

### 1.1 When to Record a Decision

Record a decision when it meaningfully affects:

- System architecture.
- Framework or technology selection.
- Database design.
- Data modeling.
- API contracts.
- Authentication and authorization.
- Security mechanisms.
- Caching strategies.
- Performance optimization.
- Scalability.
- Distributed system behavior.
- Third-party integrations.
- Infrastructure.
- Deployment.
- Significant refactoring.
- Important trade-offs.

Do not record every variable name, function implementation, formatting change, or trivial coding choice.

The objective is to preserve meaningful reasoning, not create unnecessary documentation.

### 1.2 Required Decision Format

Use the following structure for each meaningful decision:

# Engineering Decisions

## DEC-001: [Decision Title]

- **Date:** YYYY-MM-DD
- **Status:** Accepted / Proposed / Superseded / Rejected
- **Area:** Architecture / Backend / Frontend / Database / Security / Infrastructure

### Context
What problem or requirement led to this decision?

### Decision
What approach was selected?

### Rationale
Why was this approach chosen?

### Alternatives Considered
What other approaches were evaluated?

### Benefits
What advantages does the selected approach provide?

### Trade-offs
What disadvantages, limitations, or costs does it introduce?

### Affected Components
List the relevant files, modules, services, APIs, or infrastructure components.

### Verification
How was the decision implemented and verified?

### Related Decisions
Reference any related decision IDs.

### 1.3 Decision Logging Rules

- Use sequential decision IDs.
- Preserve previous decisions.
- Never silently delete historical decisions.
- Mark replaced decisions as `Superseded`.
- Reference the newer decision when replacing an older one.
- Record alternatives only when they were genuinely considered.
- Never invent discussions or claim an alternative was evaluated when it was not.
- Keep explanations understandable to a developer who did not participate in implementation.

## 2. Architecture Documentation

Maintain a project-level file:

`ARCHITECTURE.md`

This is the living technical map of the project.

It must describe the architecture as it actually exists, not merely the architecture originally planned.

### 2.1 Required Sections

# Architecture Documentation

## 1. Project Overview
- What the application does.
- Its primary purpose.
- Its major capabilities.
- Its main users or consumers.

## 2. Technology Stack
List the actual technologies used.

Examples:
- Programming languages.
- Frontend frameworks.
- Backend frameworks.
- Databases.
- Caching systems.
- Message queues.
- Cloud services.
- Infrastructure and deployment tools.

Do not list technologies that are only planned but not implemented.

## 3. High-Level Architecture
Explain the major components and how they interact.

Include a Mermaid architecture diagram where useful.

## 4. Project Structure
Explain important directories and modules.

For each important module, document:
- Responsibility.
- Main files.
- Dependencies.
- Interactions with other modules.

## 5. Application Flow
Explain how requests and data move through the application.

Include important frontend-to-backend and service-to-service interactions.

## 6. API Architecture
Document:
- API entry points.
- Important endpoints.
- Request and response responsibilities.
- Middleware.
- Authentication requirements.
- Error handling conventions.

## 7. Database Architecture
Document:
- Database technology.
- Important entities and tables or collections.
- Relationships.
- Important indexes and constraints.
- Data access patterns.

Use Mermaid ER diagrams where useful.

Do not expose credentials or real sensitive data.

## 8. Authentication and Authorization
Explain:
- Authentication mechanism.
- Session or token handling.
- Authorization model.
- Role and permission boundaries.
- Important security checks.

## 9. External Integrations
Document external services, APIs, and third-party dependencies.

Explain what each integration is used for and how the application communicates with it.

## 10. Background Jobs and Asynchronous Processing
Document:
- Queues.
- Workers.
- Scheduled jobs.
- Events.
- Retry behavior.
- Failure handling.

Include flow diagrams where useful.

## 11. Deployment and Infrastructure
Document:
- Deployment environment.
- Build and startup process.
- Configuration.
- Important infrastructure dependencies.
- Monitoring and logging, if implemented.

Never document secrets or private credentials.

## 12. Known Limitations
Record significant architectural limitations, known constraints, and relevant technical debt.

Distinguish current limitations from proposed future improvements.

## 3. Architecture Diagrams

Use Mermaid syntax for diagrams where they materially improve understanding.

Prefer diagrams that explain actual relationships and behavior.

### 3.1 High-Level System Architecture

Example:

```mermaid
flowchart TD
    U[User] --> F[Frontend]
    F --> API[Backend API]
    API --> AUTH[Authentication]
    API --> DB[(Database)]
    API --> EXT[External Services]
```

Adapt the diagram to the actual project.

### 3.2 Request Flow

Use sequence diagrams to explain important request lifecycles.

Example:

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

### 3.3 Database Relationships

Use Mermaid ER diagrams when they clarify the data model.

Example:

```mermaid
erDiagram
    USER ||--o{ ORDER : places
    ORDER ||--|{ ORDER_ITEM : contains
    PRODUCT ||--o{ ORDER_ITEM : referenced_by
```

### 3.4 Diagram Accuracy

- Diagrams must reflect actual implementation.
- Do not invent components or data flows.
- Do not show planned functionality as implemented.
- Update diagrams when their underlying structure changes.
- Prefer a few accurate diagrams over many redundant ones.

## 4. Mandatory Documentation Workflow

After every meaningful coding session:

1. Review the actual code changes.
2. Identify whether meaningful engineering decisions were made.
3. Update `DECISIONS.md` when necessary.
4. Inspect whether the architecture, component relationships, data flows, APIs, or database structures changed.
5. Update `ARCHITECTURE.md` to reflect the current implementation.
6. Verify that relevant diagrams remain accurate.
7. Preserve historical decisions and documentation.
8. Review the documentation diff.

If no architecture change occurred, verify that the existing documentation remains accurate instead of rewriting it unnecessarily.

## 5. Documentation Quality Standards

All documentation must be:

- Accurate.
- Concise but sufficiently detailed.
- Understandable to developers.
- Consistent with the actual code.
- Updated when relevant changes occur.
- Free from invented implementation details.

Clearly distinguish:

- Implemented functionality.
- Partially implemented functionality.
- Planned functionality.
- Deprecated functionality.
- Known limitations.

## 6. Developer Understanding

When explaining a component or engineering decision, answer these questions where relevant:

1. What does it do?
2. Why does it exist?
3. How does it work?
4. Which components does it interact with?
5. What data does it receive and produce?
6. What happens when it fails?
7. What could break if it is modified?
8. What alternatives exist?

The goal is to help developers understand the system's design and reasoning without needing to read the entire codebase.
