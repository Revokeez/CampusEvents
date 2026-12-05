# CEMS Lesson 6 — Working Traceability Evidence

Date: <execution-date>
Branch / commit: <reference-after-commit>
Application / test target: net10.0
Database environment: <sanitized Development endpoint or per-test LocalDB/SQL Server endpoint type>
Automated results: <discovered / executed / passed / failed / skipped>
Manual observations: <browser and date, without secrets>

| SRS reference | Implementation | Check | Result |
| --- | --- | --- | --- |
| UC-005, FR-EVT-007, BR-EVT-002 | Publish POST, Manage form and injected clock | Success, wrong status, exact/past start, own/foreign ID | IMPLEMENTED—UNVERIFIED: record result |
| FR-EVT-008, BR-EVT-005, FR-SRH-001–002, FR-SRH-009 | Index search, category and paging query | Search, filter and page size before/after Publish and Cancel | IMPLEMENTED—UNVERIFIED: record result |
| FR-EVT-009, BR-EVT-006 | Cancel POST and Manage form | Success, repeat request, exact/past start, ownership | IMPLEMENTED—UNVERIFIED: record result |
| FR-EVT-010, FR-SRH-008, BR-EVT-007 | Persisted Cancelled state and Details visibility | Direct link and notice, catalog exclusion, republish refusal, Draft 404 | IMPLEMENTED—UNVERIFIED: record result |
| FR-EVT-011, BR-EVT-008 | Delete confirmation GET and guarded DeleteConfirmed POST | GET makes no change, valid Draft delete, wrong state, foreign ID | PARTIAL: record result |
| FR-EVT-004, FR-EVT-006, BR-EVT-009–010 | Draft/Published Edit with input and Category validation | Valid update, forged fields, invalid Category, Cancelled Edit | PARTIAL: record result |
| FR-EVT-005, FR-ACC-006, BR-AUT-001–002, BR-AUT-004 | Owned Manage and per-action role/ownership checks | HTTP authentication, ownership and direct POST | PARTIAL: record result |
| NFR-SEC-001, NFR-SEC-003 | Role and owner guards, POST antiforgery | Missing token, anonymous, non-Organizer, forged ID | IMPLEMENTED—UNVERIFIED: record result |
| NFR-USA-003–004, NFR-ACC-001–003 | Confirmation View, messages, semantic controls and CSS | Keyboard, focus, viewport, accessibility and feedback | IMPLEMENTED—UNVERIFIED: record result |
| NFR-REL-001–002, AC-003, AC-005, AC-009–010 | Guarded mutations, Event persistence and test suite | Test output, SQL row comparison, browser checks | PARTIAL: record result |

State comparison: <saved Event rows before and after each successful and refused action>

Open items:

- FR-EVT-011: Delete still requires a current-Registration count check.
- FR-EVT-004 / FR-EVT-006: Edit still requires an authoritative current-Registration count and capacity floor.
- Access control: only Organizer endpoints are covered; Participant and Administrator endpoints remain.
- Acceptance: registration and capacity coverage remains.
