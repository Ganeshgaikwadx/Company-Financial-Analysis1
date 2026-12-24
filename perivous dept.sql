with previous_dept as
(select
company,
year,
total_dept,
 lag(total_dept)
over(
partition by company
order by year)
as previous_dept
from anyalist5
)

select *
from previous_dept
where total_dept > previous_dept;