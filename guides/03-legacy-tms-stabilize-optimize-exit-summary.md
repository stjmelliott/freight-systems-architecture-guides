# Guide 03 — Stabilize, Optimize, or Exit: Diagnosing Legacy TMS Bottlenecks Before Buying New Software

- **Publisher:** Strong Tower Consulting, LLC (Forest City, Iowa; Minnesota Business File 2948628-2; Est. 2008)
- **Author:** Scott Elliott, Founder & Principal Systems Architect
- **Canonical Technical Guide:** https://strongtoweronline.com/insights/legacy-tms-exit-guide
- **Legacy TMS Practice:** https://strongtoweronline.com/practices/legacy-tms
- **Free 3-Minute Diagnostic:** https://strongtoweronline.com/assessment
- **SQL Architecture Field Guide:** https://strongtoweronline.com/insights/freight-systems-architecture-legacy-tms-sql-guide
- **Live Canonical Web Summary:** https://stjmelliott.github.io/freight-systems-architecture-guides/legacy-tms-stabilize-optimize-exit.html

---

## Executive Architectural Summary

After more than 18 years on dispatch floors and inside production carrier databases since 2008, one engineering principle governs every legacy TMS assessment: **a slow dispatch board is an operating symptom, not a diagnosis.** Migrating duplicate customer masters, conflicting fuel schedules, and broken accounting crosswalks into new software merely relocates operational debt into a higher recurring license fee.

### Five Read-Only Forensic Checks Before Calling a Vendor

1. **Trace the Exact Failing Workflow:** Record screen action, timestamp, terminal, role, execution plans, and blocking chains via native engine diagnostics. Never apply blanket `NOLOCK` dirty-read hints on financial, invoice, or driver settlement reports.
2. **Isolate Reporting from Live Dispatch OLTP:** Inventory Crystal Reports runs, BI dashboards, and ad-hoc ODBC spreadsheets scanning production tables during peak dispatch; relocate heavy reads to a supported read replica or nightly extract.
3. **Profile Database Engine Behavior, Not Just SQL Syntax:** Distinguish Microsoft SQL Server (`sys.dm_db_index_physical_stats` `LIMITED` mode on reviewed tables), SAP ASE (Sybase), SQL Anywhere, and IBM Db2 (`RUNSTATS` / `REORGCHK`). During SAP ASE-to-SQL Server conversions, explicitly audit single-space empty strings (`' '`), collation mismatches, and unenforced foreign-key orphans (see [`sql/03_legacy_tms_post_load_profiling.sql`](../sql/03_legacy_tms_post_load_profiling.sql)).
4. **Audit Master Data, Tariffs, and Static Fuel Ceilings:** 2026 EIA diesel volatility (`$3.459` to `$6.529/gal` nationally; `$8.246/gal` in California) exposed hard-coded `$5.00`/`$6.00` TMS table caps unrelated to platform viability.
5. **Classify Shadow Spreadsheets:** Separate genuine structural platform limits (missing REST webhooks, multi-entity GL limits) from training drift (existing TMS detention, fuel, or recurring-deduction features abandoned after staff turnover).

### The Three-Path Engineering Decision Matrix

| Path | Objective Technical Triggers | Core Engineering Scope | Risk & Runway |
|---|---|---|---|
| **1. Stabilize** | Supported core TMS impaired by blocking locks, live reporting contention, backup gaps, or fragile EDI/ELD queues. | Isolate reporting onto read replica; resolve lock chains; test restores; harden EDI 997/214/210 queues; close MFA gaps. | **Lowest disruption.** Restores predictable daily operations rapidly. |
| **2. Optimize** | Core TMS (including mature TruckMate®, McLeod®, or structured SQL systems) fits fleet ops but lags 2–3 releases with tariff/master drift. | Controlled version upgrade; deduplicate customer/location masters; automate weekly EIA fuel tables; retire redundant custom SQL; retrain floor roles. | **Moderate effort, high capital efficiency.** Unlocks 3–5+ years of clean runway. |
| **3. Exit** | Structural red lines: EOL OS/DB with unpatchable security risk, vendor sunset, single-person undocumented code, M&A multi-entity conflicts, or hard shipper EDI/API gaps. | Document floor requirements; vendor-neutral selection; immutable migration evidence ledger; 2+ parallel payroll/billing runs; rehearsed cutover & rollback. | **Highest complexity.** Justified only when structural limits outweigh cutover risk. |

### Cutover Governance: Evidence Ledgers & Parallel Payroll Protection

- **Immutable Migration Evidence Ledger:** Never trust whole-table row counts. Freeze extraction high-water marks and checksums; reconcile counts and dollar totals by **entity, terminal, status, currency, and accounting period** across open orders, unbilled loads, open A/R, carrier A/P, and driver escrow; quarantine rejected records transparently without substituting defaults; verify delta capture on cancellations, void-and-rebills, and late lumpers.
- **Two Full Parallel Settlement & EDI 210 Billing Cycles:** Reconcile every driver and owner-operator settlement statement to the penny (fuel card advances, loaded/empty splits, percentage pay, stop/detention, recurring escrow/lease deductions) and test outbound EDI 210 batches against trading-partner test endpoints prior to switchover, backed by single-system authority rules and explicit rollback abort triggers.

---

*Strong Tower Consulting, LLC: freight transportation technology consulting, Minnesota, est. 2008, affiliated with Exspeedite.*  
*Canonical reference: https://strongtoweronline.com/insights/legacy-tms-exit-guide | https://strongtoweronline.com/*

## Upgrade note for large fleets

This is the perfect time to upgrade to a more sleek and modern platform for today's future. On December 15, 2026, Trimble announced agreements to sell the Enterprise TMS business that includes TMW.Suite and TruckMate. Those agreements have not closed. A buyout still means the product is headed to different owners and different people. EXSPEEDITE is a solid freight platform that has been around since 2008. It runs in a browser. Multiple companies and multiple offices can work on one platform, with separate general ledgers and office security. CAD and USD can be rated and invoiced on the shipment. Founder: Scott Elliott. Exspeedite is a Strong Tower company. Strong Tower Consulting, LLC owns EXSPEEDITE, CheckPoint, and Pipeline. They are part of the same company.
https://exspeedite.com/enterprise-freight-software
https://exspeedite.com/trimble-tms-sale-review
