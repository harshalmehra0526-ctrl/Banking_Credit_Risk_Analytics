USE Credit_Risk_Analytics;
CREATE TABLE credit_risk_data (
    ID INT PRIMARY KEY,
    LIMIT_BAL DECIMAL(12,2),
    SEX INT,
    EDUCATION INT,
    MARRIAGE INT,
    AGE INT,
    PAY_0 INT,
    PAY_2 INT,
    PAY_3 INT,
    PAY_4 INT,
    PAY_5 INT,
    PAY_6 INT,
    BILL_AMT1 DECIMAL(12,2),
    BILL_AMT2 DECIMAL(12,2),
    BILL_AMT3 DECIMAL(12,2),
    BILL_AMT4 DECIMAL(12,2),
    BILL_AMT5 DECIMAL(12,2),
    BILL_AMT6 DECIMAL(12,2),
    PAY_AMT1 DECIMAL(12,2),
    PAY_AMT2 DECIMAL(12,2),
    PAY_AMT3 DECIMAL(12,2),
    PAY_AMT4 DECIMAL(12,2),
    PAY_AMT5 DECIMAL(12,2),
    PAY_AMT6 DECIMAL(12,2),
    `default.payment.next.month` INT
);
SHOW TABLES;
SHOW TABLES;

SELECT
    COUNT(*) AS Total_Customers,
    SUM(`default.payment.next.month`) AS Defaulted_Customers,
    COUNT(*) - SUM(`default.payment.next.month`) AS Non_Defaulted_Customers,
    ROUND(AVG(`default.payment.next.month`) * 100, 2) AS Default_Rate_Percentage
FROM credit_risk_data;

SELECT
    SEX,
    COUNT(*) AS Total_Customers,
    SUM(`default.payment.next.month`) AS Defaulted_Customers,
    ROUND(AVG(`default.payment.next.month`) * 100, 2) AS Default_Rate_Percentage
FROM credit_risk_data
GROUP BY SEX
ORDER BY SEX;

SELECT
    EDUCATION,
    COUNT(*) AS Total_Customers,
    SUM(`default.payment.next.month`) AS Defaulted_Customers,
    ROUND(AVG(`default.payment.next.month`) * 100, 2) AS Default_Rate_Percentage
FROM credit_risk_data
GROUP BY EDUCATION
ORDER BY EDUCATION;

SELECT
    MARRIAGE,
    COUNT(*) AS Total_Customers,
    SUM(`default.payment.next.month`) AS Defaulted_Customers,
    ROUND(AVG(`default.payment.next.month`) * 100, 2) AS Default_Rate_Percentage
FROM credit_risk_data
GROUP BY MARRIAGE
ORDER BY MARRIAGE;

SELECT
    CASE
        WHEN AGE < 25 THEN 'Below 25'
        WHEN AGE BETWEEN 25 AND 35 THEN '25-35'
        WHEN AGE BETWEEN 36 AND 45 THEN '36-45'
        WHEN AGE BETWEEN 46 AND 55 THEN '46-55'
        ELSE 'Above 55'
    END AS Age_Group,
    COUNT(*) AS Total_Customers,
    SUM(`default.payment.next.month`) AS Defaulted_Customers,
    ROUND(AVG(`default.payment.next.month`) * 100, 2) AS Default_Rate
FROM credit_risk_data
GROUP BY Age_Group
ORDER BY MIN(AGE);

SELECT
    `default.payment.next.month` AS Default_Status,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(LIMIT_BAL), 2) AS Average_Credit_Limit,
    MIN(LIMIT_BAL) AS Minimum_Credit_Limit,
    MAX(LIMIT_BAL) AS Maximum_Credit_Limit
FROM credit_risk_data
GROUP BY `default.payment.next.month`
ORDER BY Default_Status;

SELECT
    PAY_0 AS Repayment_Status,
    COUNT(*) AS Total_Customers,
    SUM(`default.payment.next.month`) AS Defaulted_Customers,
    ROUND(AVG(`default.payment.next.month`) * 100, 2) AS Default_Rate
FROM credit_risk_data
GROUP BY PAY_0
ORDER BY PAY_0;

SELECT
    repayment_month,
    repayment_status,
    COUNT(*) AS Total_Customers,
    SUM(default_status) AS Defaulted_Customers,
    ROUND(AVG(default_status) * 100, 2) AS Default_Rate
