DROP TABLE IF EXISTS Client

CREATE TABLE clients (
    id INTEGER PRIMARY KEY,
    limit_bal INTEGER,
    sex INTEGER,
    education INTEGER,
    marriage INTEGER,
    age INTEGER,
    pay_0 INTEGER,
    pay_2 INTEGER,
    pay_3 INTEGER,
    pay_4 INTEGER,
    pay_5 INTEGER,
    pay_6 INTEGER,
    bill_amt1 INTEGER,
    bill_amt2 INTEGER,
    bill_amt3 INTEGER,
    bill_amt4 INTEGER,
    bill_amt5 INTEGER,
    bill_amt6 INTEGER,
    pay_amt1 INTEGER,
    pay_amt2 INTEGER,
    pay_amt3 INTEGER,
    pay_amt4 INTEGER,
    pay_amt5 INTEGER,
    pay_amt6 INTEGER,
    default_next_month INTEGER
);
SELECT * FROM clients 
LIMIT 10;

SELECT COUNT(*) AS total_customers
FROM public.clients;

SELECT SUM(default_next_month) AS total_defaults
FROM public.clients;

SELECT
    COUNT(*) AS total_customers,
    SUM(default_next_month) AS total_defaults,
    ROUND(
        AVG(default_next_month) * 100, 2
    ) AS default_rate
FROM public.clients;

SELECT
    CASE
        WHEN age < 25 THEN 'Under 25'
        WHEN age < 35 THEN '25-34'
        WHEN age < 45 THEN '35-44'
        WHEN age < 55 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(default_next_month) AS defaults,
    ROUND(AVG(default_next_month) * 100, 2)
        AS default_rate
FROM public.clients
GROUP BY age_group
ORDER BY default_rate DESC;


SELECT
    CASE
        WHEN limit_bal < 100000 THEN 'Under 100k'
        WHEN limit_bal < 200000 THEN '100k-199k'
        ELSE '200k+'
    END AS limit_group,
    COUNT(*) AS total_customers,
    ROUND(AVG(default_next_month) * 100, 2)
        AS default_rate
FROM public.clients
GROUP BY limit_group
ORDER BY default_rate DESC;

SELECT
    CASE
        WHEN pay_0 > 0 THEN 'Positive status'
        ELSE 'Non-positive status'
    END AS repayment_status,
    COUNT(*) AS total_customers,
    ROUND(AVG(default_next_month) * 100, 2)
        AS default_rate
FROM public.clients
GROUP BY repayment_status;


SELECT
    COUNT(*) AS total_customers,
    SUM(default_next_month) AS total_defaults,
    ROUND(AVG(default_next_month) * 100, 2) AS default_rate
FROM public.clients;




-- SELECT current_user;