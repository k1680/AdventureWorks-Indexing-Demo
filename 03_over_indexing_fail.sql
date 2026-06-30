-- ============================================================
-- 03_over_indexing_fail.sql
-- PURPOSE: Demonstrate over-indexing kills DML performance
-- WITHOUT: 313ms elapsed | WITH: 2560ms elapsed (8x slower)
-- ============================================================

USE AdventureWorks2022;
GO

SET STATISTICS TIME ON;
GO

-- TEST 1: INSERT WITHOUT INDEXES
PRINT '═══ WITHOUT INDEXES (Baseline) ═══';

IF EXISTS(SELECT * FROM sys.tables WHERE name = 'SalesOrderTest')
    DROP TABLE SalesOrderTest;

CREATE TABLE SalesOrderTest (
    SalesOrderID INT,
    ProductID INT,
    OrderQty INT,
    UnitPrice MONEY,
    LineTotal MONEY
);
GO

INSERT INTO SalesOrderTest 
SELECT SalesOrderID, ProductID, OrderQty, UnitPrice, LineTotal
FROM Sales.SalesOrderDetail;
GO

DROP TABLE SalesOrderTest;
GO

-- TEST 2: INSERT WITH INDEXES
PRINT '═══ WITH 3 INDEXES (Over-indexed) ═══';

IF EXISTS(SELECT * FROM sys.tables WHERE name = 'SalesOrderTest')
    DROP TABLE SalesOrderTest;

CREATE TABLE SalesOrderTest (
    SalesOrderID INT,
    ProductID INT,
    OrderQty INT,
    UnitPrice MONEY,
    LineTotal MONEY
);
GO

CREATE INDEX IX_Test_ProductID ON SalesOrderTest(ProductID);
CREATE INDEX IX_Test_OrderQty ON SalesOrderTest(OrderQty);
CREATE INDEX IX_Test_ProductID_OrderQty ON SalesOrderTest(ProductID, OrderQty);
GO

INSERT INTO SalesOrderTest 
SELECT SalesOrderID, ProductID, OrderQty, UnitPrice, LineTotal
FROM Sales.SalesOrderDetail;
GO

DROP TABLE SalesOrderTest;
GO

SET STATISTICS TIME OFF;
GO

PRINT '✅ Demo completed! Each index adds maintenance overhead.';