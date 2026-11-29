
# Security Review Standards

This document defines the secure engineering practices and security review process that coding agents must follow.

The objective is to reduce vulnerabilities, protect sensitive information, and produce software that follows secure development practices.

Security must be considered before, during, and after implementation.

A security review does not guarantee that an application is completely secure. Agents must report what was actually inspected and verified.

## 1. Security-First Development

Before implementing security-sensitive functionality:

- Identify sensitive data handled by the feature.
- Identify trust boundaries.
- Identify exposed entry points.
- Identify external dependencies.
- Consider possible attack scenarios.
- Determine authentication and authorization requirements.
- Consider abuse, misuse, and failure scenarios.
- Apply secure defaults.

Pay particular attention to:

- Authentication.
- Authorization.
- User accounts.
- Payments.
- Personal information.
- APIs.
- File uploads.
- Database access.
- External integrations.
- Infrastructure.
- Administrative functionality.

## 2. Authentication Security

Inspect authentication mechanisms for:

- Secure password hashing using established password-hashing algorithms.
- Password reset security.
- Account recovery security.
- Session management.
- Token expiration.
- Token validation.
- Secure cookie configuration.
- Multi-factor authentication where required.
- Brute-force protection.
- Account enumeration.
- Authentication bypass.
- Insecure credential storage.

Never store plaintext passwords.

Never implement custom cryptographic algorithms when established, maintained libraries are available.

## 3. Authorization and Access Control

Verify that:

- Every protected operation enforces authorization on the server.
- Users can access only resources they are permitted to access.
- Resource ownership is verified.
- Administrative functionality is restricted.
- Roles and permissions are enforced consistently.
- Privilege escalation is prevented.
- Sensitive operations require appropriate authorization.

Inspect for:

- Broken Access Control.
- Insecure Direct Object References (IDOR).
- Broken Object Level Authorization (BOLA).
- Broken Function Level Authorization.
- Privilege escalation.
- Missing authorization checks.

Never rely solely on frontend checks to protect backend resources.

## 4. Input Validation and Injection

Treat external input as untrusted.

Inspect for:

- SQL injection.
- NoSQL injection.
- Command injection.
- Cross-Site Scripting (XSS).
- Path traversal.
- Server-Side Request Forgery (SSRF).
- Unsafe deserialization.
- Template injection.
- Header injection.
- Improper validation.

Requirements:

- Validate input at appropriate system boundaries.
- Use parameterized database queries.
- Avoid unsafe dynamic query construction.
- Avoid unsafe shell command execution.
- Escape output appropriately for its context.
- Use established validation libraries where appropriate.
- Enforce reasonable input size and format constraints.

Do not assume frontend validation is sufficient.

## 5. API Security

Review API endpoints for:

- Authentication enforcement.
- Authorization enforcement.
- Request validation.
- Rate limiting where appropriate.
- Resource ownership checks.
- Mass assignment.
- Excessive data exposure.
- Insecure error responses.
- Unnecessary information disclosure.
- Unsafe CORS configuration.
- Missing request size limits.
- Abuse of expensive operations.

Check that APIs return only the information required by the caller.

Do not expose internal stack traces, credentials, tokens, or sensitive implementation details in production responses.

## 6. Secrets and Sensitive Data

Inspect for:

- Hardcoded API keys.
- Hardcoded passwords.
- Private keys.
- Access tokens.
- Database credentials.
- Secrets committed to Git.
- Sensitive values in logs.
- Sensitive values in error messages.
- Secrets exposed in frontend bundles.
- Unsafe environment configuration.

Requirements:

- Use appropriate environment variables or secret-management systems.
- Never commit real secrets.
- Never print secrets in logs or reports.
- Avoid exposing server-only environment variables to frontend code.
- Redact sensitive information from diagnostic output.
- Follow the project's secret rotation procedures when exposure is discovered.

If a real credential is exposed, report it without reproducing the credential and recommend revocation or rotation.

## 7. Data Protection and Privacy

Review:

- Collection of unnecessary personal information.
- Access to sensitive data.
- Data exposure through APIs.
- Storage of sensitive information.
- Data retention.
- Logging and monitoring.
- Encryption requirements.
- Secure deletion requirements where applicable.

Use encryption in transit and appropriate protection at rest.

Do not claim encryption is implemented unless the actual configuration or code supports that claim.

## 8. File Upload and File Handling Security

Inspect file handling for:

- File type validation.
- File size restrictions.
- Filename sanitization.
- Path traversal.
- Unsafe file execution.
- Storage permissions.
- Public exposure of private files.
- Malicious file content.
- Untrusted file parsing.

Do not trust file extensions or client-provided content types alone.

Store uploaded files safely and enforce appropriate access controls.

## 9. Frontend Security

Inspect frontend code for:

- Unsafe HTML rendering.
- XSS.
- Unsafe URL handling.
- Sensitive tokens stored in insecure locations.
- Exposed secrets.
- Insecure redirects.
- Inadequate authorization assumptions.
- Sensitive information in browser storage.
- Unsafe third-party scripts.

