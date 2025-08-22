-- Step 1: Enable IDENTITY_INSERT for Sales.Orders
SET IDENTITY_INSERT Sales.Orders ON;

-- Step 2: Perform the MERGE operation
MERGE INTO Sales.Orders AS Target
USING (SELECT * FROM dbo.OrderPlus) AS Source
ON Target.OrderID = Source.OrderID
WHEN NOT MATCHED BY TARGET
    THEN INSERT (orderid, custid, empid, orderdate, requireddate, shippeddate, shipperid, freight, 
	shipname, shipaddress, shipcity, shipregion, shippostalcode, shipcountry)
    VALUES (Source.orderid, Source.custid, Source.empid, Source.orderdate, Source.requireddate, 
	Source.shippeddate, Source.shipperid, Source.freight, Source.shipname, Source.shipaddress, 
	Source.shipcity, Source.shipregion, Source.shippostalcode, Source.shipcountry);


-- Step 3: Disable IDENTITY_INSERT for Sales.Orders
SET IDENTITY_INSERT Sales.Orders OFF;