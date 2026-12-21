#### **Aakash (AESL) vs. Physics Wallah (PW) — 5-Year Business \& Financial Analysis**

An end-to-end Business Analysis portfolio project contrasting **Aakash Educational Services Limited (AESL)**—India's legacy offline-first coaching leader—against **Physics Wallah (PW)**—the digital-first, low-cost hybrid disruptor (listed on NSE/BSE as PWL).

**Tech Stack:** Excel | Microsoft SQL Server (SSMS) | Python (Jupyter Notebook) | Power BI (+ Interactive HTML \& PDF Executive Dashboards)

\---

## Executive Summary \& Key Findings (FY2022 – FY2026)

|Metric|Aakash (AESL)|Physics Wallah (PW)|Strategic Implication|
|-|:-:|:-:|-|
|**FY26 Operating Revenue**|₹2,040.5 Cr|**₹3,899.5 Cr**|PW overtook AESL in FY25 and scaled to 1.9x AESL's size in FY26|
|**4-Year Revenue CAGR (FY22–FY26)**|9.5%|**102.4%**|Hyper-growth hybrid expansion vs. mature offline plateau|
|**FY26 EBITDA (Margin %)**|₹15.3 Cr (0.8%)|**₹549.2 Cr (14.1%)**|Strong operating leverage in PW vs. margin compression at AESL|
|**FY26 Net Profit / PAT**|-₹186.5 Cr|**-₹24.2 Cr**|PW reached near-breakeven; AESL remains in net loss|
|**FY26 Employee Cost % of Rev**|63.7%|**48.9%**|14.8 percentage-point structural cost advantage for PW|
|**Offline Centre Footprint (2026)**|**415+ centres**|353 centres|PW scaled from 28 (FY23) to 353 (FY26), rapidly closing the physical gap|
|**NEET Online/Distance Entry Price**|₹18,470 – ₹23,700|**₹2,499 – ₹3,999**|PW prices 5x–9x lower to fuel a 5.34M paid-learner top-of-funnel|

\---

## Project Structure

```text
Aakash\_vs\_PhysicsWallah\_Business\_Analysis/
├── README.md                                        # Portfolio overview \& executive takeaways
├── 01\_Data/                                         # 6 core verified CSVs + Markdown Data Dictionary \& Quality Notes
├── 02\_Excel\_Analysis/
│   └── Aakash\_vs\_PW\_Business\_Analysis.xlsx          # Multi-tab financial model, live formulas \& 4-chart Executive Dashboard
├── 03\_SQL\_Server/
│   ├── 01\_create\_schema.sql                         # Normalized relational schema (SQL Server Express / SSMS)
│   ├── 02\_load\_data.sql                             # Verified INSERT script (run directly in SSMS with F5)
│   └── 03\_analytical\_views\_and\_queries.sql          # Power BI-ready Views + CAGR, Margin \& Cost Structure queries
├── 04\_Python\_Analysis/
│   └── Aakash\_vs\_PW\_Complete\_Analysis.ipynb         # Consolidated, pre-executed end-to-end Jupyter Notebook
└── 05\_Power\_BI\_Dashboard/
    ├── Aakash\_vs\_PW\_Business\_Analysis.pbix          # Original Power BI Desktop file (preserved intact)
    ├── DAX\_Measures.dax                             # Copy-paste DAX measures for all KPIs
    ├── Power\_BI\_Completion\_Guide.md                 # Step-by-step guide to connect SQL Server \& finish Pages 2–3
    ├── Aakash\_vs\_PW\_Executive\_Dashboard.pdf         # Complete 3-page landscape Executive Dashboard PDF
    ├── Aakash\_vs\_PW\_Interactive\_Dashboard.html      # Complete 3-tab interactive browser dashboard (Chart.js)
    └── screenshots/                                 # High-resolution PNG exports of Pages 1–3 for GitHub/LinkedIn
```

\---

## How to Run Each Layer

1. **Excel:** Open `02\_Excel\_Analysis/Aakash\_vs\_PW\_Business\_Analysis.xlsx` directly on the `Executive\_Dashboard` tab.
2. **SQL Server:** Open SSMS and execute `01\_create\_schema.sql`, then `02\_load\_data.sql`, then `03\_analytical\_views\_and\_queries.sql` in order.
3. **Python:** Open `04\_Python\_Analysis/Aakash\_vs\_PW\_Complete\_Analysis.ipynb` in JupyterLab or VS Code (all outputs and charts are already executed and embedded).
4. **Dashboards:** Double-click `05\_Power\_BI\_Dashboard/Aakash\_vs\_PW\_Interactive\_Dashboard.html` for the interactive 3-page dashboard, view `Aakash\_vs\_PW\_Executive\_Dashboard.pdf`, or follow `Power\_BI\_Completion\_Guide.md` to connect Power BI Desktop to your SQL Server views.

