/*
Clay Rasmussen
Debbie Johnson
Chapter 8 & 9 Data Types and Functions
GitHub: https://github.com/Clay-Rasmussen/Chapter-8-9-Data-Types-Functions
*/

/*
Clay Rasmussen
Query 1a: First get the following query working that will generate a new userid for all customers. How to generate userid:
*/
SELECT 
    customer_id,
    first_name,
    last_name,
    LOWER(CONCAT(LEFT(first_name, 2), '_', LEFT(last_name, 5), customer_id)) AS userid
FROM customer;

/*
Clay Rasmussen
Query 1.B: Generate a new company email for all customers, by using the previous query as a subquery in your FROM clause, that returns all the data from the
subquery using the wildcard character, plus generating the new email based on the userid followed by @sakila.org
*/
SELECT 
	customer_with_userid.*,
    CONCAT(customer_with_userid.userid, '@sakila.org') AS company_email
FROM (
    SELECT 
        customer_id,
        first_name,
        last_name,
        LOWER(CONCAT(LEFT(first_name, 2), '_', LEFT(last_name, 5), customer_id)) AS userid
    FROM customer
) AS customer_with_userid;

/*
Clay Rasmussen
Query 2: Write a query the displays the following rental information sorted by the rental date. Required functions: QUARTER, WEEK, TIME_FORMAT.
*/
SELECT 
    rental_id,
    rental_date,
    QUARTER(rental_date) AS rental_quarter,
    WEEK(rental_date) AS rental_week,
    TIME_FORMAT(rental_date, '%h:%i %p') AS rental_time,
    customer_id,
    return_date
FROM rental
ORDER BY rental_date;

/*
Clay Rasmussen
3A: First get the subquery working that displays the following rental information. NOTE: that the rental duration is in the film table but to get to it you
must join the following tables: rental, inventory, and film. ALSO, filter to ONLY display rentals that have NOT been returned.
*/
SELECT 
    r.rental_id,
    r.customer_id,
    r.rental_date,
    f.rental_duration,
    DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY) AS due_date,
    DAYOFWEEK(DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY)) AS due_date_dow
FROM rental r
JOIN inventory i 
    ON r.inventory_id = i.inventory_id
JOIN film f 
    ON i.film_id = f.film_id
WHERE r.return_date IS NULL;

/*
Clay Rasmussen
Query 3b: Use the previous query as a subquery in your FROM clause, base query will return all columns from the subquery using the wildcard (*) AND also use
a CASE function to create a new due date:
*/
SELECT 
    sub.*,
    CASE sub.due_date_dow
        WHEN 7 THEN DATE_ADD(sub.due_date, INTERVAL 2 DAY)
        WHEN 1 THEN DATE_ADD(sub.due_date, INTERVAL 1 DAY)
        ELSE sub.due_date
    END AS new_due_date
FROM (
    SELECT 
        r.rental_id,
        r.rental_date,
        f.rental_duration,
        DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY) AS due_date,
        DAYOFWEEK(DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY)) AS due_date_dow
    FROM rental r
    JOIN inventory i 
        ON r.inventory_id = i.inventory_id
    JOIN film f 
        ON i.film_id = f.film_id
    WHERE r.return_date IS NULL
) AS sub
WHERE sub.due_date_dow IN (1, 7)
ORDER BY sub.rental_id;
