select company,
year,
revenue,
round(
revenue -lag(revenue)
over(
partition by company
order by year
) /
lag(revenue)
over(
partition by company
order by year
) * 100,2) as yoy_growth
from anyalist5;