# Security Review Standards (SEC)

Goal: find and prevent vulnerabilities. Protect sensitive data.
Think about security before, during, and after the code change.
A review does not prove that an app is secure. Report only what you checked.

## SEC-1 Before you build
For security-sensitive work:
1. Find the sensitive data.
2. Find the trust boundaries and entry points.
3. Find the external dependencies.
4. Think about attacks, misuse, and failure.
5. Decide the authentication and authorization needs.
6. Use secure defaults.

Take extra care with: authentication, authorization, user accounts, payments, personal data, APIs, file uploads, database access, external integrations, infrastructure, admin functions.

## SEC-2 Authentication
Check for:
- strong password hashing (use an established algorithm)
- password reset and account recovery security
- session management, token expiry, token validation
- secure cookie settings
- multi-factor authentication where needed
- brute-force protection
- account enumeration
- authentication bypass
- insecure credential storage

Never store plaintext passwords.
Never write your own cryptography when a maintained library exists.

## SEC-3 Authorization
Check that:
- the server enforces authorization on every protected operation
- users access only their own permitted resources
- resource ownership is checked
- admin functions are restricted
- roles and permissions are consistent
- privilege escalation is not possible

Look for: Broken Access Control, IDOR, BOLA, Broken Function Level Authorization, missing authorization checks.

Never depend only on frontend checks.

## SEC-4 Input and injection
Treat all external input as untrusted.
Look for: SQL injection, NoSQL injection, command injection, XSS, path traversal, SSRF, unsafe deserialization, template injection, header injection, weak validation.

Rules:
- Validate input at system boundaries.
- Use parameterized queries.
- Do not build queries or shell commands from raw input.
- Escape output for its context.
- Use established validation libraries.
- Limit input size and format.
- Do not trust frontend validation.

## SEC-5 API security
Check each endpoint for:
- authentication and authorization
- request validation
- rate limiting (where needed)
- resource ownership checks
- mass assignment
- excess data in responses
- unsafe error responses and information leaks
- unsafe CORS
- missing request size limits
- abuse of expensive operations

Return only the data the caller needs.
Do not show stack traces, credentials, tokens, or internal details in production responses.

## SEC-6 Secrets
Look for:
- hardcoded API keys, passwords, private keys, access tokens, database credentials
- secrets committed to Git
- secrets in logs or error messages
- secrets in frontend bundles
- unsafe environment configuration

Rules:
- Use environment variables or a secrets manager.
- Never commit real secrets.
- Never print secrets in logs or reports.
- Do not expose server-only variables to frontend code.
- Redact sensitive data in output.
- If a real credential is exposed, report it **without writing the credential**. Recommend revocation or rotation.

## SEC-7 Data protection and privacy
Review:
- unnecessary collection of personal data
- who can access sensitive data
- data exposed by APIs
- how sensitive data is stored
- data retention
- logging and monitoring
- encryption needs
- secure deletion

Use encryption in transit and protection at rest.
Do not say encryption exists unless the code or config shows it.

## SEC-8 File uploads and files
Check:
- file type validation
- file size limits
- file name sanitization
- path traversal
- unsafe file execution
- storage permissions
- public exposure of private files
- malicious content
- parsing of untrusted files

Do not trust file extensions or client content types alone.
Store files safely. Enforce access control.

## SEC-9 Frontend
Check:
- unsafe HTML rendering and XSS
- unsafe URL handling and redirects
- tokens in insecure storage
- exposed secrets
- sensitive data in browser storage
- wrong authorization assumptions
- unsafe third-party scripts

Use the safe rendering features of the framework.

## SEC-10 Database
Review:
- query construction
- access permissions
- connection configuration
- credential management
- data exposure
- schema constraints
- sensitive data handling
- backup protection

Use least-privilege database credentials.
Do not expose database credentials or internal details to clients.

## SEC-11 Dependencies
Before you add or update a dependency:
- Check that it is needed.
- Prefer maintained, reputable packages.
- Check known vulnerabilities, provenance, and license.
- Avoid extra dependencies.

Run an audit tool that fits the ecosystem (`npm audit`, `pip-audit`, `cargo audit`).
Do not apply automatic fixes blindly. They can cause breaking changes.

## SEC-12 Infrastructure and configuration
Review:
- debug mode and production config
- exposed services and ports
- CORS and TLS
- security headers
- file permissions
- container privileges
- network access and cloud IAM
- logging and monitoring
- deployment secrets

Use least privilege and secure production defaults.

## SEC-13 Review workflow
After each meaningful code change:
1. **Scope:** find the changed files and security-sensitive parts.
2. **Inspect:** read the code paths, config, dependencies, and integrations.
3. **Threats:** think of realistic attacks and their impact.
4. **Test:** run security tests and available static or dependency tools.
5. **Fix:** repair confirmed Critical and High findings where possible.
6. **Verify:** test the fixes. Check for regressions.
7. **Document:** update `SECURITY_REVIEW.md`.

## SEC-14 Severity levels
Base severity on real impact and exploitability, not only on the issue category.

| Level | Meaning |
|---|---|
| CRITICAL | Severe compromise, major data exposure, or system takeover. |
| HIGH | Serious impact, such as unauthorized access to sensitive resources or major privilege escalation. |
| MEDIUM | Real risk, but limited impact or needs extra conditions. |
| LOW | Limited impact, or a defense-in-depth improvement. |
| INFORMATIONAL | Observation or hardening advice. |

## SEC-15 Report format (`SECURITY_REVIEW.md`)
Keep one project-level file named `SECURITY_REVIEW.md`. Use this structure:

```markdown
# Security Review

## 1. Review Summary
- **Date:** YYYY-MM-DD
- **Scope:** features, modules, or files reviewed
- **Overall Status:** PASS / NEEDS ATTENTION / BLOCKED
- **Reviewer:** AI coding agent

## 2. Findings
(For each finding)
- **ID:** SEC-001
- **Severity:** Critical / High / Medium / Low / Informational
- **Title:** short description
- **Affected Files:** paths
- **Description:** what you found
- **Potential Impact:** what can happen
- **Evidence:** code locations or test results (no secrets)
- **Recommended Fix:** how to repair it
- **Status:** Open / Fixed / Accepted Risk / False Positive
- **Verification:** how you checked the fix

## 3. Checks Performed
Manual inspections, tests, and tools you actually ran.

## 4. Checks Not Performed
Checks that were unavailable, out of scope, or not run.

## 5. Unresolved Risks
Remaining concerns and their status.

## 6. Recommended Actions
Prioritized next steps.
```

## SEC-16 Mandatory rules
- Never say an application is completely secure.
- Never say a security tool ran if it did not.
- Never mark an issue Fixed without verification.
- Separate confirmed vulnerabilities from possible concerns.
- Do not write credentials in reports.
- Do not ignore Critical or High findings silently.
- Do not make destructive security changes without approval.
- Do not disable a security control to make a test pass.
- Do not weaken authentication or authorization to avoid a problem.
- Keep existing security protections when you change code.

## SEC-17 Completion criteria
Before you finish security-relevant work, check each item:
- [ ] Changed security-sensitive code was reviewed.
- [ ] Authentication needs were checked.
- [ ] Authorization needs were checked.
- [ ] Input validation was reviewed.
- [ ] Sensitive data handling was reviewed.
- [ ] Relevant tests ran (where available).
- [ ] Available security tools were considered.
- [ ] Findings are documented.
- [ ] Critical and High issues are fixed or clearly reported.
- [ ] `SECURITY_REVIEW.md` shows the review.

PASS means: the checks you ran found no in-scope issue. It does not mean the app has no vulnerabilities.
