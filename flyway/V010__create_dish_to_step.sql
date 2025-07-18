CREATE TABLE dinner.dish_to_step (
    dish_guid   UUID    NOT NULL,
    step_guid   UUID    NOT NULL,
    step_number INTEGER NOT NULL,

    UNIQUE (dish_guid, step_guid, step_number)
);

COMMENT ON TABLE dinner.dish_to_step IS 'Table to link steps to dishes. 1 dish can have many steps and 1 step can be in many dishes and repeated in 1 dish';

COMMENT ON COLUMN dinner.dish_to_step.dish_guid   IS 'Dish identifier to know which dish to link the step';
COMMENT ON COLUMN dinner.dish_to_step.step_guid   IS 'Step identifier to know which step to link';
COMMENT ON COLUMN dinner.dish_to_step.step_number IS 'Step number to know what position is this step in the dish recipe';
