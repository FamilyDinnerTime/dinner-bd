CREATE TABLE dinner.ingredient (
    guid        UUID    PRIMARY KEY      DEFAULT uuid_generate_v4(),
    name        VARCHAR UNIQUE NOT NULL,
    description VARCHAR
);

COMMENT ON TABLE dinner.ingredient IS 'Ingredients table';

COMMENT ON COLUMN dinner.ingredient.guid        IS 'Ingredient unique identifier';
COMMENT ON COLUMN dinner.ingredient.name        IS 'Ingredient unique name';
COMMENT ON COLUMN dinner.ingredient.description IS 'Ingredient description';
