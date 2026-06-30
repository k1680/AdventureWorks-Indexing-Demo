-- ============================================================
-- 04_find_unused_indexes.sql
-- PURPOSE: Identify indexes with zero reads but high writes
-- ============================================================

USE AdventureWorks2022;
GO

-- Find indexes with zero reads (DROP candidates)
SELECT 
    OBJECT_NAME(s.object_id) AS TableName,
    i.name AS IndexName,
    i.type_desc AS IndexType,
    (s.user_seeks + s.user_scans + s.user_lookups) AS ReadOps,
    s.user_updates AS WriteOps,
    CASE 
        WHEN (s.user_seeks + s.user_scans + s.user_lookups) = 0 
            AND s.user_updates > 0 
        THEN '🗑️  DROP CANDIDATE' 
        ELSE '✅ KEEP' 
    END AS Recommendation
FROM sys.dm_db_index_usage_stats s
INNER JOIN sys.indexes i 
    ON s.object_id = i.object_id 
    AND s.index_id = i.index_id
WHERE s.database_id = DB_ID('AdventureWorks2022')
    AND OBJECTPROPERTY(s.object_id, 'IsUserTable') = 1
    AND i.type_desc IN ('NONCLUSTERED', 'CLUSTERED')
    AND (s.user_seeks + s.user_scans + s.user_lookups) = 0
    AND s.user_updates > 0
ORDER BY s.user_updates DESC;
GO

-- Generate DROP scripts
SELECT 
    'DROP INDEX ' + QUOTENAME(i.name) + ' ON ' + QUOTENAME(OBJECT_NAME(s.object_id)) + ';' AS DropScript,
    OBJECT_NAME(s.object_id) AS TableName,
    i.name AS IndexName,
    s.user_updates AS TimesUpdated
FROM sys.dm_db_index_usage_stats s
INNER JOIN sys.indexes i 
    ON s.object_id = i.object_id 
    AND s.index_id = i.index_id
WHERE s.database_id = DB_ID('AdventureWorks2022')
    AND (s.user_seeks + s.user_scans + s.user_lookups) = 0
    AND s.user_updates > 10
    AND i.type_desc = 'NONCLUSTERED'
ORDER BY s.user_updates DESC;
GO

PRINT '✅ Analysis complete! Review DROP scripts carefully.';