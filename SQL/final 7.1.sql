-- Create the stored procedure to calculate average sales by employee ID
CREATE PROCEDURE CalculateAverageSaleByEmployeeID
    @empid INT,
    @month INT,
    @year INT
AS
BEGIN
    SELECT AVG(od.unitprice * od.qty * (1 - od.discount)) AS AverageSale
    FROM Sales.Orders o
    JOIN Sales.OrderDetails od ON o.orderid = od.orderid
    WHERE o.empid = @empid
    AND MONTH(o.orderdate) = @month
    AND YEAR(o.orderdate) = @year;
END;
