-- 8. Growth Story for 3 years of the Company
-- Request date: 2015-03-20

-- Business Question 4:
-- Next, let's show the overall session-to-order conversion rate trends for those same channels, by quarter.
-- Please also make a note of any periods where we made major improvements or optimizations.

select 
year(ws.created_at) as year, 
quarter(ws.created_at) as quarter,
count(case when ws.utm_source ="gsearch" and  ws.utm_campaign = "nonbrand" then o.order_id else null end )/
	count(case when ws.utm_source ="gsearch" and  ws.utm_campaign = "nonbrand" then ws.website_session_id else null end ) as gsearch_nonbrand_conv_rate,
count(case when ws.utm_source ="bsearch" and  ws.utm_campaign = "nonbrand" then o.order_id else null end )/
	count(case when ws.utm_source ="bsearch" and  ws.utm_campaign = "nonbrand" then ws.website_session_id else null end ) as bsearch_nonbrand_conv_rate,
count(case when ws.utm_campaign = "brand" then o.order_id else null end )/
	count(case when ws.utm_campaign = "brand" then ws.website_session_id  else null end ) as brand_conv_rate,
count(case when ws.utm_source is null and ws.http_referer is not null then o.order_id else null end )/
	count(case when ws.utm_source is null and ws.http_referer is not null then  ws.website_session_id else null end ) as organic_search_conv_rate,
count(case when ws.utm_source is null and ws.http_referer is null then o.order_id else null end )/
	count(case when ws.utm_source is null and ws.http_referer is null then  ws.website_session_id else null end ) as direct_type_in_conv_rate
from website_sessions as ws
left join orders as o on o.website_session_id = ws.website_session_id
where ws.created_at < "2015-03-20"
group by year(ws.created_at), quarter(ws.created_at);
