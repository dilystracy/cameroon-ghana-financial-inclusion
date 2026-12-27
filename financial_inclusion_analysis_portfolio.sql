-- FINANCIAL INCLUSION ANALYSIS: CAMEROON VS GHANA
-- Data source: World Bank Global Findex Database 2025
-- Period: 2011-2024
-- Tool: MySQL
-- Purpose: Explore financial inclusion, mobile money, and digital financial usage trends.

-- 1. DATABASE SETUP

CREATE DATABASE IF NOT EXISTS financial_inclusion;
USE financial_inclusion;

-- 2. TABLE CREATION

CREATE TABLE IF NOT EXISTS findex_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country VARCHAR(50) NOT NULL,
    year INT NOT NULL,
    account DECIMAL(6,2),
    bank_account DECIMAL(6,2),
    mobile_money DECIMAL(6,2),
    digital_payment DECIMAL(6,2),
    digital_bill_payment DECIMAL(6,2),
    borrowed_any_money DECIMAL(6,2),
    domestic_remittances DECIMAL(6,2),
    mobile_money_meets_needs DECIMAL(6,2),
    mobile_money_users_want_bank DECIMAL(6,2)
);

-- 3. DATA INSERTION

INSERT INTO findex_data (
    country,
    year,
    account,
    bank_account,
    mobile_money,
    digital_payment,
    digital_bill_payment,
    borrowed_any_money,
    domestic_remittances,
    mobile_money_meets_needs,
    mobile_money_users_want_bank
)
VALUES
('Cameroon', 2011, 14.81, 14.81, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('Cameroon', 2014, 12.18, 11.35, 1.80, 7.74, NULL, 56.69, NULL, NULL, NULL),
('Cameroon', 2017, 34.59, 26.87, 15.14, 28.58, 4.13, 52.70, NULL, NULL, NULL),
('Cameroon', 2021, 51.65, 23.53, 42.43, 49.85, 11.59, 58.56, 39.92, NULL, NULL),
('Cameroon', 2024, 60.87, 21.00, 55.07, 59.64, 16.23, 69.23, 53.20, 64.33, 32.96),

('Ghana', 2011, 29.43, 29.43, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('Ghana', 2014, 40.51, 34.62, 13.01, 25.55, NULL, 36.66, NULL, NULL, NULL),
('Ghana', 2017, 57.72, 42.28, 38.95, 49.47, 5.36, 40.27, NULL, NULL, NULL),
('Ghana', 2021, 68.23, 39.20, 59.69, 65.57, 10.11, 52.21, 63.48, NULL, NULL),
('Ghana', 2024, 81.24, 38.74, 78.28, 80.36, 14.51, 74.24, 65.23, 69.82, 27.73);

-- 4. EXPLORATORY QUERIES

-- View the complete dataset
SELECT *
FROM findex_data;


-- View selected indicators
SELECT country, year, account, mobile_money
FROM findex_data;


-- View Ghana observations only
SELECT *
FROM findex_data
WHERE country = 'Ghana';


-- View Cameroon account and mobile money trends
SELECT year, account, mobile_money
FROM findex_data
WHERE country = 'Cameroon';


-- View recent Ghana observations
SELECT year, account, mobile_money
FROM findex_data
WHERE country = 'Ghana'
  AND year >= 2020;


-- Rank observations by account ownership
SELECT country, year, account
FROM findex_data
ORDER BY account DESC;


-- Identify observations where mobile money ownership exceeds 50%
SELECT country, year, mobile_money
FROM findex_data
WHERE mobile_money > 50
ORDER BY mobile_money DESC;

-- 5. ANALYTICAL QUERIES

-- Summary statistics for Cameroon account ownership
SELECT
    ROUND(AVG(account), 2) AS average_account,
    MIN(account) AS lowest_account,
    MAX(account) AS highest_account,
    COUNT(account) AS observations
FROM findex_data
WHERE country = 'Cameroon';


-- Compare average account ownership by country
SELECT
    country,
    ROUND(AVG(account), 2) AS avg_account_ownership,
    MIN(account) AS lowest_account_ownership,
    MAX(account) AS highest_account_ownership
FROM findex_data
GROUP BY country;


-- Compare mobile money ownership with traditional bank account ownership
SELECT
    country,
    year,
    account,
    bank_account,
    mobile_money,
    ROUND(mobile_money - bank_account, 2) AS mobile_vs_bank_gap
FROM findex_data
WHERE mobile_money IS NOT NULL
ORDER BY year, country;


-- Compare the latest financial inclusion indicators
SELECT
    country,
    account,
    bank_account,
    mobile_money,
    digital_payment,
    digital_bill_payment,
    borrowed_any_money,
    domestic_remittances
FROM findex_data
WHERE year = 2024;


-- Measure changes in account and mobile money ownership from 2014 to 2024
SELECT
    country,
    ROUND(
        MAX(CASE WHEN year = 2024 THEN account END) -
        MAX(CASE WHEN year = 2014 THEN account END), 2
    ) AS account_change_pp,

    ROUND(
        MAX(CASE WHEN year = 2024 THEN mobile_money END) -
        MAX(CASE WHEN year = 2014 THEN mobile_money END), 2
    ) AS mobile_money_change_pp
FROM findex_data
GROUP BY country;


-- Compare broad digital payment usage with digital bill payment
SELECT
    country,
    year,
    digital_payment,
    digital_bill_payment,
    ROUND(digital_payment - digital_bill_payment, 2) AS digital_usage_gap_pp
FROM findex_data
WHERE digital_payment IS NOT NULL
  AND digital_bill_payment IS NOT NULL
ORDER BY year, country;


-- Examine selected 2024 indicators related to financial activity
-- and potential unmet financial needs
SELECT
    country,
    borrowed_any_money,
    domestic_remittances,
    mobile_money_meets_needs,
    mobile_money_users_want_bank
FROM findex_data
WHERE year = 2024;


-- Check data completeness and missing observations
SELECT
    COUNT(*) AS total_rows,
    COUNT(account) AS account_available,
    COUNT(bank_account) AS bank_account_available,
    COUNT(mobile_money) AS mobile_money_available,
    COUNT(digital_payment) AS digital_payment_available,
    COUNT(digital_bill_payment) AS bill_payment_available,
    COUNT(domestic_remittances) AS remittances_available,
    COUNT(mobile_money_meets_needs) AS meets_needs_available
FROM findex_data;