-- Select the best restaurant per each type of Asian cuisine
SELECT name, neighborhood, cuisine, review, price, health
FROM (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY cuisine
               ORDER BY review DESC
           ) AS rn
    FROM nyc_rest
    WHERE cuisine IN ('Korean', 'Indian', 'Chinese', 'Japanese')
)
WHERE rn = 1;
