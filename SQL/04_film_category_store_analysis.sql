//1. Revenue and rentals per film

SELECT
    film.film_id,
    film.title,
    COUNT(DISTINCT rental.rental_id) AS total_rentals,
    SUM(payment.amount) AS total_revenue
FROM film 
JOIN inventory 
    ON film.film_id = inventory.film_id
JOIN rental 
    ON inventory.inventory_id = rental.inventory_id
JOIN payment 
    ON rental.rental_id = payment.rental_id
GROUP BY
    film.film_id,
    film.title
ORDER BY total_revenue DESC;

//2. Revenue and rentals per film category - some films belong to several categories so total rev and rentals of all categories will not match total business rev and rentals

SELECT
    category.category_id,
    category.name AS category,
    COUNT(DISTINCT rental.rental_id) AS total_rentals,
    SUM(payment.amount) AS total_revenue
FROM category 
JOIN film_category
    ON category.category_id = film_category.category_id
JOIN film 
    ON film_category.film_id = film.film_id
JOIN inventory
    ON film.film_id = inventory.film_id
JOIN rental 
    ON inventory.inventory_id = rental.inventory_id
JOIN payment
    ON rental.rental_id = payment.rental_id
GROUP BY
    category.category_id,
    category.name
ORDER BY total_revenue DESC;

//3. Revenue and rentals per store

SELECT
    store.store_id,
    COUNT(DISTINCT rental.rental_id) AS total_rentals,
    SUM(payment.amount) AS total_revenue
FROM store
JOIN inventory
    ON store.store_id = inventory.store_id
JOIN rental 
    ON inventory.inventory_id = rental.inventory_id
JOIN payment 
    ON rental.rental_id = payment.rental_id
GROUP BY store.store_id
ORDER BY total_revenue DESC;