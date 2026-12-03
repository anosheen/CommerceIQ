
-- Top 10 product categories by merchandise value
-- Includes only delivered orders

SELECT
    COALESCE(t.product_category_name_english,
             p.product_category_name,
             'Unknown') AS category,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    COUNT(*) AS items_sold,

    ROUND(SUM(oi.price), 2) AS product_value

FROM order_items AS oi

INNER JOIN orders AS o
    ON oi.order_id = o.order_id

LEFT JOIN products AS p
    ON oi.product_id = p.product_id

LEFT JOIN product_category_name_translation AS t
    ON p.product_category_name = t.product_category_name

WHERE o.order_status = 'delivered'

GROUP BY category

ORDER BY product_value DESC

LIMIT 10;

