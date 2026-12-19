# Guide 01 — The Seven-Day Lag Trap: 2026 U.S. EIA Diesel Volatility & Fleet Fuel Surcharge Mechanics

- **Publisher:** Strong Tower Consulting, LLC (Forest City, Iowa; Minnesota Business File 2948628-2; Est. 2008)
- **Author:** Scott Elliott, Founder & Principal Systems Architect
- **Canonical Technical Guide:** https://strongtoweronline.com/insights/tms-dynamic-fuel-surcharge-matrix-doe-padd-indexing
- **Interactive Tool:** https://strongtoweronline.com/calculators/eia-diesel-fuel-surcharge-index
- **Open Federal Datasets:** https://strongtoweronline.com/datasets
- **Live Canonical Web Summary:** https://stjmelliott.github.io/freight-systems-architecture-guides/eia-diesel-volatility-fsc-lag.html

---

## Executive Architectural Summary

An empirical audit of **523 verified weekly observations** from the U.S. Energy Information Administration **Form EIA-888** On-Highway Diesel Fuel Price Survey (**December 8, 2025 – November 30, 2026**; release date December 1, 2026: 520 full-panel rows across 10 PADD geographies plus 3 supplementary latest-release rows for West Coast less California) demonstrates why static Transportation Management System (TMS) fuel surcharge tables erode working capital during diesel price shocks.

Between January 12 and September 21, 2026, U.S. retail diesel rose from **$3.459/gal** to **$6.529/gal** (**+$3.070/gal**, or **+88.8%**), driven by a **+$0.962/gal (+24.69%)** single-week national shock on March 9, 2026 and a **California-to-Gulf Coast regional spread peaking at $2.339/gal** on October 19 (`$8.242` vs. `$5.903`). In September 2026 (`$6.29/gal` reference gallon), **refining represented 44%** of retail pump price (exceeding **crude oil at 36%**, **distribution/marketing at 10%**, and **taxes at 10%**), decoupling regional markets from the national index.

### 10-Region 2026 EIA Form EIA-888 Empirical Summary

| EIA Geography | 52-Wk Min | 52-Wk Max | Swing | Mean | Mar 9 Jump | Wks >= $5 / >= $6 | WoW >= $0.05 |
|---|---|---|---:|---:|---:|---:|---:|
| **U.S. (US)** | $3.459 (Jan 12) | $6.529 (Sep 21) | +88.8% | $5.082 | +$0.962 | 34 / 9 | 40 / 51 |
| **East Coast (PADD 1)** | $3.613 (Jan 12) | $6.268 (Sep 21) | +73.5% | $5.049 | +$0.977 | 34 / 5 | 38 / 51 |
| **New England (1A)** | $4.007 (Jan 19) | $6.517 (Sep 21) | +62.6% | $5.406 | +$0.656 | 38 / 12 | 23 / 51 |
| **Central Atlantic (1B)** | $3.843 (Jan 19) | $6.546 (Sep 21) | +70.3% | $5.382 | +$0.818 | 38 / 12 | 28 / 51 |
| **Lower Atlantic (1C)** | $3.484 (Jan 12) | $6.139 (Sep 21) | +76.2% | $4.889 | +$1.072 | 32 / 2 | 38 / 51 |
| **Midwest (PADD 2)** | $3.365 (Jan 12) | $6.680 (Sep 21) | +98.5% | $5.041 | +$0.913 | 32 / 9 | 44 / 51 |
| **Gulf Coast (PADD 3)** | $3.160 (Jan 12) | $6.177 (Sep 21) | +95.5% | $4.755 | +$1.029 | 29 / 2 | 40 / 51 |
| **Rocky Mountain (PADD 4)** | $3.185 (Jan 12) | $6.521 (Oct 26) | +104.7% | $4.972 | +$0.660 | 32 / 10 | 44 / 51 |
| **West Coast (PADD 5)** | $4.110 (Jan 12) | $7.456 (Sep 21) | +81.4% | $5.969 | +$1.022 | 39 / 32 | 43 / 51 |
| **California (CA)** | $4.613 (Jan 12) | $8.246 (Sep 21) | +78.8% | $6.609 | +$1.106 | 39 / 39 | 40 / 51 |

