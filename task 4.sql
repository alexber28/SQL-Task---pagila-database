select 
	f.title as film_title
from film f 
left join inventory i on f.film_id = i.film_id 
where i.film_id is null