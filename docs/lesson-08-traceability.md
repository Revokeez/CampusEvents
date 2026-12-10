# CEMS Lesson 8 — Working Traceability Evidence

Organizer Oversight and Administrator Workflows

Date: <execution-date>
Branch / commit: <reference-after-commit>
Application / test target: net10.0
Database environment: <sanitized Development endpoint or per-test LocalDB/SQL Server endpoint type>
Automated results: <discovered / executed / passed / failed / skipped>
Manual observations: <browser and date, without secrets>

| SRS reference | Implementation | Check | Result |
| --- | --- | --- | --- |
| UC-006, FR-REG-009–010 | Registration projection, authorized Event lookup, read-only Razor view | Owner, foreign and Organizer+Administrator HTTP cases, manual count | IMPLEMENTED—UNVERIFIED: not executed |
| FR-ADM-001, BR-AUT-003–004 | Three Administrator-protected controller classes | Direct non-admin and anonymous HTTP requests | IMPLEMENTED—UNVERIFIED: not executed |
| FR-ADM-002, UC-007 | Organizer grant/remove commands for existing users | Role membership, fresh session, only Organizer role changes | IMPLEMENTED—UNVERIFIED: not executed |
| FR-ADM-003, UC-008 | All-Event Administrator query and Razor view | Cross-owner/status HTTP and browser, public and Organizer scopes preserved | IMPLEMENTED—UNVERIFIED: not executed |
| FR-ADM-004, FR-EVT-010, UC-008 | Cross-owner cancellation POST with TimeProvider | Eligible/ineligible state, exact start, unchanged owner | IMPLEMENTED—UNVERIFIED: not executed |
| FR-ADM-005–006, BR-CAT-001 | Category forms, controller pre-check, explicit collation, unique index migration | SQL Server migration and duplicate-name tests | IMPLEMENTED—UNVERIFIED: not executed |
| FR-ADM-007, BR-CAT-002 | Confirmation GET, guarded POST, Restrict foreign key | In-use and unused Category deletion | IMPLEMENTED—UNVERIFIED: not executed |
| FR-ACC-006, AC-006–007 | Participant/Organizer protection plus Administrator operations | Cross-role HTTP and ownership matrix | PARTIAL: not executed for Lesson 8 |
| AC-005, AC-009–010 | Database constraints, controlled refusals, new and retained tests | Migration and cumulative suite results | PARTIAL: not executed |

Migration upgrade: <Category collation and unique index inspection, applied target database, existing data comparison>

Open items:

- The migration must be inspected and applied to the target database.
- Authorization must be verified with real HTTP role and anonymous requests.
- Prior access-control evidence must be reconciled before final project-wide status.
- Record observed outcomes for critical business, integrity and access-control cases.

**Evidence context:** Run `dotnet build` and `dotnet test`, record the test results, and compare the manual inspector output with the expected scenarios. Both are necessary to evidence that requirements have been implemented and verified.
