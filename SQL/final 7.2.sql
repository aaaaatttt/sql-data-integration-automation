-- Create the stored procedure to get order details based on year and month
CREATE PROCEDURE GetOrderDetails
    @custid INT,
    @month INT,
    @year INT
AS
BEGIN
    SELECT o.orderid, od.productid, od.unitprice, od.qty, od.discount
    FROM Sales.Orders o
    JOIN Sales.OrderDetails od ON o.orderid = od.orderid
    WHERE o.custid = @custid
    AND MONTH(o.orderdate) = @month
    AND YEAR(o.orderdate) = @year;
END;
