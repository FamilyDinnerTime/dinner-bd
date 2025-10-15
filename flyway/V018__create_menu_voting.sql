CREATE TABLE social.menu_voting (
    guid        UUID        PRIMARY KEY DEFAULT uuid_generate_v4(),
    name        VARCHAR     NOT NULL,
    created_by  UUID        NOT NULL    REFERENCES auth.users(id),
    created_at  TIMESTAMPTZ NOT NULL    DEFAULT now()
);

COMMENT ON TABLE social.menu_voting IS 'Votings for menus table';

COMMENT ON COLUMN social.menu_voting.guid IS 'Voting unique identifier';
COMMENT ON COLUMN social.menu_voting.name IS 'Voting name';
COMMENT ON COLUMN social.menu_voting.created_by IS 'User ID of this voting creator';
COMMENT ON COLUMN social.menu_voting.created_at IS 'When was this voting created';
