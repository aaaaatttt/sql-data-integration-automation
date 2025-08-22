MERGE INTO Sales.OrderDetails AS Target
USING (SELECT * FROM dbo.OrderDetailsPlus) AS Source
ON Target.OrderID = Source.OrderID AND Target.ProductID = Source.ProductID
WHEN NOT MATCHED BY TARGET
    THEN INSERT (orderid, productid, unitprice, qty, discount)
    VALUES (Source.orderid, Source.productid, Source.unitprice, Source.qty, Source.discount);