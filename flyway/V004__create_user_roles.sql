-- User roles junction table
CREATE TABLE IF NOT EXISTS auth.user_roles (
    user_id    UUID      NOT NULL,
    role_id    UUID      NOT NULL,
    created_at TIMESTAMP           DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES auth.roles(id) ON DELETE CASCADE
);

COMMENT ON TABLE auth.user_roles IS 'User roles junction table';

COMMENT ON COLUMN auth.user_roles.user_id    IS 'User identifier of whom was the role given to';
COMMENT ON COLUMN auth.user_roles.role_id    IS 'Identifier of the role that was given to user';
COMMENT ON COLUMN auth.user_roles.created_at IS 'When was the role given to user';
