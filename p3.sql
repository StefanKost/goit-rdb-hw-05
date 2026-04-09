USE lab3_homework;

SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM (
    SELECT
        od.order_id,
        od.quantity
    FROM order_details od
    WHERE od.quantity > 10
) AS temp_details
GROUP BY order_id;