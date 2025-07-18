CREATE TABLE dictionaries.quantity_type (
    name       VARCHAR   PRIMARY KEY,
    short_name VARCHAR   NOT NULL
);

COMMENT ON TABLE dictionaries.quantity_type IS 'Types of quantity for ingredients';

COMMENT ON COLUMN dictionaries.quantity_type.name       IS 'Quantity type name like "grams"';
COMMENT ON COLUMN dictionaries.quantity_type.short_name IS 'Quantity type short_name like "g"';

-- Insert default values
INSERT INTO dictionaries.quantity_type (name, short_name) VALUES
    ('gram', 'g'),
    ('milliliter', 'ml')
ON CONFLICT (name) DO NOTHING;
