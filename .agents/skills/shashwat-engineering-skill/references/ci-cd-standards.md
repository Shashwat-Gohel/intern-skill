
# CI/CD Engineering Standards

This document defines how coding agents must establish, maintain, and improve Continuous Integration and Continuous Delivery pipelines.

The objective is to ensure that every applicable software project has a reliable, repeatable, and secure process for validating code and, where appropriate, deploying applications.

CI/CD must be considered when creating a new project and when working on an existing project.

## 1. Core Principle

Every applicable software project should have an appropriate CI/CD pipeline.

Do not blindly introduce a pipeline without understanding the project.

First inspect:

- Programming languages.
- Frameworks and runtime versions.
- Package manager and lockfiles.
- Existing build and test commands.
- Repository hosting provider.
- Existing CI/CD configuration.
- Deployment target.
- Environment configuration.
- Testing requirements.
- Security requirements.

If a suitable pipeline already exists, inspect and improve it rather than creating a duplicate.

If no pipeline exists, establish one appropriate to the project.

## 2. CI/CD Provider Selection

Prefer the existing CI/CD provider when one is already configured.

If no provider exists:

- For GitHub repositories, prefer GitHub Actions.
- For GitLab repositories, prefer GitLab CI/CD.
- For other hosting platforms, use their native CI/CD solution when appropriate.
- Consider external CI/CD services only when they provide a meaningful benefit.

Do not introduce multiple CI/CD providers without a clear requirement.

Keep provider-specific implementation details separate from general engineering standards.

## 3. Continuous Integration Requirements

For applicable software projects, configure automated validation.

The pipeline should include relevant stages:

### Dependency Installation
- Install dependencies using the project's existing package manager.
- Prefer lockfile-based reproducible installation.
- Avoid installing arbitrary latest dependency versions in CI.
- Use the runtime version supported by the project.

### Code Quality
Run relevant checks:

- Linting.
- Formatting validation.
- Type checking.
- Static analysis.

Do not introduce unnecessary tools if the project already has suitable alternatives.

### Automated Testing
Run appropriate tests:

- Unit tests.
- Component tests.
- Integration tests.
- API tests.
- End-to-end tests where justified.

Use the tests that actually exist in the repository.

Do not create fake test commands or silently skip required tests.

### Build Verification
- Run the production build.
- Verify that required artifacts are generated.
- Check build failures.
- Ensure that the application can be packaged or deployed where appropriate.

### Security Checks
Include relevant security checks:

- Dependency vulnerability scanning.
- Static security analysis where appropriate.
- Secret scanning where available.
- Container image scanning for applicable containerized projects.

Follow `references/security-review.md`.

## 4. Continuous Integration Triggers

For GitHub Actions projects, consider:

- Pull requests targeting important branches.
- Pushes to important branches.
- Manual workflow execution when useful.

Use appropriate branch filters.

Avoid unnecessary duplicate executions.

CI should provide feedback before changes are merged into protected branches.

Do not assume the default branch is `main`; inspect the repository.

## 5. Continuous Delivery and Deployment

Deployment should be configured when the project has a deployment target and deployment is within the requested scope.

Distinguish:

- CI: automated validation.
- Continuous Delivery: software is kept ready for release.
- Continuous Deployment: validated changes are automatically deployed.

Do not assume that every project should automatically deploy to production.

Examples:

- Frontend applications may deploy to Vercel, Netlify, or another configured hosting provider.
- Backend applications may deploy to Render, Railway, cloud platforms, or configured infrastructure.
- Containerized services may publish images to an appropriate registry.
- Libraries may use a release and package-publishing workflow.

Inspect the actual hosting provider and deployment configuration before creating deployment automation.

## 6. Deployment Safety

Deployment workflows must:

- Use appropriate branch or tag restrictions.
- Separate staging and production environments where appropriate.
- Avoid deploying unverified builds.
- Protect production secrets.
- Use appropriate approval requirements for sensitive deployments.
- Avoid concurrent deployments that could interfere with each other.
- Preserve deployment rollback options where available.
- Report deployment failures clearly.

Production deployments, infrastructure changes, and destructive release operations require explicit user authorization unless the user has already authorized that automation.

Never deploy merely because a CI workflow was requested.

## 7. Secrets and Environment Variables

Never hardcode credentials in workflow files.

Use the CI/CD provider's secret-management facilities.

Requirements:

- Store credentials as repository, environment, or organization secrets as appropriate.
- Use environment-specific secrets where needed.
- Never print secrets in logs.
- Avoid passing secrets through command-line arguments where safer alternatives exist.
- Never expose server-side secrets in frontend bundles.
- Use short-lived identity and OIDC where supported and appropriate.
- Apply least privilege to workflow permissions.

For GitHub Actions:

- Set explicit minimum required `GITHUB_TOKEN` permissions.
- Pin third-party actions to full commit SHAs when practical.
- Avoid unnecessary write permissions.
- Never expose secrets to untrusted pull request code.
- Review workflow triggers for supply-chain risks.

## 8. Pipeline Reliability and Performance

Design pipelines to be reliable and efficient.

Consider:

- Dependency caching.
- Build caching.
- Parallel jobs where tasks are independent.
- Appropriate job dependencies.
- Timeouts.
- Retry behavior for transient failures.
- Concurrency controls.
- Clear failure reporting.

Do not add caching without considering cache invalidation and correctness.

Do not hide genuine failures using unconditional success commands.

## 9. Project-Specific Pipeline Templates

