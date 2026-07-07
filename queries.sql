
SELECT *
FROM orders;

SELECT OrderID, Product, TotalPrice
FROM orders;

SELECT COUNT(*) AS TotalOrders
FROM orders;

SELECT SUM(TotalPrice) AS TotalRevenue
FROM orders;

SELECT AVG(TotalPrice) AS AverageOrderValue
FROM orders;

SELECT MAX(TotalPrice) AS HighestOrderValue
FROM orders;

SELECT MIN(TotalPrice) AS LowestOrderValue
FROM orders;

SELECT *
FROM orders
WHERE TotalPrice > 1000;

SELECT *
FROM orders
WHERE PaymentMethod = 'Credit Card';

SELECT *
FROM orders
ORDER BY TotalPrice DESC;

SELECT PaymentMethod,
    COUNT(*) AS TotalOrders
FROM orders
GROUP BY PaymentMethod;  

FOR BUISNESS ANALYSIS..........
Which product sold the most?

SELECT Product,
    SUM(Quantity) AS TotalSold
FROM orders
GROUP BY Product
ORDER BY TotalSold DESC;

chair sold the most .


Which product generated greatest revenue?

SELECT Product,
    SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY Product
ORDER BY Revenue DESC;

chair generated best revenue.

the top 5 most expensive orders?

SELECT OrderID,
    CustomerID,
    Product,
    TotalPrice
FROM orders
ORDER BY TotalPrice DESC
LIMIT 5;