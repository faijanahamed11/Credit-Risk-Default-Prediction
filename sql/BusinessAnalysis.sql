-- 1. What is the overall credit default rate?
-- Business question: Out of all customers, how many defaulted on their next payment?
USE CreditRiskAnalysis;

with customer_summary as (
    select count(*) as total_customers,
    sum(cast(default_next_month as int)) as defaulted_customers
    from credit_card_customers
)

select 
    total_customers,
    defaulted_customers,
    total_customers - defaulted_customers as non_defaulted_customers,
    cast(100 * defaulted_customers / total_customers as decimal(5,2)) as default_rate_percentage
from customer_summary;

-- 2. Which credit limit groups have the highest default rate?
-- Business question: Are customers with lower credit limits more likely to default?

select top 10* from credit_card_customers
order by LIMIT_BAL asc;

SELECT 
    CASE 
        WHEN LIMIT_BAL < 50000 THEN 'Below 50k'
        WHEN LIMIT_BAL < 100000 THEN '50k - 99k'
        WHEN LIMIT_BAL < 200000 THEN '100k - 199k'
        WHEN LIMIT_BAL < 500000 THEN '200k - 499k'
        ELSE '50k and Above'
    END AS credit_limit_group,

    COUNT(*) AS total_customers,
    SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) AS Defaulted_Customers,

    CAST(
        100 * SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Default_Rate
FROM credit_card_customers
GROUP BY 
    CASE 
        WHEN LIMIT_BAL < 50000 THEN 'Below 50k'
        WHEN LIMIT_BAL < 100000 THEN '50k - 99k'
        WHEN LIMIT_BAL < 200000 THEN '100k - 199k'
        WHEN LIMIT_BAL < 500000 THEN '200k - 499k'
        ELSE '50k and Above'
    END 
ORDER BY Default_Rate DESC;

-- 3. Which age group has the highest default rate?
-- Business question: How does default behaviour vary across age groups?

select top 10* from credit_card_customers;

select count(*) from credit_card_customers
where age > 25 and age < 30;

select max(age) from credit_card_customers;

SELECT
    CASE 
        WHEN AGE < 25 THEN 'Below 25'
        WHEN AGE BETWEEN 25 AND 34 THEN '25-34'
        WHEN AGE BETWEEN 35 AND 44 THEN '35-44'
        WHEN AGE BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55 and Above'
    END AS age_group_customers,

    SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) as default_customers,
    COUNT(*) AS total_customers,

    CAST(100 * SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) / COUNT(*) AS decimal(5,2)) AS default_percentage
    
FROM credit_card_customers
GROUP BY 
    CASE 
        WHEN AGE < 25 THEN 'Below 25'
        WHEN AGE BETWEEN 25 AND 34 THEN '25-34'
        WHEN AGE BETWEEN 35 AND 44 THEN '35-44'
        WHEN AGE BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55 and Above'
    END
ORDER BY default_percentage DESC;

-- 4. Does recent repayment behaviour indicate default risk?
-- Business question: Are customers with recent payment delays more likely to default?

select top 10* from credit_card_customers;

select  
    PAY_0,
    BILL_AMT1,
    PAY_AMT1,
    DEFAULT_NEXT_MONTH
from credit_card_customers;

SELECT
    CASE
        WHEN PAY_0 = -2 THEN 'No Consumption'
        WHEN PAY_0 = -1 THEN 'Paid Duly'
        WHEN PAY_0 = 0 THEN 'Revolving Credit'
        ELSE 'Payment Delayed'
    END AS Repayment_Status,

    COUNT(*) AS Total_Customers,

    CAST(
        100.0 * SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Default_Rate
FROM credit_card_customers
GROUP BY
    CASE
        WHEN PAY_0 = -2 THEN 'No Consumption'
        WHEN PAY_0 = -1 THEN 'Paid Duly'
        WHEN PAY_0 = 0 THEN 'Revolving Credit'
        ELSE 'Payment Delayed'
    END
ORDER BY Default_Rate DESC;



-- 5. How does the number of delayed repayment months affect default risk?
-- Business question: Are customers with repeated payment delays more likely to default?

select top 10* from credit_card_customers;

select 
    PAY_0,
    PAY_2,
    PAY_3,
    PAY_4,
    PAY_5,
    PAY_6,
    DEFAULT_NEXT_MONTH
FROM credit_card_customers;

WITH Customer_Delays AS (
    SELECT
        -- id,
        DEFAULT_NEXT_MONTH,
        CASE WHEN PAY_0 >= 1 THEN 1 ELSE 0 END +
        CASE WHEN PAY_2 >= 1 THEN 1 ELSE 0 END +
        CASE WHEN PAY_3 >= 1 THEN 1 ELSE 0 END +
        CASE WHEN PAY_4 >= 1 THEN 1 ELSE 0 END +
        CASE WHEN PAY_5 >= 1 THEN 1 ELSE 0 END +
        CASE WHEN PAY_6 >= 1 THEN 1 ELSE 0
        END AS Delayed_Months
    FROM credit_card_customers
)

SELECT 
    CASE 
        WHEN Delayed_Months = 0 THEN 'No Delays'
        WHEN Delayed_Months BETWEEN 1 AND 2 THEN '1-2 Months'
        WHEN Delayed_Months BETWEEN 3 AND 4 THEN '3-4 Months'
        ELSE '5 and Above'
    END AS Delay_Group,

    COUNT(*) AS Total_Customers,
    SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) AS Default_Customers,
    CAST(
        100 * SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) / COUNT(*) 
        AS DECIMAL(5,2)
    ) AS Default_Rate
