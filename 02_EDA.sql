
-- ==========================================
-- PROJECT: Telco Customer Churn Analysis
-- FILE:

USE telco_churn_db;

-- Calculate the overall churn rate
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND((SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2)
    AS churn_rate_percentage
    FROM customers_flat;


SELECT 
    contract,
    COUNT(*) AS total_customers,
    SUM(
        CASE WHEN churn = 'Yes' THEN 1 ELSE 0  END) AS churned_customers,
        ROUND((SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100,2 )
        AS churn_rate_percentage
FROM customers_flat
GROUP BY contract;

SELECT 
    internetservice,
    COUNT(*) AS total_customers,
    SUM(
        CASE WHEN churn = 'Yes' THEN 1 ELSE 0  END) AS churned_customers,
        ROUND((SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100,2 )
        AS churn_rate_percentage
FROM customers_flat
GROUP BY internetservice;