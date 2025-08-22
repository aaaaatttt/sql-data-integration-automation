/*Create the UpdateOrder table to store update details*/
CREATE TABLE Sales.UpdateOrder (
    detailid INT IDENTITY(1,1) PRIMARY KEY,
    orderid INT NOT NULL,
	productid INT NOT NULL,
    updated_at DATETIME DEFAULT GETDATE()
);