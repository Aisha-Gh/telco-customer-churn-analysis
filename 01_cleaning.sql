USE telco_churn_db;

SELECT * FROM customers_flat LIMIT 10;

SELECT
    customerid, tenure, monthlycharges, totalcharges, churn
    FROM customers_flat
    WHERE tenure = 0;

    UPDATE customers_flat
    SET totalcharges = '0'
    WHERE totalcharges = ' ';

    ALTER TABLE customers_flat
    MODIFY COLUMN totalcharges DECIMAL(10,2);