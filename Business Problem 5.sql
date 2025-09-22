select p.product_name, p.category, round (((sum(e. quantity_sold_after_promo) - sum(e. quantity_sold_before_promo))/ sum(quantity_sold_before_promo) ) * 100 )  as ISU 
, RANK() OVER (order by round (((sum(e. quantity_sold_after_promo) - sum(e. quantity_sold_before_promo))/ sum(quantity_sold_before_promo) ) * 100 ) desc ) as Rank_Order from dim_products p join
fact_events e on p.product_code = e.product_code  group by p.product_name, p.category limit 5;