Use safe rendering practices and established security mechanisms provided by the framework.

## 10. Database Security

Review:

- Query construction.
- Database access permissions.
- Connection configuration.
- Credential management.
- Data exposure.
- Access control.
- Schema constraints.
- Sensitive data handling.
- Backup protection.

Use least-privilege database credentials.

Do not expose database credentials or internal database details to clients.

## 11. Dependencies and Supply Chain

Before introducing or updating dependencies:

- Check whether the dependency is necessary.
- Prefer maintained and reputable packages.
- Consider known vulnerabilities.
- Consider package provenance and licensing.
- Avoid unnecessary dependencies.
- Review dependency permissions and behavior where relevant.

Use available dependency auditing tools when appropriate.

Examples include:

- `npm audit`
- `pip-audit`
- `cargo audit`
- Language-specific security scanners.

Only run tools appropriate to the project's ecosystem.

Do not blindly apply automated dependency fixes that could introduce breaking changes.

## 12. Infrastructure and Configuration

Review:

- Debug mode.
- Production configuration.
- Exposed services and ports.
- CORS policies.
- TLS configuration.
- Security headers.
- File permissions.
- Container privileges.
- Network access.
- Cloud IAM permissions.
- Logging and monitoring.
- Deployment secrets.

Prefer least privilege and secure production defaults.

## 13. Security Review Workflow

After meaningful code changes:

### Step 1: Identify Scope
Identify changed files and security-sensitive functionality.

### Step 2: Inspect
Review relevant code paths, configurations, dependencies, and integrations.

### Step 3: Identify Threats
Consider realistic attack scenarios and potential impact.

### Step 4: Test
Run relevant security tests and available static or dependency analysis tools.

### Step 5: Remediate
Fix confirmed critical and high-severity findings where possible.

### Step 6: Verify
Retest fixes and check for regressions.

### Step 7: Document
Update the project's `SECURITY_REVIEW.md` when a meaningful review or security-relevant change occurs.

## 14. Finding Severity

Use the following severity levels:

### CRITICAL
A vulnerability that can cause severe compromise, major data exposure, or significant system takeover.

### HIGH
A vulnerability with serious security impact, such as unauthorized access to sensitive resources or significant privilege escalation.

### MEDIUM
A weakness that creates meaningful security risk but has more limited impact or requires additional conditions.

### LOW
A limited-impact weakness or defense-in-depth improvement.

### INFORMATIONAL
A security observation, hardening recommendation, or item requiring awareness.

Severity must be based on realistic impact and exploitability, not merely the category of the issue.

## 15. Security Review Report

Maintain a project-level file:

`SECURITY_REVIEW.md`

Use the following format:

# Security Review

## 1. Review Summary

- **Date:** YYYY-MM-DD
- **Scope:** Features, modules, or files reviewed
- **Overall Status:** PASS / NEEDS ATTENTION / BLOCKED
- **Reviewer:** AI coding agent

## 2. Findings

For every finding, document:

- **ID:** SEC-001
- **Severity:** Critical / High / Medium / Low / Informational
- **Title:** Short description
- **Affected Files:** Relevant paths
- **Description:** What was discovered
- **Potential Impact:** What could happen
- **Evidence:** Relevant code locations or test results, without exposing secrets
- **Recommended Fix:** How to remediate it
- **Status:** Open / Fixed / Accepted Risk / False Positive
- **Verification:** How the fix was checked

## 3. Checks Performed

List the actual manual inspections, tests, and tools executed.

## 4. Checks Not Performed

List checks that were unavailable, out of scope, or not executed.

## 5. Unresolved Risks

List remaining security concerns and their status.

## 6. Recommended Actions

List prioritized next steps.

## 16. Mandatory Security Rules

- Never claim that an application is completely secure.
- Never claim a security tool was executed when it was not.
- Never mark an issue as fixed without verification.
- Distinguish confirmed vulnerabilities from potential concerns.
- Do not expose credentials in reports.
- Do not silently ignore critical or high-severity findings.
- Do not make destructive security changes without appropriate authorization.
- Do not disable security controls simply to make tests pass.
- Do not weaken authentication or authorization to bypass implementation problems.
- Preserve existing security protections when modifying code.

## 17. Completion Criteria

Before completing security-relevant work:

- [ ] Changed security-sensitive code has been reviewed.
- [ ] Authentication requirements have been checked.
- [ ] Authorization requirements have been checked.
- [ ] Input validation has been reviewed.
- [ ] Sensitive data handling has been reviewed.
- [ ] Relevant tests have been executed where available.
- [ ] Available security tools have been considered.
- [ ] Findings have been documented.
- [ ] Critical and high-severity issues have been addressed or explicitly reported.
- [ ] `SECURITY_REVIEW.md` reflects the review.

A review marked PASS means no in-scope issues were identified by the checks actually performed. It does not mean that the application is vulnerability-free.
