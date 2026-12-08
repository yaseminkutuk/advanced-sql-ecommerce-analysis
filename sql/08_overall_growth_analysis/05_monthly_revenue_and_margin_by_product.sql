-- 8. Growth Story for 3 years of the Company
-- Request date: 2015-03-20

-- Business Question 5:
-- We've come a long way since the days of selling a single product. 
-- Let's pull monthly trending for revenue and margin by product, along with total sales and revenue. 
-- Note anything you notice about seasonality.

select 
year(created_at) as year,
month(created_at) as month,
sum(case when product_id= 1 then price_usd else null end) as product1_revenue,
sum(case when product_id= 2 then price_usd else null end) as product2_revenue,
sum(case when product_id= 3 then price_usd else null end) as product3_revenue,
sum(case when product_id= 4 then price_usd else null end) as product4_revenue,
sum(price_usd) as total_revenue,
sum(case when product_id= 1 then price_usd-cogs_usd else null end) as product1_margin,
sum(case when product_id= 2 then price_usd-cogs_usd else null end) as product2_margin,
sum(case when product_id= 3 then price_usd-cogs_usd else null end) as product3_margin,
sum(case when product_id= 4 then price_usd-cogs_usd else null end) as product4_margin,
sum(price_usd)- sum(cogs_usd) as total_margin
from order_items 
group by month(created_at), year(created_at);
