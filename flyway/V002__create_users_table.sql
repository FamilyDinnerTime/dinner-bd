-- Users table
CREATE TABLE IF NOT EXISTS auth.users (
    id         UUID         PRIMARY KEY           DEFAULT uuid_generate_v4(),
    username   VARCHAR(50)  UNIQUE      NOT NULL,
    email      VARCHAR(100) UNIQUE      NOT NULL,
    password   VARCHAR(255)             NOT NULL,
    first_name VARCHAR(50),
    last_name  VARCHAR(50),
    enabled    BOOLEAN                            DEFAULT true,
    created_at TIMESTAMP                          DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP                          DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE auth.users IS 'Users table';

COMMENT ON COLUMN auth.users.id         IS 'User unique identifier';
COMMENT ON COLUMN auth.users.username   IS 'Username';
COMMENT ON COLUMN auth.users.email      IS 'User email';
COMMENT ON COLUMN auth.users.password   IS 'User password (hashed)';
COMMENT ON COLUMN auth.users.first_name IS 'Users` first name';
COMMENT ON COLUMN auth.users.last_name  IS 'Users` last name';
COMMENT ON COLUMN auth.users.enabled    IS 'Is user enabled';
COMMENT ON COLUMN auth.users.created_at IS 'When was user created';
COMMENT ON COLUMN auth.users.updated_at IS 'When was user info updated';
