\c nc_flix

SELECT AVG(rating) FROM movies
WHERE EXTRACT(year from release_date) >= 1980
AND EXTRACT(year from release_date) < 1990;

SELECT DISTINCT location FROM customers;

SELECT SUM(loyalty_points) AS total, AVG(COALESCE(loyalty_points,0)) AS average
FROM customers;