Select pipeline stages based on the actual technology stack.

Examples:

### JavaScript / TypeScript
Potential checks:

- Dependency installation using the existing lockfile.
- ESLint.
- Prettier validation.
- TypeScript checking.
- Unit tests.
- Production build.
- Dependency security audit.

### React / Next.js
Potential checks:

- Dependency installation.
- Linting.
- Type checking.
- Component and unit tests.
- Production build.
- Relevant security checks.

### Node.js / Express
Potential checks:

- Dependency installation.
- Linting.
- Type checking where applicable.
- Unit and integration tests.
- API tests.
- Production build or packaging.
- Dependency security audit.

### Python / Flask / FastAPI
Potential checks:

- Dependency installation using the project's dependency manager.
- Formatting and linting.
- Type checking where configured.
- Unit tests.
- Integration tests.
- Dependency security audit.
- Packaging or build verification.

### Rust
Potential checks:

- `cargo fmt --check`
- `cargo clippy`
- `cargo test`
- `cargo build`
- Dependency auditing where appropriate.

### Java
Potential checks:

- Maven or Gradle dependency resolution.
- Compilation.
- Unit tests.
- Integration tests.
- Static analysis.
- Packaging.

### Dockerized Projects
Potential checks:

- Dockerfile validation.
- Image build.
- Relevant application tests.
- Container security scanning.
- Image publishing when explicitly configured.

These are examples, not mandatory commands for every project. Inspect the actual repository scripts and tooling before choosing commands.

## 10. GitHub Actions Standards

When using GitHub Actions:

- Store workflow files in `.github/workflows/`.
- Use descriptive workflow and job names.
- Use explicit triggers.
- Set minimum required permissions.
- Prefer maintained and trusted actions.
- Pin actions to full commit SHAs when practical.
- Use supported runtime versions.
- Avoid deprecated actions.
- Separate CI and deployment responsibilities where appropriate.
- Use environments for sensitive deployment targets.
- Use concurrency controls where needed.
- Keep workflow files understandable and maintainable.

Official documentation:

https://docs.github.com/en/actions

Workflow syntax:

https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax

Secrets:

https://docs.github.com/en/actions/how-tos/write-workflows/choose-what-workflows-do/use-secrets

Deployment environments:

https://docs.github.com/en/actions/how-tos/deploy/configure-and-manage-deployments/control-deployments

## 11. Existing Project Integration

When adding CI/CD to an existing project:

1. Inspect the current project structure.
2. Inspect existing scripts and tests.
3. Identify the default branch.
4. Inspect existing workflows and deployment configuration.
5. Identify required environment variables.
6. Identify deployment targets.
7. Create or update the pipeline.
8. Validate the workflow configuration.
9. Run equivalent checks locally when possible.
10. Document configuration and required secrets.

Do not replace an existing working deployment setup without justification.

Do not invent deployment credentials, hosting configuration, or environment values.

If external configuration is required, explain what the user needs to configure.

## 12. CI/CD Documentation

Maintain a project-level section in `ARCHITECTURE.md` or a separate `CI_CD.md` file when the pipeline is sufficiently complex.

Document:

- CI/CD provider.
- Workflow file locations.
- Trigger events.
- Pipeline stages.
- Build and test commands.
- Deployment environments.
- Required secrets by name, never by value.
- Required repository configuration.
- Deployment process.
- Rollback process where available.
- Known limitations.

Update the documentation whenever pipeline behavior changes.

Record significant CI/CD architecture decisions in `DECISIONS.md`.

## 13. Verification Requirements

After creating or modifying a pipeline:

- Validate workflow syntax where tooling is available.
- Verify that referenced scripts and commands exist.
- Verify that runtime and package manager versions are appropriate.
- Verify that lockfiles are used correctly.
- Check workflow permissions.
- Check secret references.
- Check branch and event triggers.
- Run equivalent local commands where possible.
- Execute the workflow when the environment permits.
- Report checks that could not be executed.

Never claim a pipeline is working merely because its YAML file was created.

Distinguish between:

- Configuration created.
- Configuration validated.
- Workflow executed.
- Workflow passed.
- Deployment successfully completed.

These are different levels of verification.

## 14. Mandatory Completion Criteria

For applicable software projects:

- [ ] Existing CI/CD configuration was inspected.
- [ ] An appropriate CI/CD provider was selected.
- [ ] Required validation stages were configured.
- [ ] Relevant tests are executed by the pipeline.
- [ ] Build verification is configured where applicable.
- [ ] Relevant security checks were considered.
- [ ] Secrets are handled securely.
- [ ] Workflow permissions follow least privilege.
- [ ] Deployment is configured only when appropriate and authorized.
- [ ] Workflow configuration was validated where possible.
- [ ] CI/CD documentation was updated.
- [ ] Remaining setup requirements are clearly communicated.

If a pipeline is not appropriate or cannot be configured, explain why and identify what is needed.

## 15. Final Reporting

When implementing CI/CD, report:

### Provider
Which CI/CD provider is configured.

### Workflows
Which workflow files were created or modified.

### Pipeline Stages
Which validation, testing, security, build, and deployment stages exist.

### Triggers
When the workflows execute.

### Required Configuration
List required secret names, variables, permissions, and external setup. Never reveal secret values.

### Verification
State whether the configuration was created, validated, executed, or successfully passed.

### Deployment
Explain whether deployment is configured, manual, or automated.

### Remaining Work
List any configuration or authorization the user must provide.
