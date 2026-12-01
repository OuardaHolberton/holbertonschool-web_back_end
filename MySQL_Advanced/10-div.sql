-- Creates a function SafeDiv that divides two integers
-- and returns 0 if the divisor is 0

-- Change the delimiter to define the function body
DELIMITER $$

-- Return a / b, or 0 if b equals 0
CREATE FUNCTION SafeDiv(a INT, b INT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    IF b = 0 THEN
        RETURN 0;
    END IF;
    RETURN a / b;
END$$

-- Restore the default delimiter
DELIMITER ;
