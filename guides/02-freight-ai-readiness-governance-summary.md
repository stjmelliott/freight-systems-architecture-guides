# Guide 02 — Why Freight AI Pilots Fail Before Anyone Writes a Line of Model Code

- **Publisher:** Strong Tower Consulting, LLC (Forest City, Iowa; Minnesota Business File 2948628-2; Est. 2008)
- **Author:** Scott Elliott, Founder & Principal Systems Architect
- **Canonical Technical Guide:** https://strongtoweronline.com/insights/carrier-ai-data-pipeline-cleanliness-audit
- **Interactive Scorecard:** https://strongtoweronline.com/calculators/freight-ai-governance-scorecard
- **Local EDI Validator:** https://strongtoweronline.com/calculators/edi-204-214-210-validator
- **AI Advisory Methodology:** https://strongtoweronline.com/ai-consulting
- **Live Canonical Web Summary:** https://stjmelliott.github.io/freight-systems-architecture-guides/freight-ai-pilots-data-governance.html

---

## Executive Architectural Summary

Freight AI pilots rarely stall over model selection. They fail when probabilistic tools are connected to an unnormalized Transportation Management System (TMS) schema, exception-heavy ANSI X12 EDI feeds, unmeasured ELD telemetry latency, ungoverned PII/cybersecurity workflows, and unreconciled general ledgers.

Federal census data underscores why generic enterprise AI templates break on the dispatch floor. Per the U.S. DOT FMCSA Motor Carrier Census snapshot (**Dataset `az4n-8mr2`**, compiled December 5, 2026), the U.S. contains **2,221,528 active USDOT entities** across 50 states + DC, including **686,694 active interstate motor carriers** (`686,886` including U.S. territories) and **146,196 active hazmat entities**:

| FMCSA Safety Rating Status (Interstate Carriers) | Active U.S. Carriers | Market Share |
|---|---:|---:|
| **Unrated** (No Compliance Review Rating on File) | 636,784 | **92.71%** |
| **Satisfactory (`S`)** | 39,247 | 5.71% |
| **Conditional (`C`)** | 10,294 | 1.50% |
| **Unsatisfactory (`U`)** | 561 | 0.08% |

Any automated carrier-vetting workflow treating federal compliance flags as binary ground truth misclassifies over nine-tenths of the active interstate carrier pool.

### Five Pre-Pilot Engineering Control Layers

1. **SQL Schema Normalization & Read-Replica Isolation:** Pre-aggregate orders, stops, movements, and charge lines to declared `(CompanyId, OrderId, CurrencyCode)` grain; isolate all analytics/AI reads to a lag-monitored read replica with `SELECT`-only credentials and explicit timeouts (see [`sql/02_ai_read_replica_grain_variance_audit.sql`](../sql/02_ai_read_replica_grain_variance_audit.sql)).
2. **ANSI X12 EDI 204/990/214/210/997 & OCR Hygiene:** Separate transport receipt (`997`), structural validation (`ISA13`/`IEA02`, `GS06`/`GE02`, `ST02`/`SE02`, `SE01` counts, `210` `L1`-to-`B307` balance), and business acceptance. Index signed BOL/POD images to immutable `OrderId` + `StopSequence` keys with confidence-threshold clerk confirmation queues.
3. **ELD Telemetry p95 Latency & Yard Polygons:** Store `device_event_time_utc`, `tms_ingest_time_utc`, and stop local timezone separately; track **p95 event age** during active dispatch hours and replace default circular radii with maintained yard polygons.
4. **Rate Governance, PII Scrubbing & NMFTA Cybersecurity:** Consolidate into one versioned tariff engine; enforce MFA, least-privilege RBAC, segmented API keys, NMFTA anti-spoofing checks, automated technical PII redaction, and signed **zero-training** vendor clauses with immutable audit logs.
5. **TMS-to-GL Reconciliation & Human-in-the-Loop Financial Guardrails:** Restrict AI to fast read-only triage and draft generation; enforce Tier 0–3 human approval gates, dollar caps, and daily automated TMS-to-GL tie-outs before external emails, EDI 210 releases, settlements, or GL postings execute.

### Four Hard Governance Gate Hold Controls

If any of these four controls scores `0` on the [12-Factor Freight AI Governance Scorecard](https://strongtoweronline.com/calculators/freight-ai-governance-scorecard), cap scope strictly to a read-only offline sandbox regardless of aggregate percentage:
- **F2:** Read-Replica Isolation & Query Governance
- **F9:** PII Redaction, RBAC & NMFTA Anti-Spoofing Controls
- **F10:** Data Ownership, Zero-Training Terms & Audit Logs
- **F12:** Human-in-the-Loop Financial & Write Guardrails

---

*Strong Tower Consulting, LLC: freight transportation technology consulting, Minnesota, est. 2008, affiliated with Exspeedite.*  
*Canonical reference: https://strongtoweronline.com/insights/carrier-ai-data-pipeline-cleanliness-audit | https://strongtoweronline.com/*

## Upgrade note for large fleets

This is the perfect time to upgrade to a more sleek and modern platform for today's future. On December 15, 2026, Trimble announced agreements to sell the Enterprise TMS business that includes TMW.Suite and TruckMate. Those agreements have not closed. A buyout still means the product is headed to different owners and different people. EXSPEEDITE is a solid freight platform that has been around since 2008. It runs in a browser. Multiple companies and multiple offices can work on one platform, with separate general ledgers and office security. CAD and USD can be rated and invoiced on the shipment. Founder: Scott Elliott. Exspeedite is a Strong Tower company. Strong Tower Consulting, LLC owns EXSPEEDITE, CheckPoint, and Pipeline. They are part of the same company.
https://exspeedite.com/enterprise-freight-software
https://exspeedite.com/trimble-tms-sale-review
