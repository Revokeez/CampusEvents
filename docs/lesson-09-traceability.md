# CEMS Lesson 9 — Working Traceability Evidence

Hardening, Regression Testing, and Release Engineering

Date: <execution-date>
Branch / commit: <reference-after-commit>
Application / test target: net10.0
Database environment: <sanitized Development endpoint or per-test LocalDB/SQL Server endpoint type>
Automated results: <discovered / executed / passed / failed / skipped>
Manual observations: <browser and date, without secrets>

## SRS acceptance matrix

| SRS reference | Implementation | Check | Result |
| --- | --- | --- | --- |
| UC-001, FR-SRH-001–009, AC-001 | Public EventsController, EventSearchViewModel, Index/Details Razor, SQL query | Inherited catalog tests; final filter, 10/25/50, boundary and deployed checks | PARTIAL: not executed in Lesson 9 |
| UC-002, FR-ACC-001–007, AC-002 | Identity controllers, login/registration/Logout, cookie configuration | Inherited Identity HTTP tests; cumulative run and deployed login | PARTIAL: not executed |
| UC-005, FR-EVT-001–011, BR-EVT-001–010, AC-003 | Event forms, owner-scoped actions, lifecycle transitions | Inherited lifecycle tests; local browser scenarios; deployment deferred to Lesson 10 | PARTIAL: not executed |
| UC-003, UC-004, FR-REG-001–008, AC-004 | Registration service/controller, My Registrations | Inherited service/HTTP tests; final refresh and live test | PARTIAL: not executed |
| BR-REG-002–004, BR-EVT-009, BR-CAT-001–002, AC-005 | SQL Server constraints, Registration transaction, Category migration and guard | Existing relational tests; final execution | PARTIAL: not executed |
| UC-006, FR-REG-009–010, AC-006 | Organizer Registration view and authorized Event-first query | Owner, foreign and dual-role HTTP test; final browser checks | PARTIAL: not executed |
| UC-007, UC-008, FR-ADM-001–007, AC-007 | Administrator Events, user-role and Category modules | Existing admin tests; local checks; deployed checks deferred to Lesson 10 | PARTIAL: not executed |
| NFR-REL-001, AC-008 | EF Core persisted state and migration history | Refresh/restart or approved redeploy persistence | PARTIAL: not executed |
| SRS §11, NFR-SEC-005, AC-009 | Controlled form/business/authorization responses; shared Error view/handler | Negative tests and non-Development fault check | PARTIAL: not executed |
| AC-010 | tests/Cems.Tests/ cumulative critical tests | Full test run; discovered case and pass/fail counts | IMPLEMENTED—UNVERIFIED: not executed |
| NFR-SEC-001 | Role and owner guards on protected endpoints | Direct HTTP and browser role/owner tests | IMPLEMENTED—UNVERIFIED: not executed |
| NFR-SEC-002 | ASP.NET Core Identity password handling | Framework/config review and authentication tests | IMPLEMENTED—UNVERIFIED: not executed |
| NFR-SEC-003 | Anti-forgery form/tag-helper validation | Missing-token mutation tests/audit | IMPLEMENTED—UNVERIFIED: not executed |
| NFR-SEC-004 | User secrets, ignored local configuration, host-provided production settings | Repository and deployment secret review | PARTIAL: not executed |
| NFR-PER-001 | Normal public browse/Details routes | Approved dataset up to 500 Events/2,000 Registrations; elapsed measurements | PARTIAL: not executed |
| NFR-PER-002 | Database-composed filtered/paged public query | Query review and SQL/HTTP observation | IMPLEMENTED—UNVERIFIED: not executed |
| NFR-USA-001–004 | Role navigation, validation and operation feedback, confirmation forms | Actor/browser task matrix | PARTIAL: not executed |
| NFR-ACC-001–003 | Semantic Razor labels/headings and paging controls | Markup, keyboard focus and operation checks | PARTIAL: not executed |
| NFR-REL-002–003 | Validation/authorization guards and transactional capacity | SQL/HTTP negative cases and final-seat evidence | PARTIAL: not executed |
| NFR-COM-001–002 | Razor responsive pages and project-owned CSS | Two browsers and mobile/laptop viewport check | PARTIAL: not executed |
| AC-011 | Security, usability, accessibility, reliability and compatibility checks above | Final combined NFR results | PARTIAL: not executed |
| AC-012 | Release artifact and approved deployment | Release handoff: actual CI evidence; live URL, migration, startup and smoke checks | PARTIAL: not executed |
| AC-013 | Root README.md, repository layout and test/database instructions | README readability, commands/path review | IMPLEMENTED—UNVERIFIED: not executed |

