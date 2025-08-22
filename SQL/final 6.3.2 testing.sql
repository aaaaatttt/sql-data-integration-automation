-- Verify that the update has been logged in the Sales.UpdateOrder table
SELECT * FROM Sales.UpdateOrder
ORDER BY updated_at DESC;
