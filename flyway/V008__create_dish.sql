CREATE TABLE dinner.dish (
    guid           UUID    PRIMARY KEY DEFAULT uuid_generate_v4(),
    name           VARCHAR NOT NULL,
    description    VARCHAR,
    estimated_time INTEGER,
    created_by     UUID,
    created_at     TIMESTAMP       DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (created_by) REFERENCES auth.users(id)
);

COMMENT ON TABLE dinner.dish IS 'Dishes table';

COMMENT ON COLUMN dinner.dish.guid           IS 'Dish unique identificator';
COMMENT ON COLUMN dinner.dish.name           IS 'Dish name';
COMMENT ON COLUMN dinner.dish.description    IS 'Dish description';
COMMENT ON COLUMN dinner.dish.estimated_time IS 'Dish estimated time for preparation in minutes';
