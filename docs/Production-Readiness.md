# CEMS Production-Readiness

Date: <review-date>
Branch / commit: <reference-after-commit>
Application target: net10.0
Production environment: <sanitized hosting and database endpoint type>
Reviewer: <name or role>

| Configuration or asset | Development source | Production owner or source | Required review |
| --- | --- | --- | --- |
| `ConnectionStrings:DefaultConnection` | User Secrets | Hosting secret store or managed identity | Correct database, encrypted connection, least privilege |
| `SeedAccounts:*` | Development User Secrets | No Development seed credentials deployed | Seeding restricted to Development |
| `ASPNETCORE_ENVIRONMENT` | Launch profile | Hosting configuration | Correct environment and error handling |
| Application time-zone identifier | Application configuration/policy | Host configuration and policy owner | Consistent time interpretation and DST |
| Identity application cookie | Identity configuration | Application/deployment owner | Secure, HttpOnly, lifetime and renewal |
| ASP.NET Core Data Protection key ring | Local developer profile | Protected persistent storage | Survives restarts and is shared between instances |
| Proxy, TLS, ports, SQL network access | Local development host | Infrastructure operator | Trusted proxies, encrypted traffic, restricted SQL access |
