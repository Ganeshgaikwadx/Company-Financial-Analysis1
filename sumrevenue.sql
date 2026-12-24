select sum(revenue) as total_revenue,
company
from anyalist5
group by company;
