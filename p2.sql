USE lab3_homework;

SELECT
    od.id,
    od.order_id,
    od.product_id,
    od.quantity
FROM order_details od
WHERE od.order_id IN (
    SELECT o.id
    FROM orders o
    WHERE o.shipper_id = 3
);