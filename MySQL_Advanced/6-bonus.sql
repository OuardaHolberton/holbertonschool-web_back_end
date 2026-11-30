-- Creates a procedure AddBonus that adds a correction for a student

-- Change the delimiter to define the procedure body
DELIMITER $$

-- Create the project if needed, then add the correction
CREATE PROCEDURE AddBonus(
    IN user_id INT,
    IN project_name VARCHAR(255),
    IN score INT
)
BEGIN
    -- Insert the project only if it does not exist
    IF NOT EXISTS (SELECT id FROM projects WHERE name = project_name) THEN
        INSERT INTO projects (name) VALUES (project_name);
    END IF;

    -- Add the correction with the project's id
    INSERT INTO corrections (user_id, project_id, score)
    VALUES (
        user_id,
        (SELECT id FROM projects WHERE name = project_name LIMIT 1),
        score
    );
END$$

-- Restore the default delimiter
DELIMITER ;
