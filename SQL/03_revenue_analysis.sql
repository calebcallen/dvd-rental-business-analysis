//1. Total Revenue

SELECT
    SUM(payment.amount) AS total_revenue
FROM payment;

//2. Revenue by month

SELECT
    DATE_TRUNC('month', payment.payment_date) AS rev_month,
    SUM(payment.amount) AS monthly_revenue
FROM payment
GROUP BY DATE_TRUNC('month', payment.payment_date)
ORDER BY rev_month;

//3. Revenue by customer

SELECT
    customer.customer_id,
    customer.first_name,
    customer.last_name,
    SUM(payment.amount) AS total_revenue
FROM customer
LEFT JOIN rental
    ON customer.customer_id = rental.customer_id
LEFT JOIN payment
    ON rental.rental_id = payment.rental_id
GROUP BY
    customer.customer_id,
    customer.first_name,
    customer.last_name
ORDER BY total_revenue DESC;

//4. Revenue by rental date - important with the dvd rental database because payments can be made at later dates 

SELECT
    DATE(rental.rental_date) AS rental_date,
    SUM(payment.amount) AS total_revenue
FROM rental 
JOIN payment 
    ON rental.rental_id = payment.rental_id
GROUP BY DATE(rental.rental_date)
ORDER BY rental_date;
