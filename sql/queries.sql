
-- 1. What are the total sales for each country?
SELECT Country, SUM(TotalAmount) AS Total_Sales
FROM clean_transactions
WHERE IsCancellation = 0
AND Quantity > 0 AND Price > 0
GROUP BY Country
ORDER BY Total_Sales DESC;


-- 2. Which countries have sales above £10,000?
SELECT Country, SUM(TotalAmount) AS Total_Sales
FROM clean_transactions
WHERE IsCancellation = 0
AND Quantity > 0 AND Price > 0
GROUP BY Country
HAVING SUM(TotalAmount) > 10000
ORDER BY Total_Sales DESC;


-- 3. Which products have the highest sales?
SELECT Description, SUM(TotalAmount) AS Total_Sales
FROM clean_transactions
WHERE IsCancellation = 0
AND Quantity > 0 AND Price > 0
GROUP BY Description
ORDER BY Total_Sales DESC
LIMIT 10;


-- 4. How much does each customer spend and how many orders do they make?
SELECT
    spending."Customer ID",
    spending.Customer_Spending,
    orders.Total_Orders
FROM (
    SELECT "Customer ID", SUM(TotalAmount) AS Customer_Spending
    FROM clean_transactions
    WHERE IsCancellation = 0
    AND Quantity > 0 AND Price > 0
    AND "Customer ID" IS NOT NULL
    GROUP BY "Customer ID"
) AS spending
INNER JOIN (
    SELECT "Customer ID", COUNT(DISTINCT Invoice) AS Total_Orders
    FROM clean_transactions
    WHERE IsCancellation = 0
    AND Quantity > 0 AND Price > 0
    AND "Customer ID" IS NOT NULL
    GROUP BY "Customer ID"
) AS orders
ON spending."Customer ID" = orders."Customer ID"
ORDER BY spending.Customer_Spending DESC;


-- 5. What is the sales ranking of each country?
SELECT
    Country,
    SUM(TotalAmount) AS Total_Sales,
    RANK() OVER (ORDER BY SUM(TotalAmount) DESC) AS Sales_Rank
FROM clean_transactions
WHERE IsCancellation = 0
AND Quantity > 0 AND Price > 0
GROUP BY Country
ORDER BY Sales_Rank;
