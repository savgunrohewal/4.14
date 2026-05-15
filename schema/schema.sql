
CREATE TABLE tenants (
    tenant_id SERIAL PRIMARY KEY,
    tenant_name TEXT NOT NULL
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    role TEXT NOT NULL,
    salary NUMERIC,
    ssn TEXT,
    bank_account TEXT,
    FOREIGN KEY (tenant_id)
        REFERENCES tenants(tenant_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL,
    project_name TEXT NOT NULL,
    owner_user_id INT NOT NULL,

    FOREIGN KEY (tenant_id)
        REFERENCES tenants(tenant_id),

    FOREIGN KEY (owner_user_id)
        REFERENCES users(user_id)
);

CREATE TABLE billing_details (
    billing_id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL,
    billing_card_last4 TEXT,
    amount NUMERIC,

    FOREIGN KEY (tenant_id)
        REFERENCES tenants(tenant_id)
);

CREATE INDEX idx_users_tenant
ON users(tenant_id, user_id);

CREATE INDEX idx_projects_tenant
ON projects(tenant_id, project_id);

CREATE INDEX idx_billing_tenant
ON billing_details(tenant_id, billing_id);
