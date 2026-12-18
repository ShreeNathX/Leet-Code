# Write your MySQL query statement below
WITH stud AS (
    SELECT
        S.student_id,
        S.student_name,
        Su.subject_name,
        COUNT(E.student_id) AS attended_exams
    FROM students S
    CROSS JOIN subjects Su
    LEFT JOIN examinations E
    ON S.student_id = E.student_id
    AND E.subject_name = Su.subject_name

    GROUP BY
        S.student_id,
        S.student_name,
        Su.subject_name
)

SELECT *
FROM stud
ORDER BY student_id, subject_name;