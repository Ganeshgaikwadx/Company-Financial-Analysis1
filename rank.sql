select company,
revenue,
rank() over(
order by revenue desc
) as company_rank
from anyalist5;