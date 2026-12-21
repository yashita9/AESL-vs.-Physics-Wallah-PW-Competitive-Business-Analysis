-- ============================================================================
-- Aakash (AESL) vs. Physics Wallah (PW) Business Analysis
-- Script 03: Power BI Analytical Views & Executive SQL Queries
-- ============================================================================
USE EdTech_AESL_vs_PW;
GO

CREATE OR ALTER VIEW vw_financials_comparable AS
WITH base AS (
    SELECT
        c.company_code,
        c.company_name,
        f.fiscal_year,
        f.fiscal_year_num,
        f.reporting_basis,
        f.revenue_from_operations_inr_cr AS revenue_cr,
        f.total_expenses_inr_cr AS expenses_cr,
        f.ebitda_inr_cr AS ebitda_cr,
        f.exceptional_items_inr_cr AS exceptional_cr,
        f.profit_after_tax_inr_cr AS pat_cr,
        LAG(f.revenue_from_operations_inr_cr) OVER (
            PARTITION BY f.company_code ORDER BY f.fiscal_year_num
        ) AS prev_year_revenue_cr
    FROM fact_financials_annual f
    JOIN dim_company c ON f.company_code = c.company_code
    WHERE f.is_primary_comparison_series = 1
)
SELECT
    company_code,
    company_name,
    fiscal_year,
    fiscal_year_num,
    reporting_basis,
    revenue_cr,
    expenses_cr,
    ebitda_cr,
    exceptional_cr,
    pat_cr,
    CAST(CASE WHEN prev_year_revenue_cr > 0
              THEN ((revenue_cr - prev_year_revenue_cr) / prev_year_revenue_cr) * 100.0
         END AS DECIMAL(10,2)) AS yoy_revenue_growth_pct,
    CAST(CASE WHEN revenue_cr > 0 AND ebitda_cr IS NOT NULL
              THEN (ebitda_cr / revenue_cr) * 100.0
         END AS DECIMAL(10,2)) AS ebitda_margin_pct,
    CAST(CASE WHEN revenue_cr > 0
              THEN (pat_cr / revenue_cr) * 100.0
         END AS DECIMAL(10,2)) AS pat_margin_pct,
    CAST(CASE WHEN revenue_cr > 0
              THEN (expenses_cr / revenue_cr) * 100.0
         END AS DECIMAL(10,2)) AS expense_to_revenue_pct
FROM base;
GO

CREATE OR ALTER VIEW vw_cost_structure_ratios AS
WITH emp AS (
    SELECT
        company_code,
        fiscal_year,
        MAX(CASE WHEN expense_or_cost_metric = 'employee_benefits_expense' THEN amount_inr_cr END) AS employee_cost_cr,
        MAX(CASE WHEN expense_or_cost_metric = 'depreciation_and_amortisation' THEN amount_inr_cr END) AS depreciation_cr,
        MAX(CASE WHEN expense_or_cost_metric = 'other_expenses' THEN amount_inr_cr END) AS other_expenses_cr,
        MAX(CASE WHEN expense_or_cost_metric = 'total_expenses' THEN amount_inr_cr END) AS total_expenses_cr
    FROM fact_expense_breakdown
    WHERE (company_code = 'AESL' AND fiscal_year IN ('FY2023','FY2024','FY2025','FY2026'))
       OR (company_code = 'PW' AND reporting_basis LIKE 'Consolidated%' AND fiscal_year IN ('FY2023','FY2024','FY2025','FY2026'))
    GROUP BY company_code, fiscal_year
)
SELECT
    e.company_code,
    e.fiscal_year,
    f.revenue_cr,
    e.employee_cost_cr,
    e.depreciation_cr,
    e.other_expenses_cr,
    e.total_expenses_cr,
    CAST((e.employee_cost_cr / NULLIF(f.revenue_cr, 0)) * 100.0 AS DECIMAL(10,2)) AS employee_pct_of_revenue,
    CAST((e.employee_cost_cr / NULLIF(e.total_expenses_cr, 0)) * 100.0 AS DECIMAL(10,2)) AS employee_pct_of_total_exp
FROM emp e
JOIN vw_financials_comparable f
  ON e.company_code = f.company_code AND e.fiscal_year = f.fiscal_year;
GO

CREATE OR ALTER VIEW vw_pw_operational_growth AS
SELECT
    period_label AS fiscal_year,
    MAX(CASE WHEN metric_name = 'total_paid_users' THEN metric_value END) AS total_paid_users_m,
    MAX(CASE WHEN metric_name = 'unique_transacting_users_online' THEN metric_value END) AS online_users_m,
    MAX(CASE WHEN metric_name = 'offline_student_enrolments' THEN metric_value END) AS offline_enrolments_m,
    MAX(CASE WHEN metric_name = 'total_offline_centres' THEN metric_value END) AS offline_centres,
    MAX(CASE WHEN metric_name = 'education_categories' THEN metric_value END) AS categories_count
FROM fact_operational_metrics
WHERE company_code = 'PW' AND period_label IN ('FY2023','FY2024','FY2025','FY2026')
GROUP BY period_label;
GO

CREATE OR ALTER VIEW vw_pricing_positioning AS
SELECT
    c.company_code,
    c.company_name,
    p.exam,
    p.delivery_mode,
    p.product_name,
    p.displayed_price_inr,
    CAST(p.displayed_price_inr / MIN(p.displayed_price_inr) OVER () AS DECIMAL(10,2)) AS price_multiple_vs_min
FROM fact_course_pricing p
JOIN dim_company c ON p.company_code = c.company_code;
GO

-- Executive Analytical Queries
SELECT * FROM vw_financials_comparable ORDER BY company_code, fiscal_year_num;

SELECT
    company_code,
    MAX(CASE WHEN fiscal_year = 'FY2022' THEN revenue_cr END) AS fy22_rev_cr,
    MAX(CASE WHEN fiscal_year = 'FY2026' THEN revenue_cr END) AS fy26_rev_cr,
    CAST((POWER(
        MAX(CASE WHEN fiscal_year = 'FY2026' THEN revenue_cr END) /
        NULLIF(MAX(CASE WHEN fiscal_year = 'FY2022' THEN revenue_cr END), 0),
        0.25
    ) - 1) * 100.0 AS DECIMAL(10,2)) AS rev_4yr_cagr_pct
FROM vw_financials_comparable
GROUP BY company_code;

SELECT * FROM vw_cost_structure_ratios ORDER BY fiscal_year, company_code;
SELECT * FROM vw_pw_operational_growth ORDER BY fiscal_year;
SELECT * FROM vw_pricing_positioning ORDER BY displayed_price_inr DESC;
GO
