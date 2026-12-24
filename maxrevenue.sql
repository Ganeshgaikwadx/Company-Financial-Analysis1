select revenue,
company
from anyalist5 
where revenue =(
select max(revenue)
from anyalist5
);