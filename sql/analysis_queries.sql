USE fraud_detection;

-- 1. Total transactions and fraud rate
SELECT 
    COUNT(*) AS total_transactions,
    SUM(Class) AS total_fraud,
    ROUND(SUM(Class)/COUNT(*)*100, 4) AS fraud_percentage
FROM transactions;

-- 2. Average amount by class
SELECT 
    Class,
    ROUND(AVG(Amount), 2) AS avg_amount,
    ROUND(MAX(Amount), 2) AS max_amount,
    ROUND(MIN(Amount), 2) AS min_amount
FROM transactions
GROUP BY Class;

-- 3. Fraud by amount range
SELECT
    CASE 
        WHEN Amount < 10 THEN 'Under 10'
        WHEN Amount BETWEEN 10 AND 100 THEN '10-100'
        WHEN Amount BETWEEN 100 AND 500 THEN '100-500'
        ELSE 'Above 500'
    END AS amount_range,
    COUNT(*) AS fraud_count
FROM transactions
WHERE Class = 1
GROUP BY amount_range
ORDER BY fraud_count DESC;

-- 4. Top 10 highest fraud amounts
SELECT Amount, Time
FROM transactions
WHERE Class = 1
ORDER BY Amount DESC
LIMIT 10;

-- 5. Fraud rate by time of day
SELECT 
    FLOOR(Time/3600) AS hour,
    COUNT(*) AS total,
    SUM(Class) AS fraud_count,
    ROUND(SUM(Class)/COUNT(*)*100, 4) AS fraud_rate
FROM transactions
GROUP BY hour
ORDER BY hour;