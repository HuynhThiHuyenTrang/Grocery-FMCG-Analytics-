USE GrocerySales;
GO

-- ============================================================
-- Project 1 - Advanced Analysis: RFM, Cohort & Discount Elasticity
-- Scope: Valid non-null SalesDate records (2018-01-01 to 2018-05-09)
-- ============================================================


-- 1. RFM Base Metrics & Scoring (Reference Date = MAX(SalesDate) = 2018-05-09)

WITH MaxDate AS (
    SELECT MAX(CAST(SalesDate AS DATE)) AS ReferenceDate
    FROM sales
    WHERE SalesDate IS NOT NULL
),
CustomerRFM AS (
    SELECT
        c.CustomerID,
        CONCAT(c.FirstName, ' ', c.MiddleInitial, ' ', c.LastName) AS CustomerName,
        DATEDIFF(DAY, MAX(CAST(s.SalesDate AS DATE)), md.ReferenceDate) AS RecencyDays,
        COUNT(*) AS Frequency,
        SUM(p.Price * s.Quantity * (1 - s.Discount)) AS Monetary
    FROM sales s
    JOIN customers c
        ON s.CustomerID = c.CustomerID
    JOIN products p
        ON s.ProductID = p.ProductID
    CROSS JOIN MaxDate md
    WHERE s.SalesDate IS NOT NULL
    GROUP BY
        c.CustomerID,
        c.FirstName,
        c.MiddleInitial,
        c.LastName,
        md.ReferenceDate
),
RFMScores AS (
    SELECT
        CustomerID,
        CustomerName,
        RecencyDays,
        Frequency,
        Monetary,
        NTILE(5) OVER (ORDER BY RecencyDays DESC) AS R_Score,
        NTILE(5) OVER (ORDER BY Frequency ASC) AS F_Score,
        NTILE(5) OVER (ORDER BY Monetary ASC) AS M_Score
    FROM CustomerRFM
),
RFMSegmented AS (
    SELECT
        *,
        CASE
            WHEN R_Score >= 4 AND F_Score >= 4 AND M_Score >= 4 THEN 'Champions'
            WHEN R_Score >= 3 AND F_Score >= 3 AND M_Score >= 3 THEN 'Loyal Customers'
            WHEN R_Score >= 4 AND F_Score <= 2 THEN 'Recent / Promising'
            WHEN R_Score <= 2 AND F_Score >= 4 AND M_Score >= 4 THEN 'At Risk (High Value)'
            WHEN R_Score <= 2 AND M_Score >= 3 THEN 'Need Attention'
            ELSE 'Standard / Low Engagement'
        END AS CustomerSegment
    FROM RFMScores
)
SELECT
    CustomerSegment,
    COUNT(*) AS CustomerCount,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS CustomerSharePct,
    AVG(CAST(RecencyDays AS FLOAT)) AS AvgRecencyDays,
    AVG(CAST(Frequency AS FLOAT)) AS AvgFrequency,
    AVG(Monetary) AS AvgMonetary,
    SUM(Monetary) AS TotalRevenue,
    SUM(Monetary) * 100.0 / SUM(SUM(Monetary)) OVER () AS RevenueSharePct
FROM RFMSegmented
GROUP BY CustomerSegment
ORDER BY TotalRevenue DESC;
GO


-- 2. Monthly Cohort Retention Analysis (by First Purchase Month)

WITH CustomerTransactions AS (
    SELECT
        s.CustomerID,
        DATEFROMPARTS(YEAR(s.SalesDate), MONTH(s.SalesDate), 1) AS TxnMonth
    FROM sales s
    WHERE s.SalesDate IS NOT NULL
    GROUP BY
        s.CustomerID,
        DATEFROMPARTS(YEAR(s.SalesDate), MONTH(s.SalesDate), 1)
),
CustomerCohort AS (
    SELECT
        CustomerID,
        MIN(TxnMonth) AS CohortMonth
    FROM CustomerTransactions
    GROUP BY CustomerID
),
CohortActivity AS (
    SELECT
        cc.CohortMonth,
        DATEDIFF(MONTH, cc.CohortMonth, ct.TxnMonth) AS MonthIndex,
        COUNT(DISTINCT ct.CustomerID) AS ActiveCustomers
    FROM CustomerCohort cc
    JOIN CustomerTransactions ct
        ON cc.CustomerID = ct.CustomerID
    GROUP BY
        cc.CohortMonth,
        DATEDIFF(MONTH, cc.CohortMonth, ct.TxnMonth)
),
CohortSize AS (
    SELECT
        CohortMonth,
        COUNT(DISTINCT CustomerID) AS InitialCustomers
    FROM CustomerCohort
    GROUP BY CohortMonth
)
SELECT
    ca.CohortMonth,
    cs.InitialCustomers,
    ca.MonthIndex,
    ca.ActiveCustomers,
    ca.ActiveCustomers * 100.0 / cs.InitialCustomers AS RetentionRatePct
FROM CohortActivity ca
JOIN CohortSize cs
    ON ca.CohortMonth = cs.CohortMonth
ORDER BY
    ca.CohortMonth,
    ca.MonthIndex;
GO


-- 3. Discount Elasticity & Cannibalization Check (Units/Txn & Price Tier x Discount)

SELECT
    s.Discount,
    COUNT(*) AS TransactionCount,
    SUM(s.Quantity) AS UnitsSold,
    AVG(CAST(s.Quantity AS FLOAT)) AS AvgUnitsPerTransaction,
    AVG(p.Price) AS AvgUnitPrice,
    SUM(p.Price * s.Quantity) AS GrossSales,
    SUM(p.Price * s.Quantity * s.Discount) AS DiscountAmount,
    SUM(p.Price * s.Quantity * (1 - s.Discount)) AS DerivedRevenue,
    SUM(p.Price * s.Quantity * (1 - s.Discount)) / COUNT(*) AS AOV
FROM sales s
JOIN products p
    ON s.ProductID = p.ProductID
WHERE s.SalesDate IS NOT NULL
GROUP BY s.Discount
ORDER BY s.Discount;
GO


-- 4. Discount Impact by Product Price Tier (Checking Mix vs Cannibalization)

WITH ProductTiers AS (
    SELECT
        ProductID,
        Price,
        CASE
            WHEN Price < 25 THEN 'Low (<25)'
            WHEN Price < 60 THEN 'Mid (25-60)'
            ELSE 'High (>=60)'
        END AS PriceTier
    FROM products
)
SELECT
    pt.PriceTier,
    s.Discount,
    COUNT(*) AS TransactionCount,
    AVG(CAST(s.Quantity AS FLOAT)) AS AvgUnitsPerTransaction,
    SUM(p.Price * s.Quantity * (1 - s.Discount)) AS DerivedRevenue,
    SUM(p.Price * s.Quantity * (1 - s.Discount)) / COUNT(*) AS AOV
FROM sales s
JOIN products p
    ON s.ProductID = p.ProductID
JOIN ProductTiers pt
    ON p.ProductID = pt.ProductID
WHERE s.SalesDate IS NOT NULL
GROUP BY
    pt.PriceTier,
    s.Discount
ORDER BY
    pt.PriceTier,
    s.Discount;
GO
