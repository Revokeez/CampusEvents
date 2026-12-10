# CEMS Lesson 4 — Working Traceability Evidence

Date: <execution-date>
Branch / commit: <reference-after-commit>
Application / test target: net10.0
Database environment: <sanitized Development endpoint or per-test LocalDB/SQL Server endpoint type>
Automated results: <discovered / executed / passed / failed / skipped>
Manual observations: <browser and date, without secrets>

| SRS reference | Implementation | Check | Result |
| --- | --- | --- | --- |
| UC-002, FR-ACC-001–002 | Register action and Identity store | Registration and duplicate email | Record result |
| FR-ACC-003–004 | Login and SignInManager | Valid and invalid credentials | Record result |
| FR-ACC-005, NFR-SEC-003 | Logout POST | Logout and CSRF protection | Record result |
| FR-ACC-006, BR-AUT-001, BR-AUT-004 | Protected endpoints | Anonymous and role access | Record result |
| FR-ACC-007 | Local return URL processing | Local and external return URL | Record result |
| NFR-SEC-001–002 | Identity configuration and roles | Migration and protected access | Record result |
| NFR-SEC-004–005 | Secrets and safe error responses | Source review and UI errors | Record result |
| AC-002, AC-010 | Account and regression suites | HTTP, database and browser checks | Record result |

Migration upgrade: <user key and Event foreign-key comparison>
