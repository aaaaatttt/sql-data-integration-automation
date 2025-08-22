/* Perform an update on the Sales.OrderDetails table to trigger the logging*/
UPDATE Sales.OrderDetails
SET qty = qty + 1  
WHERE orderid = 10248 AND productid = 11;  