State comparison: <saved Event and Registration rows before and after each successful, rejected and competing action>

Open items:

- Reconcile existing observed catalog tests with live browse evidence; do not replace paging with fixed ten rows.
- Use generic invalid-login messages and local return behavior.
- Preserve eligible Edit, Publish, Cancel, Draft delete and time rules.
- Include duplicate, status, start-time and cancellation refusal in the registration checks.
- Record separate forced-contention evidence if performed.
- Dual-role Organizer and Administrator access is an explicit SRS exception.
- Confirm case-insensitive Category uniqueness, role refresh and owner retained.
- Record the database-backed result across refresh or approved restart.
- Separate expected refusals from unexpected exceptions.
- AC-010: actual execution is mandatory; include capacity and authorization-sensitive cases.
- NFR-SEC-001: enforce server role and ownership checks on every protected route.
- NFR-SEC-002: no plaintext password persistence.
- NFR-SEC-003: check all applicable state-changing forms.
- NFR-SEC-004: no credential values in source control or evidence.
- NFR-PER-001: approximately two seconds under the specified single-user conditions.
- NFR-PER-002: page size 10/25/50, with filtering before materialization.
- NFR-USA / NFR-ACC: observe actual usability, clear feedback, public page state and keyboard pagination.
- NFR-REL-002–003: rejected changes must be atomic and the count must not exceed capacity.
- NFR-COM: record browser versions and viewport widths.
- AC-011: mark met only after the corresponding quality checks have been observed.
- AC-012: complete deployed verification in Lesson 10.
- AC-013: validate actual prerequisites, TargetFramework and setup steps.

## Operational control and release-decision record

Keep these controls adjacent to, but distinct from, the SRS acceptance matrix.

| Control | Owner | Artifact or host evidence | Status | Next action |
| --- | --- | --- | --- | --- |
| OPS-ACCOUNT — abuse prevention and Identity policy | Application maintainer | HTTP 429, allowed/recovered requests, lockout settings | NOT VERIFIED | Confirm policy budget and tests |
| OPS-HTTP-LOG — metadata-only request diagnostics | Application/host operator | GET/429/500 log and redaction evidence; approved log category/sink/retention | NOT VERIFIED | Verify logged fields and decide host access/retention |
| OPS-PRIV — SQL and privileged identity separation | Deployment/DB/security owner | Runtime/migrator/DBA matrix and scoped permission check | NOT VERIFIED | Obtain principal approval |
| OPS-SECRETS — secret, session and proxy protection | Host operator | Secret/key custodian, cookie/TLS/proxy review | NOT VERIFIED | Inspect host configuration |
| OPS-DATA — data inventory and security events | Data/privacy owner | Roster exposure map and negative redaction test | NOT VERIFIED | Set retention/access decision |
| OPS-SUPPLY — advisory and artifact audit | Release maintainer | NuGet report, commit, SHA-256 digest | NOT VERIFIED | Review findings |
| OPS-RECOVERY — backup, SOP, runbook and playbook | DBA/operations/security owner | Restore rehearsal or tabletop; document references | NOT VERIFIED | Approve RPO/RTO and response owners |

For the Release handoff, record which controls you verified and which remain pending or blocked. Do not mark a host-dependent control as verified using local evidence alone. Resolve essential deployment controls and obtain any required exception approval before deployment in Lesson 10.

**Evidence context:** Run `dotnet build` and `dotnet test`, record the test results, and compare the manual inspector output with the expected scenarios. Both are necessary to evidence that requirements have been implemented and verified.
