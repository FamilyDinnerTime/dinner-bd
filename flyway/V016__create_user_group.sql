CREATE TABLE social.user_group (
    guid        UUID        PRIMARY KEY DEFAULT uuid_generate_v4(),
    name        VARCHAR     NOT NULL,
    description VARCHAR,
    created_by  UUID        NOT NULL    REFERENCES auth.users(id),
    created_at  TIMESTAMPTZ NOT NULL    DEFAULT now()
);

COMMENT ON TABLE social.user_group IS 'User groups table';

COMMENT ON COLUMN social.user_group.guid        IS 'Unique identifier of group';
COMMENT ON COLUMN social.user_group.name        IS 'Group name';
COMMENT ON COLUMN social.user_group.description IS 'Group description';
COMMENT ON COLUMN social.user_group.created_by  IS 'User id of group creator';
COMMENT ON COLUMN social.user_group.created_at  IS 'When was the group created';
