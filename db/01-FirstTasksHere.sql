\c nc_flix

SELECT title FROM movies
WHERE EXTRACT(year from release_date) >= 2000;

SELECT customer_name FROM customers
ORDER BY date_of_birth
LIMIT 1;

SELECT customer_name FROM customers
WHERE customer_name LIKE 'D%'
ORDER BY date_of_birth DESC;

UPDATE movies
SET cost = ROUND(cost * 0.95, 2);