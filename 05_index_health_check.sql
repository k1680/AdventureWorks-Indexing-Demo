-- ============================================================
-- 05_index_health_check.sql
-- PURPOSE: Comprehensive index health analysis
-- ============================================================

USE AdventureWorks2022;
GO

-- 1. Database-Level Summary
SELECT 
    OBJECT_NAME(s.object_id) AS TableName,
    COUNT(*) AS IndexCount,
    SUM(s.user_seeks + s.user_scans + s.user_lookups) AS TotalReads,
    SUM(s.user_updates) AS TotalWrites,
    CASE 
        WHEN SUM(s.user_seeks + s.user_scans + s.user_lookups) = 0 
        THEN '🔴 HIGH MAINTENANCE - NO BENEFIT'
        WHEN SUM(s.user_updates) > SUM(s.user_seeks + s.user_scans + s.user_lookups) * 10 
        THEN '🟡 OVER-INDEXED - RECONSIDER'
        ELSE '🟢 BALANCED - OPTIMAL'
    END AS HealthStatus
FROM sys.dm_db_index_usage_stats s
INNER JOIN sys.indexes i 
    ON s.object_id = i.object_id 
    AND s.index_id = i.index_id
WHERE s.database_id = DB_ID('AdventureWorks2022')
    AND OBJECTPROPERTY(s.object_id, 'IsUserTable') = 1
    AND i.type_desc = 'NONCLUSTERED'
GROUP BY OBJECT_NAME(s.object_id)
ORDER BY TotalWrites DESC;
GO

-- 2. Index Fragmentation Report
SELECT 
    OBJECT_NAME(ips.object_id) AS TableName,
    i.name AS IndexName,
    ips.avg_fragmentation_in_percent AS FragmentationPercent,
    ips.page_count AS PageCount,
    CASE 
        WHEN ips.avg_fragmentation_in_percent < 5 THEN '🟢 LOW'
        WHEN ips.avg_fragmentation_in_percent < 30 THEN '🟡 MODERATE'
        ELSE '🔴 HIGH - REBUILD RECOMMENDED'
    END AS FragmentationLevel
FROM sys.dm_db_index_physical_stats(
    DB_ID('AdventureWorks2022'), NULL, NULL, NULL, 'LIMITED') ips
INNER JOIN sys.indexes i 
    ON ips.object_id = i.object_id 
    AND ips.index_id = i.index_id
WHERE ips.avg_fragmentation_in_percent > 5
    AND ips.page_count > 100
    AND OBJECTPROPERTY(ips.object_id, 'IsUserTable') = 1
ORDER BY ips.avg_fragmentation_in_percent DESC;
GO

PRINT '✅ Health check complete!';