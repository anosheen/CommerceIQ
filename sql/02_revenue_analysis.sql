SELECT


    ROUND(SUM(price), 2) AS product_revenue,
    ROUND(SUM(freight_value), 2) AS shipping_charges,
    ROUND(SUM(price + freight_value), 2) AS total_order_value
FROM order_items;

SELECT
    COUNT(DISTINCT o.order_id) AS delivered_orders,

    ROUND(SUM(oi.price), 2) AS product_value,

    ROUND(SUM(oi.freight_value), 2) AS freight_value,

    ROUND(
        SUM(oi.price + oi.freight_value),
        2
    ) AS total_value

FROM orders AS o

INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'delivered';

SELECT
    COUNT(DISTINCT o.order_id) AS delivered_orders,

    ROUND(
        SUM(oi.price + oi.freight_value),
        2
    ) AS total_order_value,

    ROUND(
        SUM(oi.price + oi.freight_value)
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value

FROM orders AS o

INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'delivered';
