CREATE TABLE social.group_to_user (
    group_id  UUID    NOT NULL,
    user_id   UUID    NOT NULL,
    is_editor BOOLEAN NOT NULL DEFAULT TRUE,

    UNIQUE (group_id, user_id)
);

COMMENT ON TABLE social.group_to_user IS 'Groups to users relation table';

COMMENT ON COLUMN social.group_to_user.group_id  IS 'Group identifier';
COMMENT ON COLUMN social.group_to_user.user_id   IS 'User identifier';
COMMENT ON COLUMN social.group_to_user.is_editor IS 'Is the user allowed to edit contents of the group';
