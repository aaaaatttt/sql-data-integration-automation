/* Create the trigger to log updates on the OrderDetails table*/
CREATE TRIGGER trg_LogOrderDetailsUpdate
ON Sales.OrderDetails
AFTER UPDATE
AS
BEGIN
    INSERT INTO Sales.UpdateOrder (orderid, productid, updated_at)
    SELECT inserted.orderid, inserted.productid, GETDATE()
    FROM inserted;
END;
