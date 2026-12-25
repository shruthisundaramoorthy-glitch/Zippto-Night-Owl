
-- 1. Total delivered orders
SELECT COUNT(DISTINCT order_id) AS delivered_orders
FROM orders_analysis;

-- 2. GMV by city since launch
SELECT city, SUM(gmv) AS total_gmv
FROM orders_analysis
WHERE since_launch = 1
GROUP BY city
ORDER BY total_gmv DESC;

-- 3. Night order share
SELECT
  100.0 * SUM(CASE WHEN hour_band = 'Night' THEN 1 ELSE 0 END)
  / COUNT(*) AS night_order_share
FROM orders_analysis
WHERE since_launch = 1;

-- 4. AOV by Night and Day
SELECT hour_band, AVG(gmv) AS average_order_value
FROM orders_analysis
WHERE since_launch = 1
GROUP BY hour_band;

-- 5. On-time delivery percentage
SELECT hour_band,
  100.0 * AVG(CASE WHEN delivered_minutes <= promised_minutes
                   THEN 1.0 ELSE 0.0 END) AS on_time_percentage
FROM orders_analysis
WHERE since_launch = 1
GROUP BY hour_band;

-- 6. Average contribution before fixed store cost
SELECT hour_band, AVG(cm_before_store_cost) AS average_cm
FROM orders_analysis
WHERE since_launch = 1
GROUP BY hour_band;

-- 7. Night contribution by city
SELECT city, AVG(cm_before_store_cost) AS night_cm_per_order
FROM orders_analysis
WHERE since_launch = 1 AND hour_band = 'Night'
GROUP BY city
ORDER BY night_cm_per_order ASC;

-- 8. Night repeat customer rate
SELECT
  100.0 * SUM(CASE WHEN order_count >= 2 THEN 1 ELSE 0 END)
  / COUNT(*) AS repeat_rate
FROM (
  SELECT customer_id, COUNT(*) AS order_count
  FROM orders_analysis
  WHERE since_launch = 1 AND hour_band = 'Night'
  GROUP BY customer_id
);

-- 9. Experiment orders per assigned user
SELECT experiment_group, AVG(orders) AS orders_per_user
FROM experiment_users
GROUP BY experiment_group;
