-- ============================================================
-- FAST FOOD NUTRITIONAL ANALYSIS
-- Database: project_food
-- Table:    food
-- Purpose:  Dataset overview and nutritional analysis in MySQL
-- ============================================================

USE project_food;

-- 1. Preview the dataset
SELECT *
FROM food
LIMIT 10;

-- 2. Total number of menu-item records
SELECT COUNT(*) AS Total_Menu_Items
FROM food;

-- 3. Number of restaurants
SELECT COUNT(DISTINCT restaurant) AS Total_Restaurants
FROM food;

-- 4. List restaurant names
SELECT DISTINCT restaurant
FROM food
ORDER BY restaurant;

-- 5. Number of menu items for each restaurant
SELECT
    restaurant,
    COUNT(*) AS Menu_Items
FROM food
GROUP BY restaurant
ORDER BY Menu_Items DESC;

-- 6. Overall average nutritional values
-- Protein is cast to DECIMAL because it was stored as text in the source.
SELECT
    AVG(calories) AS Average_Calories,
    AVG(total_fat) AS Average_Total_Fat,
    AVG(sat_fat) AS Average_Saturated_Fat,
    AVG(cholesterol) AS Average_Cholesterol,
    AVG(sodium) AS Average_Sodium,
    AVG(total_carb) AS Average_Carbohydrates,
    AVG(sugar) AS Average_Sugar,
    AVG(CAST(protein AS DECIMAL(10,2))) AS Average_Protein
FROM food;

-- 7. Average calories by restaurant
SELECT
    restaurant,
    ROUND(AVG(calories), 2) AS Average_Calories
FROM food
GROUP BY restaurant
ORDER BY Average_Calories DESC;

-- 8. Average total fat by restaurant
SELECT
    restaurant,
    ROUND(AVG(total_fat), 2) AS Average_Total_Fat
FROM food
GROUP BY restaurant
ORDER BY Average_Total_Fat DESC;

-- 9. Average sodium by restaurant
SELECT
    restaurant,
    ROUND(AVG(sodium), 2) AS Average_Sodium
FROM food
GROUP BY restaurant
ORDER BY Average_Sodium DESC;

-- 10. Average protein by restaurant
SELECT
    restaurant,
    ROUND(AVG(CAST(protein AS DECIMAL(10,2))), 2) AS Average_Protein
FROM food
GROUP BY restaurant
ORDER BY Average_Protein DESC;

-- 11. Average sugar by restaurant
SELECT
    restaurant,
    ROUND(AVG(sugar), 2) AS Average_Sugar
FROM food
GROUP BY restaurant
ORDER BY Average_Sugar DESC;

-- 12. Average carbohydrates by restaurant
SELECT
    restaurant,
    ROUND(AVG(total_carb), 2) AS Average_Carbohydrates
FROM food
GROUP BY restaurant
ORDER BY Average_Carbohydrates DESC;

-- 13. Average saturated fat by restaurant
SELECT
    restaurant,
    ROUND(AVG(sat_fat), 2) AS Average_Saturated_Fat
FROM food
GROUP BY restaurant
ORDER BY Average_Saturated_Fat DESC;

-- 14. Average cholesterol by restaurant
SELECT
    restaurant,
    ROUND(AVG(cholesterol), 2) AS Average_Cholesterol
FROM food
GROUP BY restaurant
ORDER BY Average_Cholesterol DESC;

-- 15. Highest-calorie menu items (top 10)
SELECT
    restaurant,
    item,
    calories
FROM food
ORDER BY calories DESC
LIMIT 10;

-- 16. Lowest-calorie menu items (top 10)
SELECT
    restaurant,
    item,
    calories
FROM food
WHERE calories IS NOT NULL
ORDER BY calories ASC
LIMIT 10;

-- 17. Check duplicate restaurant-item combinations
-- Review the returned rows before deciding whether any are true duplicates.
SELECT
    restaurant,
    item,
    COUNT(*) AS Occurrences
FROM food
GROUP BY restaurant, item
HAVING COUNT(*) > 1
ORDER BY Occurrences DESC, restaurant, item;

-- 18. Check missing values in selected analysis columns
SELECT
    SUM(restaurant IS NULL OR TRIM(restaurant) = '') AS Missing_Restaurant,
    SUM(item IS NULL OR TRIM(item) = '') AS Missing_Item,
    SUM(calories IS NULL) AS Missing_Calories,
    SUM(total_fat IS NULL) AS Missing_Total_Fat,
    SUM(sodium IS NULL) AS Missing_Sodium,
    SUM(total_carb IS NULL) AS Missing_Carbohydrates,
    SUM(protein IS NULL OR TRIM(protein) = '') AS Missing_Protein
FROM food;

-- End of Fast Food Nutritional Analysis queries
