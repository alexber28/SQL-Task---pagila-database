select 
	c.name, 
	count(f.film_id) as films_in_category 
from film f 
join film_category fc on f.film_id = fc.film_id 
right join category c on fc.category_id = c.category_id 
group by c.name
order by films_in_category desc