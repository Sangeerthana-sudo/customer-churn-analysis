
USE churn_analysis;



SELECT * FROM customers LIMIT 10;
SELECT COUNT(*) FROM customers; 

SELECT COUNT(*) AS Total_Customers
FROM customers;

SELECT COUNT(*) AS Churned_Customers
FROM customers
WHERE Churn = 'Yes';

SELECT
    ROUND(
        SUM(CASE WHEN Churn = 'Yes'
            THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Churn_Rate
FROM customers; 

SELECT COUNT(*) AS Active_Customers
FROM customers
WHERE Churn = 'No'; 

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes'
        THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes'
            THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Churn_Percentage
FROM customers
GROUP BY Contract
ORDER BY Churn_Percentage DESC; 

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(ChurnFlag) AS Churned_Customers,
    ROUND(AVG(ChurnFlag)*100,2) AS Churn_Rate
FROM customers
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

SELECT
    TenureBand,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(ChurnFlag)*100,2) AS Churn_Rate
FROM customers
GROUP BY TenureBand
ORDER BY Churn_Rate DESC;

SELECT
    CustomerID,
    TenureMonths,
    Contract,
    MonthlyCharges,
    SupportTicketsLast90Days,
    LatePaymentsLast90Days
FROM customers
WHERE Churn = 'No'
AND (
    Contract = 'Month-to-month'
    OR TenureMonths <= 12
    OR SupportTicketsLast90Days >= 3
    OR LatePaymentsLast90Days >= 2
)
ORDER BY SupportTicketsLast90Days DESC; 

SELECT
    Churn,
    ROUND(AVG(MonthlyCharges),2) AS Average_Monthly_Charges
FROM customers
GROUP BY Churn; 