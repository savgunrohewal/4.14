
# Video Script

Hello everyone,

In this project, I secured the CorpFlow database by implementing tenant isolation and role-based access control.

Originally, the schema had no tenant boundaries. Any query without filters could expose data across organisations.

First, I created a tenants table and added tenant_id to all tenant-specific tables such as users, projects, and billing_details.

Next, I secured relationships using foreign keys to ensure records cannot reference data from another tenant.

Then, I identified sensitive fields like salary, SSN, and billing information and documented them inside SECURITY.md.

I implemented three roles:
- Admin
- Manager
- User

Admins can access all tenant data.
Managers can access team data without sensitive financial fields.
Users can only access their own profile and assigned projects.

I also added API response filtering to prevent sensitive fields from being exposed.

Finally, I created composite indexes on tenant_id to improve query performance and ensure all tenant queries remain isolated and efficient.

Thank you.
