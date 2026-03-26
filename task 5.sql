with films_in_children_category as ( 
	select 
		fc.film_id
	from film_category fc 
	join category c on fc.category_id = c.category_id 
	where c.name = 'Children'
),
actors_in_children_category as ( 
	select
		a.actor_id,
		a.first_name,
		a.last_name,
		COUNT(fa.film_id) as appearences
	from film_actor fa 
	join films_in_children_category ficc on fa.film_id = ficc.film_id 
	join actor a on fa.actor_id = a.actor_id 
	group by a.actor_id, a.first_name, a.last_name
),
top_actors as (
	select
		*,
		DENSE_RANK() over(order by appearences desc) as rn
	from actors_in_children_category
)

select
	first_name as First_Name,
	last_name as Last_Name,
	appearences as Appearences_in_category
from top_actors
where rn between 0 and 3