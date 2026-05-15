
# CorpFlow Secure Refactor

This project secures the original CorpFlow SaaS workforce management API by implementing:

- Multi-tenant isolation
- Role-based access control (RBAC)
- Secure API response filtering
- Composite indexes for tenant queries
- Sensitive field protection

## Features

- `tenant_id` isolation across all tenant-specific tables
- Foreign key enforcement
- Secure API filtering by role
- Indexed tenant queries
- AUDIT.md and SECURITY.md documentation included

## Roles

- Admin
- Manager
- User

## Live Deployment

Example:
https://corpflow-secure-demo.onrender.com
