/* Query to find the average order total for customers who placed more than 5 orders*/
SELECT O.custid, AVG(OrderTotals.TotalAmount) AS AverageOrderTotal
FROM (
    SELECT OD.orderid, SUM(OD.unitprice * OD.qty * (1 - OD.discount)) AS TotalAmount
    FROM Sales.OrderDetails OD
    GROUP BY OD.orderid
) AS OrderTotals
JOIN Sales.Orders O ON O.orderid = OrderTotals.orderid
GROUP BY O.custid
HAVING COUNT(O.orderid) > 5;