FROM Customer_Delays
GROUP BY
    CASE 
        WHEN Delayed_Months = 0 THEN 'No Delays'
        WHEN Delayed_Months BETWEEN 1 AND 2 THEN '1-2 Months'
        WHEN Delayed_Months BETWEEN 3 AND 4 THEN '3-4 Months'
        ELSE '5 and Above'
    END
ORDER BY Default_Rate DESC;

-- 6. Which customers have high credit utilization?
-- Business question: Are customers using most or more than their available credit more likely to default?

-- We'll calculate:

-- Credit Utilization = (Latest Bill Amount / Credit Limit) × 100

select top 100* from credit_card_customers;

select 
    bill_amt1,
    limit_bal
from credit_card_customers;

WITH credit_utilization AS (
    SELECT 
        DEFAULT_NEXT_MONTH,
        100 * BILL_AMT1 / NULLIF(LIMIT_BAL, 0) AS UT_Rate
    FROM credit_card_customers
)
SELECT 
    CASE 
        WHEN UT_Rate < 30 THEN 'Below 30%'
        WHEN UT_Rate < 60 THEN '30-59%'
        WHEN UT_Rate <= 100 THEN '60-100%'
        ELSE 'Above 100%'
    END AS UT_Group,

    COUNT(*) AS Total_Customers,
    SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) AS Default_Customers,
    CAST(
        100 * SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Default_Rate

FROM credit_utilization
WHERE UT_Rate > 0
GROUP BY 
    CASE 
        WHEN UT_Rate < 30 THEN 'Below 30%'
        WHEN UT_Rate < 60 THEN '30-59%'
        WHEN UT_Rate <= 100 THEN '60-100%'
        ELSE 'Above 100%'
    END
ORDER BY Default_Rate DESC;

-- 7. How do average bill amounts and payments differ between defaulters and non-defaulters?
-- Business question: Do customers who default have different billing and payment patterns?

select top 100* from credit_card_customers;

SELECT
    DEFAULT_NEXT_MONTH,
    COUNT(*) AS Total_Customers,
    AVG(CAST(BILL_AMT1 AS DECIMAL(18,2))) AS Avg_Bill_Amount,
    AVG(CAST(PAY_AMT1 AS DECIMAL(18,2))) AS Avg_Payment_Amount,
    AVG(CAST(LIMIT_BAL AS DECIMAL(18,2))) AS Avg_Credit_Limit
FROM credit_card_customers
GROUP BY DEFAULT_NEXT_MONTH
ORDER BY DEFAULT_NEXT_MONTH;

-- 8. How has repayment delinquency changed over six months?
-- Business question: Is the number of customers experiencing payment delays increasing or decreasing?
select top 100* from credit_card_customers;

WITH Monthly_Delays AS
(
    SELECT 'September' AS Statement_Month, 1 AS Month_Order, PAY_0 AS Repayment_Status
    FROM credit_card_customers

    UNION ALL

    SELECT 'August', 2, PAY_2 FROM credit_card_customers

    UNION ALL

    SELECT 'July', 3, PAY_3 FROM credit_card_customers

    UNION ALL

    SELECT 'June', 4, PAY_4 FROM credit_card_customers

    UNION ALL

    SELECT 'May', 5, PAY_5 FROM credit_card_customers

    UNION ALL

    SELECT 'April', 6, PAY_6 FROM credit_card_customers
)

SELECT
    Statement_Month,

    COUNT(*) AS Total_Customers,

    SUM(CASE WHEN Repayment_Status >= 1 THEN 1 ELSE 0 END)
        AS Delayed_Customers,

    CAST(
        100.0 * SUM(CASE WHEN Repayment_Status >= 1 THEN 1 ELSE 0 END)
        / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Delay_Percentage

FROM Monthly_Delays
GROUP BY Statement_Month, Month_Order
ORDER BY Month_Order DESC;

-- 9. Who are the top 10 customers with the highest outstanding bill amounts?
-- Business question: Which customers have the largest latest statement balances?

SELECT TOP 10
    ID,
    LIMIT_BAL,
    BILL_AMT1 AS Latest_Bill_Amount,
    PAY_AMT1 AS Latest_Payment_Amount,
    DEFAULT_NEXT_MONTH
FROM credit_card_customers
ORDER BY BILL_AMT1 DESC;

-- 10. Does education category show differences in default rates?
-- Business question: How does the default rate vary across education categories in this historical dataset?

SELECT
    CASE
        WHEN EDUCATION = 1 THEN 'Graduate School'
        WHEN EDUCATION = 2 THEN 'University'
        WHEN EDUCATION = 3 THEN 'High School'
        WHEN EDUCATION = 4 THEN 'Others'
        ELSE 'Unknown / Unspecified'
    END AS Education_Category,

    COUNT(*) AS Total_Customers,

    CAST(
        100.0 * SUM(CAST(DEFAULT_NEXT_MONTH AS INT)) / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Default_Rate

FROM credit_card_customers
GROUP BY
    CASE
        WHEN EDUCATION = 1 THEN 'Graduate School'
        WHEN EDUCATION = 2 THEN 'University'
        WHEN EDUCATION = 3 THEN 'High School'
        WHEN EDUCATION = 4 THEN 'Others'
        ELSE 'Unknown / Unspecified'
    END
ORDER BY Default_Rate DESC;