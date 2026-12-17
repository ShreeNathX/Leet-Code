# Write your MySQL query statement below
WITH emp_data AS (
    SELECT
        E.name,
        B.bonus
    FROM employee E
    LEFT JOIN bonus B
    ON E.empid = B.empid
)

SELECT *
FROM emp_data
WHERE bonus < 1000 OR bonus IS NULL;