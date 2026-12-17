# Write your MySQL query statement below
WITH emp_data AS (
    SELECT
        P.product_name,
        S.year,
        S.price
    FROM sales S
    JOIN product P
    ON S.product_id = P.product_id
)

SELECT *
FROM emp_data;