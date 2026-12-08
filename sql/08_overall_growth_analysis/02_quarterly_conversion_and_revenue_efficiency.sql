-- 8. Growth Story for 3 years of the Company
-- Request date: 2015-03-20

-- Business Question 2:
-- Next, let's showcase all of our efficiency improvements. 
-- I would love to show quarterly figures since we launched, for session-to-order conversion rate, revenue per order, and revenue per session.

select 
year(ws.created_at) as year, 
quarter(ws.created_at) as quarter,
count(distinct o.order_id)/count(distinct ws.website_session_id) as session_to_order_conv_rate,
sum(price_usd)/count(distinct o.order_id) as revenue_per_order,
sum(price_usd)/count(distinct ws.website_session_id) revenue_per_session
from website_sessions as ws
left join orders as o on o.website_session_id = ws.website_session_id
where ws.created_at < "2015-03-20"
group by year(ws.created_at), quarter(ws.created_at);