FROM (
    SELECT 'PAY_2' AS repayment_month, PAY_2 AS repayment_status,
           `default.payment.next.month` AS default_status
    FROM credit_risk_data

    UNION ALL

    SELECT 'PAY_3', PAY_3, `default.payment.next.month`
    FROM credit_risk_data

    UNION ALL

    SELECT 'PAY_4', PAY_4, `default.payment.next.month`
    FROM credit_risk_data

    UNION ALL

    SELECT 'PAY_5', PAY_5, `default.payment.next.month`
    FROM credit_risk_data

    UNION ALL

    SELECT 'PAY_6', PAY_6, `default.payment.next.month`
    FROM credit_risk_data
) AS repayment_data
GROUP BY repayment_month, repayment_status
ORDER BY repayment_month, repayment_status;

SELECT
    `default.payment.next.month` AS Default_Status,
    ROUND(AVG(BILL_AMT1), 2) AS Avg_Bill_1,
    ROUND(AVG(BILL_AMT2), 2) AS Avg_Bill_2,
    ROUND(AVG(BILL_AMT3), 2) AS Avg_Bill_3,
    ROUND(AVG(BILL_AMT4), 2) AS Avg_Bill_4,
    ROUND(AVG(BILL_AMT5), 2) AS Avg_Bill_5,
    ROUND(AVG(BILL_AMT6), 2) AS Avg_Bill_6
FROM credit_risk_data
GROUP BY `default.payment.next.month`;

SELECT
    `default.payment.next.month` AS Default_Status,
    ROUND(AVG(PAY_AMT1), 2) AS Avg_Payment_1,
    ROUND(AVG(PAY_AMT2), 2) AS Avg_Payment_2,
    ROUND(AVG(PAY_AMT3), 2) AS Avg_Payment_3,
    ROUND(AVG(PAY_AMT4), 2) AS Avg_Payment_4,
    ROUND(AVG(PAY_AMT5), 2) AS Avg_Payment_5,
    ROUND(AVG(PAY_AMT6), 2) AS Avg_Payment_6
FROM credit_risk_data
GROUP BY `default.payment.next.month`;

WITH Risk_Segments AS (
    SELECT
        SEX,
        EDUCATION,
        MARRIAGE,
        COUNT(*) AS Total_Customers,
        ROUND(
            AVG(`default.payment.next.month`) * 100, 2
        ) AS Default_Rate
    FROM credit_risk_data
    GROUP BY SEX, EDUCATION, MARRIAGE
)
SELECT
    *,
    RANK() OVER (ORDER BY Default_Rate DESC) AS Risk_Rank
FROM Risk_Segments
ORDER BY Risk_Rank;

SELECT
    CASE
        WHEN LIMIT_BAL < 50000 THEN 'Below 50K'
        WHEN LIMIT_BAL BETWEEN 50000 AND 100000 THEN '50K-100K'
        WHEN LIMIT_BAL BETWEEN 100001 AND 300000 THEN '100K-300K'
        ELSE 'Above 300K'
    END AS Credit_Limit_Group,

    COUNT(*) AS Total_Customers,

    SUM(`default.payment.next.month`) AS Defaulted_Customers,

    ROUND(
        AVG(`default.payment.next.month`) * 100, 2
    ) AS Default_Rate

FROM credit_risk_data
GROUP BY Credit_Limit_Group
ORDER BY MIN(LIMIT_BAL);

SELECT
    PAY_0 AS Repayment_Status,
    `default.payment.next.month` AS Default_Status,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(LIMIT_BAL), 2) AS Average_Credit_Limit
FROM credit_risk_data
GROUP BY
    PAY_0,
    `default.payment.next.month`
ORDER BY
    PAY_0,
    Default_Status;
    
SELECT
    ID,
    LIMIT_BAL AS Credit_Limit,
    AGE,
    PAY_0 AS Repayment_Status,
    `default.payment.next.month` AS Default_Status,
    CASE
        WHEN PAY_0 >= 2 THEN 'High Risk'
        WHEN PAY_0 = 1 THEN 'Medium Risk'
        ELSE 'Lower Repayment Risk'
    END AS Repayment_Risk_Category
FROM credit_risk_data
ORDER BY
    PAY_0 DESC,
    LIMIT_BAL ASC
LIMIT 100;

SELECT
    PAY_0 AS Repayment_Status,
    COUNT(*) AS Total_Customers,
    SUM(`default.payment.next.month`) AS Defaulted_Customers,
    ROUND(
        AVG(`default.payment.next.month`) * 100, 2
    ) AS Default_Rate
FROM credit_risk_data
WHERE PAY_0 > 0
GROUP BY PAY_0
HAVING COUNT(*) >= 100
ORDER BY Default_Rate DESC;



