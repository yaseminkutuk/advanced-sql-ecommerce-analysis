-- 8. Growth Story for 3 years of the Company
-- Request date: 2015-03-20

-- Business Question 6:
-- Let's dive deeper into the impact of introducing new products. Please pull monthly sessions to the /products page, 
-- and show how the % of those sessions clicking through another page has changed over time, 
-- along with a view of how conversion from /products to placing an order has improved.

-- solution1:
create temporary table to_products_sessions
select website_session_id,
created_at,
max(products_page) as clicked_to_products,
max(next_page) as has_next_page,
MAX(CASE WHEN next_page = 1 THEN pageview_url END) AS next_page_url
from 
(select website_session_id,
pageview_url, 
date(created_at) as created_at,
case when  pageview_url = "/products" then 1 else 0 end as products_page,
case when  pageview_url in("/the-original-mr-fuzzy" ,"/the-forever-love-bear","/the-birthday-sugar-panda","/the-hudson-river-mini-bear") then 1 else 0 end as next_page
from website_pageviews) as pageview_level
group by website_session_id,created_at;

select 
year(ps.created_at) as year,
month(ps.created_at) as month, 
count(ps.website_session_id) as to_products_page_sessions,
sum(ps.has_next_page) as to_next_page,
sum(ps.has_next_page)/count(ps.website_session_id) sessions_clickthrough_another_page,
count(o.order_id)/count(ps.website_session_id) as session_to_order_conv_rate
from to_products_sessions AS ps
left join orders as o on o.website_session_id = ps.website_session_id
where ps.clicked_to_products = 1
group by month(ps.created_at), year(ps.created_at);

-- solution2:
CREATE TEMPORARY TABLE products_pageviews
SELECT
website_session_id, website_pageview_id,
created_at AS saw_product_page_at
FROM website_pageviews
WHERE pageview_url = '/products';

SELECT
YEAR (saw_product_page_at) AS yr,
MONTH (saw_product_page_at) AS mo,
COUNT(DISTINCT products_pageviews.website_session_id) AS sessions_to_product_page,
COUNT(DISTINCT website_pageviews.website_session_id) AS clicked_to_next_page,
COUNT(DISTINCT website_pageviews.website_session_id)/ COUNT(DISTINCT products_pageviews.website_session_id) AS clickthrough_rt,
COUNT(DISTINCT orders.order_id) AS orders,
COUNT(DISTINCT orders.order_id) / COUNT(DISTINCT products_pageviews.website_session_id) AS products_to_order_rt
FROM products_pageviews
LEFT JOIN website_pageviews
oN website_pageviews.website_session_id = products_pageviews.website_session_id;
AND website_pageviews.website_pageview_id > products_pageviews.website_pageview_id 
LEFT JOIN orders
oN orders.website_session_id = products_pageviews.website_session_id
GROUP BY 1,2;
