-- =============================================================================
-- 01_fsc_tuesday_effective_date_audit.sql
-- Tuesday Read-Only Fuel Surcharge (FSC) Effective-Date Drift & Ceiling Audit
--
-- Author:    Scott Elliott, Founder & Principal Systems Architect
-- Publisher: Strong Tower Consulting, LLC (Forest City, Iowa, Est. 2008)
-- Canonical: https://strongtoweronline.com/insights/tms-dynamic-fuel-surcharge-matrix-doe-padd-indexing
-- Free Tool: https://strongtoweronline.com/calculators/eia-diesel-fuel-surcharge-index
-- License:   CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/)
--
-- Purpose:
--   Sanitized read-only SQL blueprint (run on a read replica before Tuesday
--   billing release; adapt table/column identifiers to your installed TMS).
--   Flags active customer or settlement FSC schedules that:
--     (1) failed to ingest Monday's EIA Form EIA-888 observation date, or
--     (2) sit within $0.50/gal of a static upper fuel table ceiling.
-- =============================================================================

WITH LatestEiaPrint AS (
    SELECT
        PaddRegionCode,
        MAX(ObservationDate) AS LatestEiaDate
    FROM reporting.EiaDieselIndex
    GROUP BY PaddRegionCode
),
LatestEiaPrice AS (
    SELECT
        e.PaddRegionCode,
        e.ObservationDate,
        e.RetailPricePerGal
    FROM reporting.EiaDieselIndex AS e
    INNER JOIN LatestEiaPrint AS lp
        ON lp.PaddRegionCode = e.PaddRegionCode
       AND lp.LatestEiaDate  = e.ObservationDate
)
SELECT
    s.CompanyId,
    s.ScheduleScope,          -- e.g., 'CUSTOMER_BILLING' or 'CARRIER_SETTLEMENT'
    s.ScheduleCode,
    s.PaddRegionCode,
    s.LastSyncedEiaDate,
    p.ObservationDate         AS ExpectedEiaDate,
    p.RetailPricePerGal       AS CurrentEiaPrice,
    s.MaxTableCeilingPrice,
    CASE
        WHEN s.LastSyncedEiaDate IS NULL
          OR s.LastSyncedEiaDate < p.ObservationDate
            THEN 'STALE_EIA_DATE'
        WHEN s.MaxTableCeilingPrice IS NOT NULL
         AND p.RetailPricePerGal >= s.MaxTableCeilingPrice
            THEN 'CEILING_BREACHED'
        WHEN s.MaxTableCeilingPrice IS NOT NULL
         AND p.RetailPricePerGal >= (s.MaxTableCeilingPrice - 0.50)
            THEN 'CEILING_WARNING_WITHIN_050'
        ELSE 'OK'
    END AS AuditStatus
FROM reporting.FuelSurchargeSchedule AS s
INNER JOIN LatestEiaPrice AS p
    ON p.PaddRegionCode = s.PaddRegionCode
WHERE s.IsActive = 1
  AND (
        s.LastSyncedEiaDate IS NULL
     OR s.LastSyncedEiaDate < p.ObservationDate
     OR (s.MaxTableCeilingPrice IS NOT NULL
         AND p.RetailPricePerGal >= (s.MaxTableCeilingPrice - 0.50))
      )
ORDER BY AuditStatus, s.CompanyId, s.ScheduleCode;
