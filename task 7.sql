with films_in_each_category as ( 
	select
		c.name as category_name,
		f.title as film_title,
		i.inventory_id as inventory_id
	from category c 
	left join film_category fc on c.category_id = fc.category_id
	join film f on fc.film_id = f.film_id 
	join inventory i on i.film_id = f.film_id 
), 
customers_cities as ( 
	select
		c.city as customer_city,
		c2.customer_id as customer_id
	from city c 
	join address a on c.city_id = a.city_id 
	join customer c2 on a.address_id = c2.address_id
),
all_rentals as ( 
	select
		fiec.category_name,
		fiec.film_title,
		cc.customer_city,
		SUBSTRING(cc.customer_city FROM 1 FOR 1) as first_letter,
		(case when POSITION('-' IN cc.customer_city) > 0 then true else false end) as has_hyphen,
		ROUND(EXTRACT(EPOCH FROM (r.return_date - r.rental_date)) / 3600, 2) as rental_duration
	from films_in_each_category fiec
	join rental r on fiec.inventory_id = r.inventory_id 
	join customers_cities cc on cc.customer_id = r.customer_id 
),
rentals_letter_cities as ( 
	select 
		ar.category_name,
		SUM(ar.rental_duration) as total_rent
	from all_rentals ar
	where ar.first_letter = 'A' or ar.first_letter = 'a'
	group by ar.category_name
),
rental_hyphen_cities as ( 
	select 
		ar.category_name,
		SUM(ar.rental_duration) as total_rent
	from all_rentals ar
	where ar.has_hyphen is true
	group by ar.category_name
)

(select 
	'Aa' as Letter,
	rlc.category_name as Category,
	rlc.total_rent as Total_Hours
from rentals_letter_cities rlc
order by rlc.total_rent desc 
limit 1)

union all

(select
	'-' as Letter,
	rhc.category_name as Category,
	rhc.total_rent as Total_Hours
from rental_hyphen_cities rhc
order by rhc.total_rent desc
limit 1)
