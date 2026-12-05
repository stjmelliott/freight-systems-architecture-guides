-- =============================================================================
-- 03_legacy_tms_post_load_profiling.sql
-- Read-Only Post-Load Profiling Blueprint (Sybase / SQL Server Upgrades)
--
-- Author:    Scott Elliott, Founder & Principal Systems Architect
-- Publisher: Strong Tower Consulting, LLC (Forest City, Iowa, Est. 2008)
-- Canonical: https://strongtoweronline.com/insights/legacy-tms-exit-guide
-- Free Tool: https://strongtoweronline.com/assessment
-- License:   CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/)
--
-- Purpose:
--   Sanitized illustrative SQL Server read-only profiling blueprint (adapt to
--   installed TMS schema and vendor support boundaries). Checks database
--   collation, single-space empty strings common in SAP ASE (Sybase) exports,
--   and unenforced foreign-key orphans across Orders and TripLegs.
-- =============================================================================

SELECT DATABASEPROPERTYEX(DB_NAME(), 'Collation') AS DatabaseCollation;

SELECT 'Customer.Name single-space values' AS CheckName, COUNT(*) AS AffectedRows
FROM dbo.Customer
WHERE DATALENGTH(Name) = 1 AND Name = ' '
UNION ALL
SELECT 'Orders missing parent Customer key', COUNT(*)
FROM dbo.Orders AS o
LEFT JOIN dbo.Customer AS c ON c.CustomerId = o.CustomerId
WHERE c.CustomerId IS NULL
UNION ALL
SELECT 'TripLegs missing parent Order key', COUNT(*)
FROM dbo.TripLeg AS l
LEFT JOIN dbo.Orders AS o ON o.OrderId = l.OrderId
WHERE o.OrderId IS NULL;
