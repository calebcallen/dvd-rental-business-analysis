//1. List all tables in the public schema

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;


//2. Inspect the columns in each table

SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;


//3. Inspect sample rental records

SELECT *
FROM rental
LIMIT 10;


//4. Check the number of records in relevant tables - useful for checking the accuracy of powerbi measures/visuals

SELECT COUNT(*) AS total_rentals
FROM rental;

SELECT COUNT(*) AS total_customers
FROM customer;

SELECT COUNT(*) AS total_payments
FROM payment;