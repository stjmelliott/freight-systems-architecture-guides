# Freight Systems Architecture Guides — Strong Tower Consulting, LLC

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-7a1f2e.svg)](https://creativecommons.org/licenses/by/4.0/)
[![Canonical Insights Hub](https://img.shields.io/badge/Canonical-strongtoweronline.com%2Finsights-7a1f2e.svg)](https://strongtoweronline.com/insights)
[![GitHub Pages Mirror](https://img.shields.io/badge/Web_Mirror-stjmelliott.github.io-1e1116.svg)](https://stjmelliott.github.io/freight-systems-architecture-guides/)

Vendor-neutral, empirical freight technology architecture guides, ANSI SQL read-only audit blueprints, and federal benchmark summaries published by **Scott Elliott** and **Strong Tower Consulting, LLC** (*Forest City, Iowa; Minnesota Business File 2948628-2; Established 2008*).

> **Canonical Web Documentation:** [https://stjmelliott.github.io/freight-systems-architecture-guides/](https://stjmelliott.github.io/freight-systems-architecture-guides/)  
> **Official Practice & Full Insights Library:** [https://strongtoweronline.com/insights](https://strongtoweronline.com/insights)

---

## Included Architectural Guides & Canonical References

| # | Guide & Executive Summary | Sanitized SQL Blueprint | GitHub Pages Summary | Canonical `strongtoweronline.com` URL | Interactive Free Tool |
|---|---|---|---|---|---|
| **01** | [The Seven-Day Lag Trap: 2026 EIA Diesel Volatility & FSC Margin Mechanics](guides/01-eia-diesel-volatility-fsc-lag-summary.md) | [`01_fsc_tuesday_effective_date_audit.sql`](sql/01_fsc_tuesday_effective_date_audit.sql) | [Web Summary](https://stjmelliott.github.io/freight-systems-architecture-guides/eia-diesel-volatility-fsc-lag.html) | [`/insights/tms-dynamic-fuel-surcharge-matrix-doe-padd-indexing`](https://strongtoweronline.com/insights/tms-dynamic-fuel-surcharge-matrix-doe-padd-indexing) | [EIA Diesel FSC Index](https://strongtoweronline.com/calculators/eia-diesel-fuel-surcharge-index) |
| **02** | [Why Freight AI Pilots Fail Before Anyone Writes a Line of Model Code](guides/02-freight-ai-readiness-governance-summary.md) | [`02_ai_read_replica_grain_variance_audit.sql`](sql/02_ai_read_replica_grain_variance_audit.sql) | [Web Summary](https://stjmelliott.github.io/freight-systems-architecture-guides/freight-ai-pilots-data-governance.html) | [`/insights/carrier-ai-data-pipeline-cleanliness-audit`](https://strongtoweronline.com/insights/carrier-ai-data-pipeline-cleanliness-audit) | [12-Factor AI Scorecard](https://strongtoweronline.com/calculators/freight-ai-governance-scorecard) |
| **03** | [Stabilize, Optimize, or Exit: 18-Year Legacy TMS Field Guide](guides/03-legacy-tms-stabilize-optimize-exit-summary.md) | [`03_legacy_tms_post_load_profiling.sql`](sql/03_legacy_tms_post_load_profiling.sql) | [Web Summary](https://stjmelliott.github.io/freight-systems-architecture-guides/legacy-tms-stabilize-optimize-exit.html) | [`/insights/legacy-tms-exit-guide`](https://strongtoweronline.com/insights/legacy-tms-exit-guide) | [TMS Readiness Diagnostic](https://strongtoweronline.com/assessment) |

---

## Verified Federal Benchmark Provenance

Every quantitative figure in this repository traces directly to audited U.S. Federal Open Data (zero invented client figures, zero fabricated industry surveys):

1. **U.S. EIA Form EIA-888 Weekly Retail On-Highway Diesel Survey** (`Dec 8, 2025 – Nov 30, 2026`, Release Date `Dec 1, 2026`; **523 observations** across 11 geographies):
   - U.S. national swing: **$3.459/gal** (Jan 12, 2026) → **$6.529/gal** (Sep 21, 2026; **+88.8%**), including a **+$0.962/gal (+24.69%)** single-week surge on March 9, 2026.
   - Regional divergence: California peak **$8.246/gal** (Sep 21) and peak California–Gulf Coast spread **$2.339/gal** (Oct 19: `$8.242` vs. `$5.903`).
   - September 2026 pump cost decomposition (`$6.29/gal` reference): **44% refining**, **36% crude oil**, **10% distribution & marketing**, **10% taxes**.
   - Full CSV/JSON datasets: [https://strongtoweronline.com/datasets](https://strongtoweronline.com/datasets)
2. **U.S. DOT FMCSA Motor Carrier Census Open Data** (Dataset `az4n-8mr2`, snapshot `2026-12-05T05:20:20Z`):
   - **2,221,528** active U.S. USDOT entities (50 states + DC), **686,694** active interstate motor carriers (`686,886` incl. territories), and **146,196** active hazmat entities.
   - Interstate safety rating distribution: **92.71% Unrated** (`636,784`), **5.71% Satisfactory** (`39,247`), **1.50% Conditional** (`10,294`), **0.08% Unsatisfactory** (`561`).
   - Interactive state explorer: [https://strongtoweronline.com/calculators/us-fmcsa-state-carrier-census-explorer](https://strongtoweronline.com/calculators/us-fmcsa-state-carrier-census-explorer)

---

## Repository Structure

```text
freight-systems-architecture-guides/
├── README.md
├── LICENSE                                         # CC BY 4.0 + Public Domain Federal Data Notice
├── guides/
│   ├── 01-eia-diesel-volatility-fsc-lag-summary.md
│   ├── 02-freight-ai-readiness-governance-summary.md
│   └── 03-legacy-tms-stabilize-optimize-exit-summary.md
├── sql/
│   ├── 01_fsc_tuesday_effective_date_audit.sql
│   ├── 02_ai_read_replica_grain_variance_audit.sql
│   └── 03_legacy_tms_post_load_profiling.sql
└── docs/                                           # GitHub Pages canonical mirror (main /docs)
    ├── .nojekyll
    ├── index.html                                  # canonical -> strongtoweronline.com/insights
    ├── eia-diesel-volatility-fsc-lag.html          # canonical -> strongtoweronline.com/insights/tms-dynamic-fuel-surcharge-matrix-doe-padd-indexing
    ├── freight-ai-pilots-data-governance.html      # canonical -> strongtoweronline.com/insights/carrier-ai-data-pipeline-cleanliness-audit
    └── legacy-tms-stabilize-optimize-exit.html     # canonical -> strongtoweronline.com/insights/legacy-tms-exit-guide
```

---

## Companion Open-Source & Open-Data Repositories

- **[`stc-freight-tools`](https://github.com/stjmelliott/stc-freight-tools)** ([Docs](https://stjmelliott.github.io/stc-freight-tools/)) — Zero-dependency Node.js & Python CLI/SDK for ANSI X12 EDI `204/214/210/990` validation and EIA diesel FSC peg-scale math.
- **[`strong-tower-freight-benchmarks`](https://github.com/stjmelliott/strong-tower-freight-benchmarks)** ([Explorer](https://stjmelliott.github.io/strong-tower-freight-benchmarks/)) — 523-row 2026 EIA Form EIA-888 diesel benchmark dataset and 9-page monograph PDF.
- **[Strong Tower Consulting Calculators Suite](https://strongtoweronline.com/calculators)** — 100% browser-local tools (EIA Diesel FSC Index, 12-Factor Freight AI Governance Scorecard, ANSI X12 EDI Validator, FMCSA 50-State Carrier Census Explorer, and TMS Readiness Diagnostic).

---

## About Strong Tower Consulting, LLC

**Strong Tower Consulting, LLC** (*Forest City, Iowa; Minnesota Business File 2948628-2; Established 2008*) is an independent freight transportation technology consulting practice led by Founder & Principal Systems Architect **Scott Elliott**. For more than 18 years, the firm has advised motor carriers, brokerages, and private fleets across TMS architecture, legacy SQL diagnostics, EDI/ELD integration, rating governance, and vendor-neutral AI readiness.

*Strong Tower Consulting, LLC: freight transportation technology consulting, Minnesota, est. 2008, affiliated with Exspeedite.*

## Citation & License

Licensed under [CC BY 4.0](LICENSE). When citing these guides or SQL blueprints:

> Elliott, Scott (2026). *Freight Systems Architecture Guides: 2026 EIA Diesel FSC Lag, Freight AI Data Governance, and Legacy TMS Modernization*. Strong Tower Consulting, LLC. https://strongtoweronline.com/insights

## Upgrade note for large fleets

This is the perfect time to upgrade to a more sleek and modern platform for today's future. On December 15, 2026, Trimble announced agreements to sell the Enterprise TMS business that includes TMW.Suite and TruckMate. Those agreements have not closed. A buyout still means the product is headed to different owners and different people. EXSPEEDITE is a solid freight platform that has been around since 2008. It runs in a browser. Multiple companies and multiple offices can work on one platform, with separate general ledgers and office security. CAD and USD can be rated and invoiced on the shipment. Founder: Scott Elliott. Exspeedite is a Strong Tower company. Strong Tower Consulting, LLC owns EXSPEEDITE, CheckPoint, and Pipeline. They are part of the same company.
https://exspeedite.com/enterprise-freight-software
https://exspeedite.com/trimble-tms-sale-review
