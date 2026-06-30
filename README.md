# AdventureWorks2022 - Indexing Performance Demo

## 📊 Overview
This repository demonstrates the real-world performance impact of SQL Server indexing using the **AdventureWorks2022** database with **121,317 rows** of sales data.

## 🎯 Key Findings
| Scenario | Without Index | With Index | Performance |
|----------|---------------|------------|-------------|
| **Analytical Query** | 313ms | 97ms | **3x FASTER** ✅ |
| **INSERT Operation** | 313ms | 2560ms | **8x SLOWER** ❌ |

## 🚀 What You'll Learn
- ✅ When indexes **help** (Columnstore for analytics)
- ❌ When indexes **hurt** (Over-indexing kills DML)
- 🔍 How to **monitor** and remove unused indexes
- 📊 DBA best practices for index maintenance

## 📁 Files Included

| File | Description |
|------|-------------|
| `01_create_columnstore_index.sql` | Create Columnstore index for analytics |
| `02_analytical_query_win.sql` | Query showing 3x performance improvement |
| `03_over_indexing_fail.sql` | Demonstrates 8x slower DML with over-indexing |
| `04_find_unused_indexes.sql` | Identify indexes with zero reads but high writes |
| `05_index_health_check.sql` | Comprehensive index usage analysis |
| `06_cleanup.sql` | Remove all demo objects |

## 🛠️ Prerequisites
- SQL Server 2016 or higher
- AdventureWorks2022 database installed
- [Download AdventureWorks2022](https://github.com/Microsoft/sql-server-samples/releases/tag/adventureworks)

## 📝 How to Run

### Step 1: Verify Database
```sql
USE AdventureWorks2022;
SELECT COUNT(*) FROM Sales.SalesOrderDetail; -- Should return 121,317 rows