# Write your MySQL query statement below
WITH emp_data AS (
    SELECT
        EU.unique_id,
        E.name
    FROM employees E
    LEFT JOIN employeeUNI EU
    ON E.id = EU.id
)

SELECT *
FROM emp_data;