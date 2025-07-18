CREATE TABLE dinner.dish_to_ingredient(
    dish_guid       UUID    NOT NULL,
    ingredient_guid UUID    NOT NULL,
    quantity        INTEGER NOT NULL,
    quantity_type   VARCHAR NOT NULL REFERENCES dictionaries.quantity_type(name),

    UNIQUE (dish_guid, ingredient_guid)
);

COMMENT ON TABLE dinner.dish_to_ingredient IS 'Table to link ingredient to dishes. 1 dish can have many ingredients and 1 ingredient can be in many dishes';

COMMENT ON COLUMN dinner.dish_to_ingredient.dish_guid       IS 'Dish identifier';
COMMENT ON COLUMN dinner.dish_to_ingredient.ingredient_guid IS 'Ingredient identifier';
COMMENT ON COLUMN dinner.dish_to_ingredient.quantity        IS 'Ingredient quantity';
COMMENT ON COLUMN dinner.dish_to_ingredient.quantity_type   IS 'Ingredient quantity type';
