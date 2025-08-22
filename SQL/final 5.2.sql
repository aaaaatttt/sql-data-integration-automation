/* Query to find the product(s) with the highest total quantity sold*/
SELECT productid, SUM(qty) AS TotalQuantity
FROM Sales.OrderDetails
GROUP BY productid
HAVING SUM(qty) = (
    SELECT MAX(TotalQuantity)
    FROM (
        SELECT productid, SUM(qty) AS TotalQuantity
        FROM Sales.OrderDetails
        GROUP BY productid
    ) AS ProductTotals
);
