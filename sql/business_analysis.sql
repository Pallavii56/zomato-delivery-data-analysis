-- =====================================
-- ZOMATO DELIVERY DATA ANALYSIS PROJECT
-- =====================================


-- =====================================
-- Business Question 1: What is the average delivery time?
-- =====================================

SELECT ROUND(AVG(time_taken_min), 2) AS avg_delivery_time
FROM delivery_data;

-- Insight:
-- The average delivery time acts as a baseline KPI for evaluating delivery performance.



-- =====================================
-- Business Question 2: Which traffic condition causes maximum delay?
-- =====================================

SELECT road_traffic_density,
       ROUND(AVG(time_taken_min), 2) AS avg_delivery_time
FROM delivery_data
GROUP BY road_traffic_density
ORDER BY avg_delivery_time DESC;

-- Insight:
-- High traffic conditions (e.g., "Jam") significantly increase delivery time and act as the primary bottleneck.



-- =====================================
-- Business Question 3: Which city has the slowest delivery?
-- =====================================

SELECT city,
       ROUND(AVG(time_taken_min), 2) AS avg_delivery_time
FROM delivery_data
GROUP BY city
ORDER BY avg_delivery_time DESC;

-- Insight:
-- Cities with higher average delivery times indicate potential logistical inefficiencies or higher demand density.



-- =====================================
-- Business Question 4: Does weather impact delivery time?
-- =====================================

SELECT weather_conditions,
       ROUND(AVG(time_taken_min), 2) AS avg_delivery_time
FROM delivery_data
GROUP BY weather_conditions
ORDER BY avg_delivery_time DESC;

-- Insight:
-- Adverse weather conditions such as rain and storms contribute to increased delivery delays.



-- =====================================
-- Business Question 5: Festival vs Non-Festival performance
-- =====================================

SELECT festival,
       ROUND(AVG(time_taken_min), 2) AS avg_delivery_time
FROM delivery_data
GROUP BY festival;

-- Insight:
-- Delivery time increases during festivals due to higher order volume and operational pressure.



-- =====================================
-- Business Question 6: Peak delivery hours
-- =====================================

SELECT EXTRACT(HOUR FROM time_ordered) AS order_hour,
       COUNT(*) AS total_orders,
       ROUND(AVG(time_taken_min), 2) AS avg_delivery_time
FROM delivery_data
GROUP BY order_hour
ORDER BY total_orders DESC;

-- Insight:
-- Peak hours show the highest order volume, leading to increased delivery load and potential delays.



-- =====================================
-- Business Question 7: Top 5 fastest deliveries
-- =====================================

SELECT order_id, city, road_traffic_density, weather_conditions, time_taken_min
FROM delivery_data
ORDER BY time_taken_min ASC
LIMIT 5;

-- Insight:
-- These deliveries represent optimal conditions with minimal delays and efficient operations.



-- =====================================
-- Business Question 8: Top 5 slowest deliveries
-- =====================================

SELECT order_id, city, road_traffic_density, weather_conditions, time_taken_min
FROM delivery_data
ORDER BY time_taken_min DESC
LIMIT 5;

-- Insight:
-- These cases highlight extreme delays, likely due to traffic, weather, or operational inefficiencies.



-- =====================================
-- Business Question 9: Prep time impact on delivery
-- =====================================

SELECT 
    CASE 
        WHEN prep_time < 10 THEN 'Fast Prep'
        WHEN prep_time BETWEEN 10 AND 20 THEN 'Medium Prep'
        ELSE 'Slow Prep'
    END AS prep_category,
    ROUND(AVG(time_taken_min), 2) AS avg_delivery_time
FROM delivery_data
GROUP BY prep_category;

-- Insight:
-- Increased preparation time directly leads to longer delivery durations.



-- =====================================
-- Business Question 10: Orders by type
-- =====================================

SELECT type_of_order,
       COUNT(*) AS total_orders,
       ROUND(AVG(time_taken_min), 2) AS avg_delivery_time
FROM delivery_data
GROUP BY type_of_order;


-- =====================================
-- Business Question 11: Combined Impact of Traffic and Weather
-- =====================================

SELECT road_traffic_density, weather_conditions,
       ROUND(AVG(time_taken_min),2) AS avg_time
FROM delivery_data
GROUP BY road_traffic_density, weather_conditions
ORDER BY avg_time DESC;


-- Insight:
-- Different order types show variation in delivery performance, indicating operational differences.


-- =====================================
-- FINAL BUSINESS CONCLUSION
-- =====================================

-- Traffic congestion is the biggest factor affecting delivery delays.
-- Peak hours significantly increase operational load.
-- Weather and festivals impact delivery efficiency.
-- Reducing prep time can directly improve delivery performance.