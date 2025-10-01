-- Find top 3 restaurants with cheap price ($)
SELECT *
FROM nyc_rest
WHERE price = '$'
ORDER BY review DESC
LIMIT 3;

-- Find top 3 restaurants with affordable price ($$)
SELECT *
FROM nyc_rest
WHERE price = '$$'
ORDER BY review DESC
LIMIT 3;

-- Find top 3 restaurants with medium-high price ($$$)
SELECT *
FROM nyc_rest
WHERE price = '$$$'
ORDER BY review DESC
LIMIT 3;

-- Find top 3 high-priced restaurants ($$$$)
SELECT *
FROM nyc_rest
WHERE price = '$$$$'
ORDER BY review DESC
LIMIT 3;
