-- Creates an index on the first letter of name and the score

-- Index the first character of name together with score
CREATE INDEX idx_name_first_score
ON names (name(1), score);
