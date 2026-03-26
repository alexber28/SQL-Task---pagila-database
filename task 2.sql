with rentals_each_movie as (
	select
		f.film_id,
		COUNT(r.rental_id) as total_rentals
	from film f 
	left join inventory i on f.film_id = i.film_id 
	join rental r on i.inventory_id = r.inventory_id 
	group by f.film_id
), 
actors_every_movie as ( 
	select 
		fa.actor_id as Actor_id, 
		a.first_name as First_Name,
		a.last_name  as Last_Name,
		fa.film_id,
		rem.total_rentals as total_rentals
	from film_actor fa 
	left join rentals_each_movie rem on rem.film_id = fa.film_id 
	join actor a on fa.actor_id = a.actor_id 
)

select 
	Actor_id,
	First_Name, 
	Last_Name, 
	SUM(total_rentals) as total_rents
from actors_every_movie
group by Actor_id, First_Name, Last_Name
order by total_rents desc 
limit 10