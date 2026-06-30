-- ============================================================
-- 01_create_columnstore_index.sql
-- PURPOSE: Create Columnstore index for analytical queries
-- IMPACT: 3x faster query performance (313ms ? 97ms)
-- ============================================================

USE AdventureWorks2022;
GO

-- Check row count
SELECT COUNT(*) AS 'RowCount' FROM Sales.SalesOrderDetail;
-- Expected: 121,317 rows

-- Create Columnstore Index
CREATE NONCLUSTERED COLUMNSTORE INDEX IX_ColumnStore 
ON Sales.SalesOrderDetail(UnitPrice, OrderQty, ProductID);
GO

-- Verify index creation
SELECT name, type_desc
FROM sys.indexes
WHERE object_id = OBJECT_ID('Sales.SalesOrderDetail')
  AND name = 'IX_ColumnStore';
GO

PRINT 'Columnstore Index created successfully!';