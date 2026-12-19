-- queries.sql  |  Table: cart_sessions (imported from cleaned_sessions.csv)
-- Outlier rule used everywhere: Value_Flag = 'OK' (same as the Excel Value_Flag column)

-- Query 1: Overall conversion rate
SELECT COUNT(*) AS total_sessions,
       SUM(CASE WHEN Drop_off_Stage = 'Success' THEN 1 ELSE 0 END) AS purchases,
       ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS conversion_pct
FROM cart_sessions;

-- Query 2: Sessions ending at each stage
SELECT Drop_off_Stage, COUNT(*) AS sessions
FROM cart_sessions
GROUP BY Drop_off_Stage
ORDER BY sessions DESC;

-- Query 3: Cart abandonment rate by Prime status (swap column for Device_Type / Traffic_Source)
SELECT Prime_Member_Status,
       COUNT(*) AS cart_sessions,
       SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) AS abandoned,
       ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS abandonment_pct
FROM cart_sessions
WHERE Items_in_Cart > 0
GROUP BY Prime_Member_Status;

-- Query 4: Revenue at risk by traffic source (outliers and blank values excluded)
SELECT Traffic_Source,
       COUNT(*) AS abandoned_carts,
       ROUND(SUM(Total_Cart_Value), 2) AS revenue_at_risk,
       ROUND(AVG(Total_Cart_Value), 2) AS avg_abandoned_cart
FROM cart_sessions
WHERE Items_in_Cart > 0
  AND Drop_off_Stage <> 'Success'
  AND Value_Flag = 'OK'
  AND Total_Cart_Value IS NOT NULL
GROUP BY Traffic_Source
ORDER BY revenue_at_risk DESC;

-- Query 5: Customer segments (blank or outlier values on abandoned carts = Unclassified)
SELECT CASE
         WHEN Items_in_Cart = 0 THEN 'Browsers'
         WHEN Drop_off_Stage = 'Success' THEN 'Purchasers'
         WHEN Total_Cart_Value IS NULL OR Value_Flag = 'Outlier' THEN 'Unclassified'
         WHEN Total_Cart_Value < 50 THEN 'Low-Value Abandoners'
         WHEN Total_Cart_Value < 150 THEN 'Mid-Value Abandoners'
         ELSE 'High-Value Abandoners'
       END AS segment,
       COUNT(*) AS sessions,
       ROUND(SUM(CASE WHEN Value_Flag = 'OK' THEN Total_Cart_Value END), 2) AS total_value
FROM cart_sessions
GROUP BY segment
ORDER BY sessions DESC;
