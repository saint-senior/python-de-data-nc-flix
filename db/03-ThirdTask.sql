\c nc_flix

SELECT COUNT(DISTINCT movies.movie_id), genres.genre_name FROM movies
JOIN movies_genres ON movies.movie_id = movies_genres.movie_id
JOIN genres ON movies_genres.genre_id = genres.genre_id
JOIN stock ON movies.movie_id = stock.movie_id
GROUP BY genres.genre_id;

SELECT ROUND(AVG(rating), 1) FROM (
    SELECT * FROM movies
    JOIN stock ON movies.movie_id = stock.movie_id
    JOIN stores ON stock.store_id = stores.store_id
    WHERE stores.city = 'Newcastle'
) AS sub;

SELECT * FROM movies
WHERE EXTRACT(year from release_date) < 2000
AND EXTRACT(year from release_date) >= 1990
AND rating > (SELECT AVG(rating) FROM movies);

SELECT * FROM movies
ORDER BY release_date DESC 
LIMIT 5;

SELECT movie_id FROM (
    SELECT * FROM movies
    ORDER BY release_date DESC 
    LIMIT 5
) AS sub
WHERE rating IS NOT null
ORDER BY rating DESC 
LIMIT 1;

SELECT COUNT(movies.movie_id) FROM movies
JOIN stock ON movies.movie_id = stock.movie_id
WHERE movies.movie_id = (SELECT movie_id FROM (
    SELECT * FROM movies
    ORDER BY release_date DESC 
    LIMIT 5
) AS sub
WHERE rating IS NOT null
ORDER BY rating DESC 
LIMIT 1);