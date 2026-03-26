with payment_by_rental as ( 
	select 
		p.amount, 
		r.inventory_id
		-- p.rental_id -- not null -> every payment has rental record 
	from payment p 
	join rental r on p.rental_id = r.rental_id 
), 
total_sales_by_film as ( 
	select 
		i.film_id as id_of_film,
		fc.category_id as id_of_category,
		SUM(pbr.amount) as film_total_sales
	from payment_by_rental pbr
	join inventory i on pbr.inventory_id = i.inventory_id 
	join film_category fc on fc.film_id = i.film_id 
	group by i.film_id, fc.category_id
),
sales_by_category as ( 
	select
		c.name as category_name,
		c.category_id as id_of_category,
		COALESCE(SUM(tsbf.film_total_sales), 0) as sum_by_category
	from total_sales_by_film tsbf
	right join category c on tsbf.id_of_category = c.category_id 
	group by c.name, c.category_id
),
top_n_categories as ( 
	select 
		*, 
		dense_rank() over(order by sum_by_category desc nulls last) as rn
	from sales_by_category
)

select * 
from top_n_categories
--where rn = 1