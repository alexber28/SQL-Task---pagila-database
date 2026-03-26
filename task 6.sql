select 
	c.city as City,
	COALESCE( 
		SUM(case when c2.active = 1 then 1 else 0 end) , 0) as Active_users,
	COALESCE( 
		SUM(case when c2.active = 0 then 1 else 0 end) , 0) as Inactive_users
from city c
left join address a on c.city_id = a.city_id 
join customer c2 on a.address_id = c2.address_id 
group by City
order by Inactive_users desc