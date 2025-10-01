-- Table overview
SELECT *
FROM nyc_rest;

-- Define distinct neighborhoods
SELECT DISTINCT neighborhood
FROM nyc_rest;

-- Define cuisine types
SELECT DISTINCT cuisine
FROM nyc_rest;

-- Find Chinese cuisine options
SELECT *
FROM nyc_rest
WHERE cuisine = 'Chinese';

-- Return all restaurants with a review score of at least 4
SELECT *
FROM nyc_rest
WHERE review >= 4;

-- Return all Italian restaurants with $$$$ price
SELECT *
FROM nyc_rest
WHERE cuisine = 'Italian'
AND price = '$$$$';

-- Find 'garden' restaurant for Josh
SELECT *
FROM nyc_rest
WHERE name LIKE '%garden%';

-- Find Mexican restaurants based in Midtown, Downtown, or Chinatown
SELECT *
FROM nyc_rest
WHERE cuisine = 'Mexican'
AND neighborhood IN ('Midtown', 'Downtown', 'Chinatown');

-- Find health A-graded restaurants
SELECT *
FROM nyc_rest
WHERE health = 'A';

-- Finding health grade pending restaurants
SELECT *
FROM nyc_rest
WHERE health IS NULL;

-- Create a Top 10 Restaurants based on reviews.
SELECT *
FROM nyc_rest
ORDER BY review DESC
LIMIT 10;

-- Assign custom rating labels based on review score
SELECT *,
			CASE
				  WHEN review > 4.5 THEN 'Extraordinary'
				  WHEN review > 4 THEN 'Excellent'
				  WHEN review > 3 THEN 'Good'
				  WHEN review > 2 THEN 'Fair'
				  ELSE 'Poor'
			END AS 'rating'
FROM nyc_rest;
