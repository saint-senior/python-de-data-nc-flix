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

WITH city_genre AS (
SELECT DISTINCT stock.movie_id, stores.city, genres.genre_name FROM movies_genres
JOIN genres ON genres.genre_id = movies_genres.genre_id
JOIN stock ON movies_genres.movie_id = stock.movie_id
JOIN stores ON stock.store_id = stores.store_id
),
clc AS (
SELECT city, COUNT(DISTINCT movie_id) as stock_count FROM (
    SELECT * FROM stock
    JOIN stores ON stores.store_id = stock.store_id
    WHERE stores.city IN (
    SELECT location FROM customers
)
)
GROUP BY city
ORDER BY stock_count
LIMIT 1
)
SELECT genre_name, COUNT(*) as genre_count FROM city_genre
WHERE city = (SELECT city from clc) 
GROUP BY city_genre.genre_name, city_genre.city;

SELECT DISTINCT stock.movie_id, stores.city, genres.genre_name FROM movies_genres
JOIN genres ON genres.genre_id = movies_genres.genre_id
JOIN stock ON movies_genres.movie_id = stock.movie_id
JOIN stores ON stock.store_id = stores.store_id;