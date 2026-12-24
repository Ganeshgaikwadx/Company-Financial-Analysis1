select 
company,
year,
round((net_profit/revenue) * 100,2)as profit_margin,
rank() over(
order by year desc
) as revenue_rank
from anyalist5
order by company, year;