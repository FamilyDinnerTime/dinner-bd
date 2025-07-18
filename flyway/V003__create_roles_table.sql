-- Roles table
CREATE TABLE IF NOT EXISTS auth.roles (
    id          UUID        PRIMARY KEY      DEFAULT uuid_generate_v4(),
    name        VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(255),
    created_at  TIMESTAMP                    DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE auth.roles IS 'Roles table';

COMMENT ON COLUMN auth.roles.id          IS 'Role unique identifier';
COMMENT ON COLUMN auth.roles.name        IS 'Role name';
COMMENT ON COLUMN auth.roles.description IS 'Role description';
COMMENT ON COLUMN auth.roles.created_at  IS 'When was role created';

-- Insert default roles
INSERT INTO auth.roles (name, description) VALUES
    ('ROLE_USER', 'Regular user with basic permissions'),
    ('ROLE_ADMIN', 'Administrator with full permissions')
ON CONFLICT (name) DO NOTHING;
