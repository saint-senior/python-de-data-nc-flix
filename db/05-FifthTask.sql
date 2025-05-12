\c nc_flix

WITH sequel AS( 
SELECT * FROM movies
JOIN stock ON stock.movie_id = movies.movie_id
JOIN stores ON stores.store_id = stock.store_id
WHERE movies.title LIKE '%II%' OR movies.title LIKE '%IV%' OR movies.title LIKE '%IX%'
)
SELECT sequel.city, count(*) as Total FROM sequel
GROUP BY sequel.city;

ALTER TABLE movies
ADD COLUMN SEQUEL varchar(100);

UPDATE movies
SET SEQUEL = 'True'
WHERE movies.title LIKE '%II%' OR movies.title LIKE '%IV%' OR movies.title LIKE '%IX%';

UPDATE movies
SET SEQUEL = 'False'
WHERE movies.title NOT LIKE '%II%' AND movies.title NOT LIKE '%IV%' AND movies.title NOT LIKE '%IX%';

SELECT * FROM movies