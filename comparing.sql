with  growth as
(select
company,
year,
round(
revenue - lag(revenue)
over(
partition by company
order by year
) 
/
lag(revenue)
over(
partition by company
order by year
) 
*100 , 2 ) as revenue_growth,

round(
net_profit - lag(net_profit)
over(
partition by company
order by year
) 
/
lag(net_profit)
over(
partition by company
order by year
) *100 , 2 ) as profit_growth
from anyalist5
)

select *,
case
when revenue_growth > profit_growth then 'revenue is more growing'
when revenue_growth < profit_growth then 'profit is more growing'
else 'both are equaly growing'
End as compare
from growth;
