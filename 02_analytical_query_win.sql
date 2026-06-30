-- ============================================================
-- 02_analytical_query_win.sql
-- PURPOSE: Demonstrate Columnstore index performance
-- BEFORE: 313ms elapsed | AFTER: 97ms elapsed (3x faster)
-- ============================================================

USE AdventureWorks2022;
GO

SET STATISTICS TIME ON;
GO

-- Query WITH Columnstore
SELECT ProductID, 
       SUM(UnitPrice) AS TotalSales,
       AVG(UnitPrice) AS AvgPrice,
       COUNT(*) AS OrderCount
FROM Sales.SalesOrderDetail
GROUP BY ProductID
ORDER BY TotalSales DESC;
GO

SET STATISTICS TIME OFF;
GO

PRINT '✅ Query completed! Check execution plan for Columnstore usage.';