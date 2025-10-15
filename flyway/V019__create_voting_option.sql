CREATE TABLE social.voting_option (
    guid    UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    menu_id UUID NOT NULL,
    dish_id UUID NOT NULL,

    UNIQUE (menu_id, dish_id)
);

COMMENT ON TABLE social.voting_option IS 'Dish options for voting';

COMMENT ON COLUMN social.voting_option.guid    IS 'Option unique identifier';
COMMENT ON COLUMN social.voting_option.dish_id IS 'Dish identifier';
COMMENT ON COLUMN social.voting_option.menu_id IS 'Menu identifier';
