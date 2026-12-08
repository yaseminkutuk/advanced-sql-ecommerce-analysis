-- 8. Growth Story for 3 years of the Company
-- Request date: 2015-03-20

-- Business Question 7:
-- We made our 4th product available as a primary product on December 05, 2014 (it was previously only a cross-sell item). 
-- Could you please pull sales data since then, and show how well each product cross-sells from one another?

SELECT
primary_product_id,
COUNT(DISTINCT order_id) AS total_orders,
COUNT(DISTINCT CASE WHEN cross_sell_product_id = 1 THEN order_id ELSE NULL END) AS cross_sell_p1,
COUNT(DISTINCT CASE WHEN cross_sell_product_id = 2 THEN order_id ELSE NULL END) AS cross_sell_p2,
COUNT(DISTINCT CASE WHEN cross_sell_product_id = 3 THEN order_id ELSE NULL END) AS cross_sell_p3,
COUNT(DISTINCT CASE WHEN cross_sell_product_id = 4 THEN order_id ELSE NULL END) AS cross_sell_p4,
COUNT(DISTINCT CASE WHEN cross_sell_product_id = 1 THEN order_id ELSE NULL END)/COUNT(DISTINCT order_id) AS p1_cross_sell_ratet,
COUNT(DISTINCT CASE WHEN cross_sell_product_id = 2 THEN order_id ELSE NULL END)/COUNT(DISTINCT order_id) AS p2_cross_sell_ratet,
COUNT(DISTINCT CASE WHEN cross_sell_product_id = 3 THEN order_id ELSE NULL END) /COUNT(DISTINCT order_id) AS p3_cross_sell_ratet,
COUNT(DISTINCT CASE WHEN cross_sell_product_id = 4 THEN order_id ELSE NULL END) /COUNT(DISTINCT order_id) AS p4_cross_sell_ratet
FROM
(SELECT
primary_products.*,
order_items.product_id AS cross_sell_product_id
FROM primary_products
LEFT JOIN order_items
ON order_items.order_id = primary_products.order_id
AND order_items.is_primary_item = 0
) AS primary_w_cross_sell
GROUP BY primary_product_id;
