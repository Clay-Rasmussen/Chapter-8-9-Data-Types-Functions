/*
Clay Rasmussen
Debbie Johnson
Chapter 8 & 9 Data Types and Functions
GitHub: https://github.com/Clay-Rasmussen/Chapter-8-9-Data-Types-Functions
*/

/*
Clay Rasmussen
Query 1: Write a query that generates a new userid and email for all of it’s customers by using a subquery as a inline view (temp table).
*/
SELECT 
    customer_id,
    first_name,
    last_name,
    LOWER(CONCAT(LEFT(first_name, 2), '_', LEFT(last_name, 5), customer_id)) AS userid
FROM customer;
