
-- Database Exploration
show tables;
desc customer;
select * from customer limit 10;

-- Dataset Overview
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT invoice_no) AS unique_invoices,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM customer;

-- Identifying missing values
SELECT
    COUNT(*) AS total_records,

    SUM(CASE WHEN invoice_no IS NULL
        OR TRIM(invoice_no) = '' THEN 1 ELSE 0 END) AS missing_invoice,

    SUM(CASE WHEN customer_id IS NULL
        OR TRIM(customer_id) = '' THEN 1 ELSE 0 END) AS missing_customer,

    SUM(CASE WHEN gender IS NULL
        OR TRIM(gender) = '' THEN 1 ELSE 0 END) AS missing_gender,

    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS missing_age,

    SUM(CASE WHEN category IS NULL
        OR TRIM(category) = '' THEN 1 ELSE 0 END) AS missing_category,

    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantity,

    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS missing_price,

    SUM(CASE WHEN payment_method IS NULL
        OR TRIM(payment_method) = '' THEN 1 ELSE 0 END) AS missing_payment,

    SUM(CASE WHEN invoice_date IS NULL
        OR TRIM(invoice_date) = '' THEN 1 ELSE 0 END) AS missing_date,

    SUM(CASE WHEN shopping_mall IS NULL
        OR TRIM(shopping_mall) = '' THEN 1 ELSE 0 END) AS missing_mall
FROM customer;


-- Data Quality and Stastical Checks
SELECT
    MIN(age) AS minimum_age,
    MAX(age) AS maximum_age,
    AVG(age) AS average_age,

    MIN(quantity) AS minimum_quantity,
    MAX(quantity) AS maximum_quantity,

    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price,
    ROUND(AVG(price), 2) AS average_price,

    SUM(CASE WHEN age <= 0 THEN 1 ELSE 0 END)
        AS invalid_age,

    SUM(CASE WHEN quantity <= 0 THEN 1 ELSE 0 END)
        AS invalid_quantity,

    SUM(CASE WHEN price <= 0 THEN 1 ELSE 0 END)
        AS invalid_price

FROM customer;


-- Date validation and coverage
SELECT
    MIN(STR_TO_DATE(invoice_date, '%d-%m-%Y'))
        AS earliest_date,

    MAX(STR_TO_DATE(invoice_date, '%d-%m-%Y'))
        AS latest_date,

    COUNT(DISTINCT STR_TO_DATE(invoice_date, '%d-%m-%Y'))
        AS unique_dates,

    SUM(
        CASE
            WHEN STR_TO_DATE(invoice_date, '%d-%m-%Y') IS NULL
            THEN 1
            ELSE 0
        END
    ) AS invalid_dates

FROM customer;

-- sales calculation and metric validation
SELECT
    COUNT(*) AS total_transactions,

    ROUND(SUM(price), 2) AS sum_of_price,

    ROUND(SUM(quantity * price), 2)
        AS quantity_multiplied_by_price,

    ROUND(AVG(quantity), 2) AS average_quantity,

    ROUND(AVG(price), 2) AS average_price

FROM customer;


-- calculating sales revenue
SELECT
    invoice_no,
    customer_id,
    category,
    quantity,
    price,
    ROUND(quantity * price, 2) AS calculated_revenue
FROM customer
LIMIT 15;

SELECT
    invoice_no,
    customer_id,
    category,
    quantity,
    price AS unit_price,
    ROUND(quantity * price, 2) AS revenue
FROM customer
LIMIT 15;

-- calculating total revenue and average transaction value
SELECT
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(quantity * price), 2) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS average_transaction_value
FROM customer;


-- category-wise sales performance analysis
SELECT
    category,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(quantity * price), 2) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS avg_transaction_value
FROM customer
GROUP BY category
ORDER BY total_revenue DESC;


-- Shopping mall performance analysis
SELECT
    shopping_mall,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(quantity * price), 2) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS avg_transaction_value
FROM customer
GROUP BY shopping_mall
ORDER BY total_revenue DESC;

-- customer Demographic analysis
SELECT
    gender,
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56-69'
    END AS age_group,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(quantity * price), 2) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS avg_transaction_value
FROM customer
GROUP BY
    gender,
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56-69'
    END
ORDER BY gender, age_group;


-- Payment method analysis
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(quantity * price), 2) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS avg_transaction_value
FROM customer
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- monthly and yearly sales trend analysis
SELECT
    DATE_FORMAT(
        STR_TO_DATE(invoice_date, '%d-%m-%Y'),
        '%Y-%m'
    ) AS sales_month,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM customer
GROUP BY sales_month
ORDER BY sales_month;


SELECT
    YEAR(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS sales_year,
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(quantity * price), 2) AS total_revenue,
    ROUND(AVG(quantity * price), 2) AS avg_transaction_value
FROM customer
GROUP BY sales_year
ORDER BY sales_year;




