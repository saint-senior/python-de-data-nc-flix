\c nc_flix

SELECT DISTINCT location from customers
WHERE location NOT IN (
    SELECT city from stores
);

SELECT location FROM customers
UNION
SELECT city FROM stores;

-- SELECT * FROM stores
-- WHERE city IN (
--     SELECT location FROM customers
-- )

-- SELECT * FROM stock
-- JOIN stores ON stores.store_id = stock.store_id
-- WHERE stores.city IN (
--     SELECT location FROM customers
-- )

SELECT city, COUNT(*) as stock_count FROM (
    SELECT * FROM stock
    JOIN stores ON stores.store_id = stock.store_id
    WHERE stores.city IN (
    SELECT location FROM customers
)
)
GROUP BY city
ORDER BY stock_count
LIMIT 1;

SELECT genres.genre_name, COUNT(*) as genre_count FROM (
)