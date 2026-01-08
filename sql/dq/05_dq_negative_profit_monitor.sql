-- Monitor negative profit transactions

select 
   d.year,
   d.month,
   p.category,
   count(*) as negative_profit_orders,
   sum(f.profit) as total_negative_profit
from fact_sales f
join dim_date d on f.date_id = d.date_id
join dim_product p on f.product_id = p.product_id
where f.profit < 0
group by d.year,d.month,p.category
order by d.year,d.month,total_negative_profit;