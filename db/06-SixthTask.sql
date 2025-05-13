\c nc_flix

SELECT customer_name, location,
CASE 
    WHEN loyalty_points IS null
    THEN 'doesn''t even go here'
    WHEN loyalty_points < 10 
    THEN 'bronze status'
    WHEN loyalty_points < 100
    THEN 'silver status'
    WHEN loyalty_points > 100
    THEN 'gold status'
END AS loyalty_membership_status
FROM customers;

SELECT customer_name, AGE(date_of_birth), location, COALESCE(loyalty_points,0) as loyalty_points
FROM customers
ORDER BY 
location,
loyalty_points DESC

