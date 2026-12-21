# Data Dictionary & Quality Notes

This document consolidates the project's data definitions and methodological guardrails (converted from legacy CSV metadata files for cleaner portfolio readability).

## 1. Data Dictionary

| Field Name | Dataset | Definition | Data Type | Unit |
| :--- | :--- | :--- | :--- | :--- |
| `revenue_from_operations_inr_cr` | Financials | Operating revenue in INR crore; do not substitute total income. | Numeric | ₹ crore |
| `total_operating_income_inr_cr` | Financials | CARE rating-agency total operating income (TOI); may not be exactly identical to revenue from operations. | Numeric | ₹ crore |
| `total_income_inr_cr` | Financials | Revenue from operations plus other income and other applicable income lines. | Numeric | ₹ crore |
| `total_expenses_inr_cr` | Financials | Total expenses as reported in the relevant statement; check whether exceptional items are included separately. | Numeric | ₹ crore |
| `ebitda_inr_cr` | Financials | EBITDA only where the source explicitly reports it; definitions may differ. | Numeric | ₹ crore |
| `pbildt_inr_cr` | Financials | Profit before interest, lease rentals, depreciation and taxes as used by CARE. | Numeric | ₹ crore |
| `profit_before_tax_inr_cr` | Financials | Profit/loss before tax as reported. | Numeric | ₹ crore |
| `exceptional_items_inr_cr` | Financials | Exceptional items; positive/negative sign follows source accounting presentation where available. | Numeric | ₹ crore |
| `profit_after_tax_inr_cr` | Financials | Statutory reported PAT; negative values represent losses. | Numeric | ₹ crore |
| `total_paid_users` | Operations | PW aggregate of online unique transacting users plus offline student enrolments. | Numeric | million |
| `unique_transacting_users_online` | Operations | Unique paying online users identified by unique mobile numbers. | Numeric | million |
| `offline_student_enrolments` | Operations | Company-defined offline/hybrid enrolments; may include continuing students. | Numeric | million |
| `total_offline_centres` | Operations | Centre count; may include company and subsidiary centres depending on source. | Numeric | centres |
| `education_categories` | Operations | PW category count under its disclosed definition; not all individual courses. | Numeric | categories |
| `registered_candidates` | Market | Candidates registered for an examination; not the same as paid coaching demand. | Integer | candidates |
| `market_value_low/high` | Market | Lower/upper bound of an industry market estimate; retain original currency and market scope. | Numeric | INR billion / USD billion |
| `displayed_price_inr` | Pricing | Publicly displayed price on the source page on the snapshot date; discounts may change. | Numeric | INR |

## 2. Data Quality & Comparability Guardrails

| Issue ID | Topic | Identified Issue | Required Handling |
| :--- | :--- | :--- | :--- |
| **DQ01** | Aakash reporting basis | Aakash data spans audited standalone FY21, secondary standalone FY22/FY23 reports, consolidated FY23/FY24 reports, CARE provisional standalone FY24/FY25 figures and later FY25/FY26 filing summaries. | Keep every row's reporting_basis and data_status; never collapse into one unqualified five-year audited series. |
| **DQ02** | Aakash FY24 exceptional items | Aakash FY24 reported consolidated loss of about ₹2,443 Cr was driven primarily by exceptional items reported at about ₹2,720 Cr; underlying operating EBITDA remained positive at about ₹307 Cr. | Show statutory PAT and operating/normalised indicators separately; do not conclude the coaching business itself generated a ₹2,443 Cr operating loss. |
| **DQ03** | Aakash FY25 conflict | CARE provisional FY25 TOI/PAT figures differ from later media reporting based on company filings. | Retain separate rows and source notes; prefer later filed figures only after checking the original statement. |
| **DQ04** | PW standalone vs consolidated | PW standalone and consolidated results differ materially because the consolidated group includes subsidiaries and acquisitions. | Use standalone-to-standalone for parent company comparison and consolidated-to-consolidated for group comparison. |
| **DQ05** | PW FY24 growth | PW RHP explains FY24 growth partly reflects full-year consolidation of subsidiaries acquired in FY23 and Xylem from June 2023. | Do not call all FY24 growth organic. |
| **DQ06** | Paid users vs enrolments | PW defines total paid users as online unique transacting users plus offline student enrolments; offline enrolments can include continuing students. | Do not interpret these figures as new admissions, leads, unique annual footfall or active app users. |
| **DQ07** | Centre count | Aakash and PW centre figures may include owned, franchise, hybrid, subsidiary or other centre formats. | Document each company's definition and period before calculating centre productivity. |
| **DQ08** | Pricing comparison | Aakash DLP packages and PW live online batches have different course components, durations and support inclusions. | Do not compare displayed prices without a package-feature and duration adjustment. |
| **DQ09** | Market size definitions | PW RHP's UG entrance preparation market estimates and Redseer's broader FY26 test-preparation market estimate have different scopes. | Keep separate series; do not join into a single trend line. |
| **DQ10** | Reviews and sentiment | Public reviews are self-selected and may over-represent highly satisfied or dissatisfied users. | Use a defined sampling frame, date, platform, rating and review count; avoid claiming representative satisfaction. |
| **DQ11** | Lead funnel data | Actual leads, hot leads, conversion rates and student-level funnel data are not publicly disclosed in the reviewed sources. | Use public paid users, enrolments, search interest and reported admissions proxies; never fabricate internal funnel metrics. |
| **DQ12** | Forecasting limitation | Five annual observations are insufficient for reliable complex machine-learning forecasting. | Use transparent scenarios and sensitivity analysis; use quarterly/monthly data only if a consistent series is available. |
| **DQ13** | Aakash FY25/FY26 expense totals | Entrackr's detailed FY26 article reports FY25 expenses ₹2,378 Cr and FY26 expenses ₹2,398 Cr, while Inc42's FY26 tracker table presents ₹2,397 Cr for FY25 and ₹2,378 Cr for FY26. | Use Entrackr's detailed FY26 article provisionally and retain the conflict in notes; verify the original Aakash ROC filings before finalising ratios. |