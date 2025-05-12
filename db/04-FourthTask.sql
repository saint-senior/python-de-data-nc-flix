\c nc_flix

SELECT DISTINCT location from customers
WHERE location NOT IN (
    SELECT city from stores
)

