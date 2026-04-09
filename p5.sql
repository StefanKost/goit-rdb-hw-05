USE lab3_homework;

DROP FUNCTION IF EXISTS divide;

DELIMITER //

CREATE FUNCTION divide(a FLOAT, b FLOAT)
    RETURNS FLOAT
    DETERMINISTIC
BEGIN
RETURN a / b;
END //

DELIMITER ;

SELECT
    id,
    order_id,
    product_id,
    quantity,
    divide(quantity, 5) AS divided_qty
FROM order_details;