-- Creates a procedure that computes a student's average score

-- Change the delimiter to define the procedure body
DELIMITER $$

-- Compute the average and store it for the student
CREATE PROCEDURE ComputeAverageScoreForUser(IN user_id INT)
BEGIN
    -- Update average_score with the mean of the corrections
    UPDATE users
    SET average_score = (
        SELECT AVG(score)
        FROM corrections
        WHERE corrections.user_id = user_id
    )
    WHERE id = user_id;
END$$

-- Restore the default delimiter
DELIMITER ;
