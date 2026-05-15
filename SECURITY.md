
# SECURITY.md

## Sensitive Fields

| Field | Reason |
|---|---|
| salary | Financial employee information |
| ssn | Personally identifiable information |
| billing_card_last4 | Payment-related information |
| bank_account | Banking information |

## RBAC Rules

### Admin
- Full tenant access
- Can view all sensitive fields

### Manager
- Can view team members and projects
- Cannot access financial or billing fields

### User
- Can only view own profile and assigned projects

## Tenant Isolation

All tenant-specific tables include:
- tenant_id NOT NULL
- Foreign key references
- Composite indexes

## Cross-Tenant Protection

Queries now require tenant_id filtering.

Example:
```sql
SELECT * FROM projects
WHERE tenant_id = $1;
```

Composite foreign key relationships prevent cross-tenant references.
