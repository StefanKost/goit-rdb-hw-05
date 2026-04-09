USE lab3_homework;

WITH temp AS (
    SELECT
        od.order_id,
        od.quantity
    FROM order_details od
    WHERE od.quantity > 10
)
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;