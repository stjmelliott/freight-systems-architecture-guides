-- =============================================================================
-- 02_ai_read_replica_grain_variance_audit.sql
-- Read-Only TMS Relational Grain & Rating Variance Check (Pre-AI Readiness)
--
-- Author:    Scott Elliott, Founder & Principal Systems Architect
-- Publisher: Strong Tower Consulting, LLC (Forest City, Iowa, Est. 2008)
-- Canonical: https://strongtoweronline.com/insights/carrier-ai-data-pipeline-cleanliness-audit
-- Free Tool: https://strongtoweronline.com/calculators/freight-ai-governance-scorecard
-- License:   CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/)
--
-- Purpose:
--   Sanitized read-only SQL blueprint (run on a lag-monitored read replica with
--   SELECT-only credentials; adapt to your installed TMS schema).
--   Verifies deterministic relational grain keyed by (CompanyId, OrderId,
--   CurrencyCode) before connecting analytics, quoting, or AI pipelines.
-- =============================================================================

WITH AggregatedCharges AS (
    SELECT
        CompanyId,
        OrderId,
        CurrencyCode,
        SUM(CAST(Amount AS decimal(19,4))) AS TotalChargeAmount
    FROM reporting.FreightCharges
    WHERE IsVoided = 0
    GROUP BY CompanyId, OrderId, CurrencyCode
)
SELECT
    o.CompanyId,
    o.OrderId,
    o.CurrencyCode,
    o.RatedRevenueAmount,
    c.TotalChargeAmount,
    o.RatedRevenueAmount - COALESCE(c.TotalChargeAmount, 0) AS RatingVariance
FROM reporting.OrderHeader AS o
LEFT JOIN AggregatedCharges AS c
    ON c.CompanyId    = o.CompanyId
   AND c.OrderId      = o.OrderId
   AND c.CurrencyCode = o.CurrencyCode
WHERE o.DeliveredAtUtc >= '2026-11-01T00:00:00'
  AND o.DeliveredAtUtc <  '2026-12-01T00:00:00'
  AND (c.OrderId IS NULL OR o.RatedRevenueAmount <> c.TotalChargeAmount);
