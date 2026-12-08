-- 8. Growth Story for 3 years of the Company
-- Request date: 2015-03-20

-- Business Question 1:
-- First, I'd like to show our volume growth. 
-- Can you pull overall session and order volume, trended by quarter for the life of the business? 
-- Since the most recent quarter is incomplete, you can decide how to handle it.
-- Request date: 2015-03-20

select 
year(ws.created_at) as year, 
quarter(ws.created_at) as quarter,
count(ws.website_session_id) as sessions,
count(o.order_id) as orders
from website_sessions as ws
left join orders as o on o.website_session_id = ws.website_session_id
where ws.created_at < "2015-03-20"
group by year(ws.created_at), quarter(ws.created_at);
