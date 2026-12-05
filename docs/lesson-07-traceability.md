# CEMS Lesson 7 — Working Traceability Evidence

Participant Registration, Capacity, and Reliability

Date: <execution-date>
Branch / commit: <reference-after-commit>
Application / test target: net10.0
Database environment: <sanitized Development endpoint or per-test LocalDB/SQL Server endpoint type>
Automated results: <discovered / executed / passed / failed / skipped>
Manual observations: <browser and date, without secrets>

| SRS reference | Implementation | Check | Result |
| --- | --- | --- | --- |
| UC-003, FR-REG-001–005, BR-REG-001–004 | Registration, RegistrationService, protected Register POST, SQL Server indexes/transaction | Relational outcomes, successful and rejected POSTs, SQL rows, final-seat claim | IMPLEMENTED—UNVERIFIED: not executed |
| UC-004, FR-REG-006–008, BR-REG-005–006 | Mine, owner-scoped Cancel, derived counts | HTTP ownership, browser/SQL cancellation, exact start, Cancelled Event | IMPLEMENTED—UNVERIFIED: not executed |
| FR-SRH-004, FR-SRH-008 | Details view model, persisted counts, Cancelled visibility | Direct and HTTP Details, manual UI, unchanged Catalog predicates and 10/25/50 paging | IMPLEMENTED—UNVERIFIED: not executed |
| FR-EVT-011, BR-EVT-008 | Transactional Draft Delete POST with Registration check | HTTP anomalous Draft, ownership and Draft status guard | IMPLEMENTED—UNVERIFIED: not executed |
| FR-EVT-004, FR-EVT-006, BR-EVT-009 | Owned Edit transaction with Registration count floor | Capacity floor, ordered and competing Register/Edit, inherited Edit behavior | IMPLEMENTED—UNVERIFIED: not executed |
| NFR-REL-001–003, AC-005, AC-009 | SQL Server persistence, constraints, coordinated writers, controlled rejections | Successful, rejected and competing writes against the persisted invariant | PARTIAL: not executed |
| AC-004 | Participant Register, Mine, Cancel | End-to-end browser and database scenarios | IMPLEMENTED—UNVERIFIED: not executed |
| AC-010 | Existing test suite plus registration tests | Full suite and independent discovery output, critical behavior and authorization cases | PARTIAL: not executed |
| FR-ACC-006 | Participant/Organizer authorization | Prior tests plus new role and ownership scenarios | PARTIAL: new slice not executed |

State comparison: <saved Event and Registration rows before and after each successful, rejected and competing action>

Open items:

- Capacity and final-seat claims require observed relational evidence.
- Registration flow (AC-004) requires real end-to-end evidence.
- FR-ACC-006: current scope covers Participant and Organizer; full acceptance includes Administrator.
- Record each executed test or manual scenario with its environment and observed result.

**Evidence context:** Run `dotnet build` and `dotnet test`, record the test results, and compare the manual inspector output with the expected scenarios. Both are necessary to evidence that requirements have been implemented and verified.
