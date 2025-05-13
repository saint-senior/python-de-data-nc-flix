\c nc_flix

CREATE TABLE rentals (
    rental_id SERIAL PRIMARY KEY,
    stock_id INT REFERENCES stock(stock_id),
    rental_start DATE,
    rental_end DATE,
    customer_id INT REFERENCES customers(customer_id)
);

INSERT INTO rentals
(stock_id, rental_start, rental_end, customer_id)
VALUES
(36, '2025-12-01', '2025-12-09', 5),
(36, '2025-07-22', '2025-07-30', 3),
(36, '2025-02-11', '2025-02-21', 8),
(36, '2025-01-01', '2025-02-01', 1),
(1, '2024-12-12', '2024-12-19', 2)
;


WITH rental_count AS (
    SELECT stock_id, COUNT(*) AS times_rented FROM rentals
    GROUP BY stock_id
)
SELECT DISTINCT movies.title,
CASE 
    WHEN movies.classification = 'U' AND stores.city = 'Birmingham' AND (rental_count.times_rented < 5 OR rental_count.times_rented IS NULL)
    THEN 'yes'
    ELSE 'no'
END AS requirements
FROM movies
JOIN stock ON movies.movie_id = stock.movie_id
LEFT JOIN rental_count ON rental_count.stock_id = stock.stock_id
JOIN stores ON stock.store_id = stores.store_id;