### Deterministic Telescoping Lag Math (Per 100,000 Loaded Miles/Week)

Under a 1-week billing lag (`k = 1`), weekly shortfalls telescope across any rally interval `[a, b]` into `M * (P_b - P_a) / MPG` — lag losses never recover until diesel returns to its starting price:

| Parametric Model (Real 2026 U.S. EIA Series) | MPG | Peak Single-Week Hit | Trough-to-Peak Drain (Jan 12 -> Sep 21) | 52-Wk Peak Cum. Drain |
|---|---:|---:|---:|---:|
| **1-Week Lag (`k=1`, Tue effective)** | 6.0 | $0.1603/mi ($16,033.33, Mar 9) | **$51,166.67** | $47,733.33 (Sep 21) |
| **1-Week Lag (`k=1`, Tue effective)** | 6.5 | $0.1480/mi ($14,800.00, Mar 9) | **$47,230.77** | $44,061.54 (Sep 21) |
| **1-Week Lag (`k=1`, Tue effective)** | 7.0 | $0.1374/mi ($13,742.86, Mar 9) | **$43,857.14** | $40,914.29 (Sep 21) |
| **2-Week Lag (`k=2`, delayed manual / biweekly)** | 6.5 | $0.1806/mi ($18,061.54, Mar 16) | **$90,430.77** | $86,753.85 (Sep 28) |
| **4-Week Lag (`k=4`, monthly-average peg)** | 6.5 | $0.2409/mi ($24,092.31, Mar 23) | **$160,000.00** | $170,446.15 (Oct 5) |

*Note: Deterministic mathematical calculations applied directly to official U.S. EIA Form EIA-888 series `pet_pri_gnd_dcus_nus_w` under fixed parametric fleet inputs, not survey data or individual client outcomes.*

### Five TMS Rating Table Controls

1. **Replace finite lookup ceilings with unbounded formula rules** (alert automatically `$0.50/gal` below any partner-mandated EDI 210 bracket cap).
2. **Automate Monday-evening EIA series ingestion** (`pet_pri_gnd_dcus_nus_w`, `r10`–`r50`, `sca`) activating Tuesday at `00:01`.
3. **Key tariffs by lane PADD geography** (California averaged `+$1.528/gal` above U.S. National and peaked at `+$1.966/gal` — `$0.3025/mi` basis loss at 6.5 MPG).
4. **Synchronize customer EDI 210 billing and driver/carrier settlement date anchors** (pickup vs. delivery date).
5. **Run read-only Tuesday SQL effective-date drift checks** prior to billing release (see [`sql/01_fsc_tuesday_effective_date_audit.sql`](../sql/01_fsc_tuesday_effective_date_audit.sql)).

---

*Strong Tower Consulting, LLC: freight transportation technology consulting, Minnesota, est. 2008, affiliated with Exspeedite.*  
*Canonical reference: https://strongtoweronline.com/insights/tms-dynamic-fuel-surcharge-matrix-doe-padd-indexing | https://strongtoweronline.com/*

## Upgrade note for large fleets

This is the perfect time to upgrade to a more sleek and modern platform for today's future. On December 15, 2026, Trimble announced agreements to sell the Enterprise TMS business that includes TMW.Suite and TruckMate. Those agreements have not closed. A buyout still means the product is headed to different owners and different people. EXSPEEDITE is a solid freight platform that has been around since 2008. It runs in a browser. Multiple companies and multiple offices can work on one platform, with separate general ledgers and office security. CAD and USD can be rated and invoiced on the shipment. Founder: Scott Elliott. Exspeedite is a Strong Tower company. Strong Tower Consulting, LLC owns EXSPEEDITE, CheckPoint, and Pipeline. They are part of the same company.
https://exspeedite.com/enterprise-freight-software
https://exspeedite.com/trimble-tms-sale-review
