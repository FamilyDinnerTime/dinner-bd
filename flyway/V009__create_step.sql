CREATE TABLE dinner.step (
    guid           UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name           VARCHAR,
    description    VARCHAR NOT NULL,
    estimated_time INTEGER
);

COMMENT ON TABLE dinner.step IS 'Steps table';

COMMENT ON COLUMN dinner.step.guid           IS 'Step unique identifier';
COMMENT ON COLUMN dinner.step.name           IS 'Step name';
COMMENT ON COLUMN dinner.step.description    IS 'Step description';
COMMENT ON COLUMN dinner.step.estimated_time IS 'Step estimated time for preparation in minutes';
