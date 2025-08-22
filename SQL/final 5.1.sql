/*Query to find customers with the highest number of orders*/
SELECT * 
FROM Sales.Orders 
WHERE custid IN (
    SELECT custid 
    FROM Sales.Orders
    GROUP BY custid
    HAVING COUNT(orderid) = (
        SELECT MAX(OrderCount)
        FROM (
            SELECT custid, COUNT(orderid) AS OrderCount
            FROM Sales.Orders
            GROUP BY custid
        ) AS CustomerOrderCounts
    )
);
