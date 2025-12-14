CREATE DATABASE churn_dbCREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY,
    credit_score INT,
    country VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    tenure INT,
    balance NUMERIC,
    products_number INT,
    credit_card INT,
    active_member INT,
    estimated_salary NUMERIC,
    churn INT
);


SELECT COUNT(*) FROM customers;
SELECT * FROM customers LIMIT 5;

SELECT COUNT(*) AS total_customers FROM customers;

SELECT churn, COUNT(*) 
FROM customers
GROUP BY churn;

SELECT 
    ROUND(AVG(churn)::numeric, 2) AS churn_rate
FROM customers;

SELECT 
    country,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(AVG(churn)::numeric * 100, 2) AS churn_rate
FROM customers
GROUP BY country
ORDER BY churn_rate DESC;

SELECT 
    active_member,
    COUNT(*) AS total,
    ROUND(AVG(churn)::numeric * 100, 2) AS churn_rate
FROM customers
GROUP BY active_member;

SELECT 
    products_number,
    COUNT(*) AS total,
    ROUND(AVG(churn)::numeric * 100, 2) AS churn_rate
FROM customers
GROUP BY products_number
ORDER BY products_number;

SELECT
    CASE
        WHEN age < 30 THEN 'Under 30'
        WHEN age BETWEEN 30 AND 45 THEN '30-45'
        WHEN age BETWEEN 46 AND 60 THEN '46-60'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS total,
    ROUND(AVG(churn)::numeric * 100, 2) AS churn_rate
FROM customers
GROUP BY age_group
ORDER BY churn_rate DESC;


SELECT
    CASE
        WHEN balance = 0 THEN 'Zero Balance'
        WHEN balance < 50000 THEN 'Low Balance'
        WHEN balance BETWEEN 50000 AND 150000 THEN 'Medium Balance'
        ELSE 'High Balance'
    END AS balance_group,
    COUNT(*) AS total,
    ROUND(AVG(churn)::numeric * 100, 2) AS churn_rate
FROM customers
GROUP BY balance_group
ORDER BY churn_rate DESC;


i wrote few results . can u explain them

churn percentage is 20.37
Germany has more churn
Inactive users churn-total-4849, churn_rate-26.85
active users-total-5151,  churn_rate-14.27

product_number, total, churn_rate

1	5084	27.71
2	4590	7.58
3	266	82.71
4	60	100.00

"Low Balance"	75	34.67
"Medium Balance"	5339	24.11
"High Balance"	969	23.12
"Zero Balance"	3617	13.82

