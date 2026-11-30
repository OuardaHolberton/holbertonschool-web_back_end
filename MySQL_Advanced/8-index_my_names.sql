-- Creates an index on the first letter of the names

-- Index only the first character of name
CREATE INDEX idx_name_first
ON names (name(1));
