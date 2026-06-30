-- ============================================================
-- 06_cleanup.sql
-- PURPOSE: Remove all demo objects created in this demo
-- ============================================================

USE AdventureWorks2022;
GO

PRINT '═══ CLEANING UP DEMO OBJECTS ═══';

-- 1. Drop Columnstore Index
IF EXISTS(SELECT * FROM sys.indexes WHERE name = 'IX_ColumnStore')
BEGIN
    DROP INDEX IX_ColumnStore ON Sales.SalesOrderDetail;
    PRINT '✅ Dropped IX_ColumnStore';
END
GO

-- 2. Drop test tables
IF EXISTS(SELECT * FROM sys.tables WHERE name = 'SalesOrderTest')
BEGIN
    DROP TABLE SalesOrderTest;
    PRINT '✅ Dropped SalesOrderTest';
END
GO

PRINT '🗑️  Demo cleanup completed!';