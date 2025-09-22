# Business Question 1 

select p.product_name, e.base_price from dim_products p join fact_events e on p.product_code = e.product_code where e.promo_type = 'BOGOF' and base_price >500;