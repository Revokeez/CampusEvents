# CEMS Lesson 5 --- Organizer Event Forms, Validation, and Ownership
Date: <execution-date>
Branch / commit: <reference-after-commit>
Application / test target: net10.0
Database environment: <sanitized Development endpoint or per-test LocalDB/SQL Server endpoint type>
Automated results: <discovered / executed / passed / failed / skipped>
Manual observations: <browser and date, without secrets>

  Requirement /        Implementation / Artifact    Verification / Evidence       Status                     Notes
Reference                                                                                                  
  UC-005,            EventsController.Create,   Create POST/Manage GET;       PARTIAL                  Draft creation
FR-EVT-001–003     EventInputModel,           persisted owner, Draft                                   and
Create.cshtml              status, and created timestamp                            server-assigned
ownership
implemented;
additional UC-005
management
behavior remains
tracked

  FR-EVT-005,        Manage, Manage.cshtml    Unauthorized requests denied; IMPLEMENTED—UNVERIFIED   Owner-scoped
BR-AUT-002                                      owned list excludes foreign                              query and role
Events                                                   restriction

  FR-EVT-004,        EventInputModel, Category  Rejected required/whitespace, PARTIAL                  Field, time,
BR-EVT-001,        lookup, Create/Edit POST     chronology, capacity and                                 capacity, and
BR-EVT-003–004                                  Category inputs; unchanged                               Category
Event rows                                               validation
implemented for
Draft Create/Edit

  FR-EVT-006,        Edit GET/POST with ownership Owned Draft edit persists     PARTIAL                  Owned-Draft Edit
BR-AUT-004         and Draft predicates         approved fields;                                         implemented; the
foreign/Published/Cancelled                              wider FR-EVT-006
GET/POST leave rows unchanged                            lifecycle scope
remains tracked

  NFR-SEC-003,       Antiforgery, guarded         Tokenless POST rejected;      IMPLEMENTED—UNVERIFIED   Cross-feature
NFR-REL-001–002    assignments and save         valid write persists;                                    security and
rejected mutations leave rows                            reliability
unchanged                                                remain continuing
obligations

  NFR-USA-002,       Organizer Razor views and    Keyboard focus, responsive    IMPLEMENTED—UNVERIFIED   Accessible form
NFR-ACC-001–003,   stylesheet                   layouts, labels, error                                   recovery
NFR-COM-002                                     feedback, and retained input
values                                                   
FR-SRH-009,        Inherited catalog, Identity  Search/pagination and         PARTIAL                  Retained catalog
FR-ACC-001–007,    and cumulative test suite    authentication regression                                and account
AC-010                                          outcomes                                                 contracts
Evidence context: Run dotnet build and dotnet test, record the
test results, and compare the manual inspector output with the expected
scenarios. Both are necessary to evidence that requirements have been
implemented and verified.