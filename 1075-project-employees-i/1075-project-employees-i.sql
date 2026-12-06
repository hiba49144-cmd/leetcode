select p.project_id,
round 
(sum(e.experience_years):: decimal /count (e.employee_id),2) as average_years
from project p
left join employee e
on p.employee_id = e.employee_id
group by p.project_id      
