//1. Total rev and rentals per film view 

CREATE OR REPLACE VIEW public.film_performance AS
SELECT film.film_id,
    film.title,
    COALESCE(sum(payment.amount), 0) AS total_revenue,
    count(DISTINCT rental.rental_id) AS total_rentals
   FROM film
LEFT JOIN inventory
ON film.film_id = inventory.film_id
LEFT JOIN rental
ON inventory.inventory_id = rental.inventory_id
LEFT JOIN payment
ON rental.rental_id = payment.rental_id
GROUP BY film.film_id, film.title;


//2. Date of the first rental per customer view - for determining new and existing customers 


CREATE OR REPLACE VIEW public.first_rental AS
SELECT customer_id,
    min(rental_date) AS first_rental_date
   FROM rental
  GROUP BY customer_id;