//1. Total rentals per customer

SELECT
    customer.customer_id,
    customer.first_name,
    customer.last_name,
    COUNT(rental.rental_id) AS total_rentals
FROM customer
LEFT JOIN rental
    ON customer.customer_id = rental.customer_id
GROUP BY
    customer.customer_id,
    customer.first_name,
    customer.last_name
ORDER BY total_rentals DESC;


//2. Total rentals and revenue per customer

SELECT
    customer.customer_id,
    customer.first_name,
    customer.last_name,
    COUNT( DISTINCT rental.rental_id) AS total_rentals,
	COALESCE(SUM(payment.amount), 0) AS total_revenue
FROM customer
LEFT JOIN rental
    ON customer.customer_id = rental.customer_id
	LEFT JOIN payment
    ON rental.rental_id = payment.rental_id
GROUP BY
    customer.customer_id,
    customer.first_name,
    customer.last_name
ORDER BY total_rentals DESC;


//3. Number of new customers per month - using the created view first_rental

SELECT
    DATE_TRUNC('month', first_rental_date) AS rental_month,
    COUNT( DISTINCT customer_id) AS new_customers
FROM first_rental
GROUP BY DATE_TRUNC('month', first_rental_date)
ORDER BY rental_month;

