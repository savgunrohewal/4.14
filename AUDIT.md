
# Pre-Refactor Audit

## Problems Identified

1. The `users` table had no `tenant_id` column.
   - Risk: Queries without tenant filters exposed all users across organisations.

2. The `projects` table had no tenant isolation.
   - Risk: Cross-tenant project visibility.

3. `billing_details` lacked tenant boundaries.
   - Risk: Financial data leakage.

4. Sensitive fields were exposed in API responses.
   - Fields affected:
     - salary
     - ssn
     - billing_card_last4
     - bank_account

5. No RBAC implementation existed.
   - Any authenticated user could access sensitive data.

6. No indexes on tenant queries.
   - Risk: Slow queries and accidental full-table scans.

7. Foreign keys allowed potential cross-tenant relationships.
   - Example: Project from Tenant A referencing User from Tenant B.
