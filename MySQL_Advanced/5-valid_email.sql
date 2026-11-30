-- Creates a trigger that resets valid_email when the email changes

-- Change the delimiter to define the trigger body
DELIMITER $$

-- Set valid_email to 0 only if the new email is different
CREATE TRIGGER reset_valid_email
BEFORE UPDATE ON users
FOR EACH ROW
BEGIN
    IF OLD.email != NEW.email THEN
        SET NEW.valid_email = 0;
    END IF;
END$$

-- Restore the default delimiter
DELIMITER ;
