\c nc_flix
-- store_id, location, number of customers in the same location
-- number of films available in-store
WITH local_count AS(
    SELECT location, count(*) AS customer_count
    FROM customers
    GROUP BY customers.location
)
SELECT stores.store_id, stores.city, local_count.customer_count
-- (SELECT count FROM local_count WHERE location = stores.city) 
FROM rentals
JOIN stock ON stock.stock_id = rentals.stock_id
JOIN stores ON stores.store_id = stock.store_id
JOIN local_count ON local_count.location = stores.city
GROUP BY stores.store_id, local_count.customer_count;
-- store_id, count(movie_id) AS avalible_films 
SELECT stores.store_id, count(movie_id) AS avalible_films from stock
JOIN stores ON stores.store_id = stock.store_id
GROUP BY stores.store_id