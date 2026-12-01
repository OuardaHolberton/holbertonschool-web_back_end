-- Creates a view of the students who need a meeting

-- Students under 80 with no meeting or none for over a month
CREATE VIEW need_meeting AS
SELECT name
FROM students
WHERE score < 80
AND (
    last_meeting IS NULL
    OR last_meeting < DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
);
