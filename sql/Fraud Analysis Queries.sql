-- 1. Preview transactions
SELECT * FROM transactions LIMIT 10;

-- 2. Total transactions
SELECT COUNT(*) AS Total_Transactions
FROM transactions;

-- 3. Fraudulent transactions
SELECT COUNT(*) AS Fraudulent_Transactions
FROM transactions
WHERE Class = 1;

-- 4. Legitimate transactions
SELECT COUNT(*) AS Legitimate_Transactions
FROM transactions
WHERE Class = 0;

-- 5. Fraud percentage
SELECT
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS Fraudulent,
    ROUND(
        100.0 * SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Fraud_Percentage
FROM transactions;

-- 6. Highest transaction amount
SELECT MAX(Amount) AS Highest_Transaction
FROM transactions;

-- 7. Average transaction amount by type
SELECT
    CASE WHEN Class = 1 THEN 'Fraudulent'
         ELSE 'Legitimate' END AS Transaction_Type,
    ROUND(AVG(Amount), 2) AS Average_Amount
FROM transactions
GROUP BY Class;

-- 8. Fraud by amount range
SELECT
    CASE
        WHEN Amount < 50 THEN 'Under 50'
        WHEN Amount < 100 THEN '50-99'
        WHEN Amount < 500 THEN '100-499'
        ELSE '500 and above'
    END AS Amount_Range,
    COUNT(*) AS Fraud_Count
FROM transactions
WHERE Class = 1
GROUP BY Amount_Range
ORDER BY Fraud_Count DESC;

-- 9. Top 10 highest fraudulent transactions
SELECT Time, Amount
FROM transactions
WHERE Class = 1
ORDER BY Amount DESC
LIMIT 10;

-- 10. Fraud by time interval
SELECT
    CAST(Time / 3600 AS INTEGER) AS Hour_Interval,
    COUNT(*) AS Fraud_Count
FROM transactions
WHERE Class = 1
GROUP BY Hour_Interval
ORDER BY Hour_Interval;

-- 11. Verify total fraud count
SELECT SUM(Fraud_Count) AS Total_Fraud
FROM (
    SELECT COUNT(*) AS Fraud_Count
    FROM transactions
    WHERE Class = 1
    GROUP BY CAST(Time / 3600 AS INTEGER)
);
