-- ============================================================================
-- Aakash (AESL) vs. Physics Wallah (PW) Business Analysis
-- Script 01: Database & Normalized Schema Creation (Microsoft SQL Server / SSMS)
-- ============================================================================

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'EdTech_AESL_vs_PW')
BEGIN
    CREATE DATABASE EdTech_AESL_vs_PW;
END
GO

USE EdTech_AESL_vs_PW;
GO

DROP TABLE IF EXISTS fact_financials_annual;
DROP TABLE IF EXISTS fact_expense_breakdown;
DROP TABLE IF EXISTS fact_operational_metrics;
DROP TABLE IF EXISTS fact_course_pricing;
DROP TABLE IF EXISTS fact_market_demand;
DROP TABLE IF EXISTS dim_company;
GO

CREATE TABLE dim_company (
    company_id          INT IDENTITY(1,1) PRIMARY KEY,
    company_code        VARCHAR(20) NOT NULL UNIQUE,
    company_name        NVARCHAR(120) NOT NULL,
    listing_status      VARCHAR(30) NOT NULL,
    primary_model       NVARCHAR(100) NOT NULL,
    founded_year        INT NULL
);

CREATE TABLE fact_financials_annual (
    fin_id                              INT IDENTITY(1,1) PRIMARY KEY,
    company_code                        VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES dim_company(company_code),
    raw_company_label                   NVARCHAR(120) NOT NULL,
    fiscal_year                         VARCHAR(10) NOT NULL,
    fiscal_year_num                     INT NOT NULL,
    reporting_basis                     NVARCHAR(100) NOT NULL,
    data_status                         NVARCHAR(120) NULL,
    is_primary_comparison_series        BIT NOT NULL DEFAULT 0,
    revenue_from_operations_inr_cr      DECIMAL(12,2) NULL,
    other_income_inr_cr                 DECIMAL(12,2) NULL,
    total_income_inr_cr                 DECIMAL(12,2) NULL,
    total_expenses_inr_cr               DECIMAL(12,2) NULL,
    ebitda_inr_cr                       DECIMAL(12,2) NULL,
    profit_before_tax_inr_cr            DECIMAL(12,2) NULL,
    exceptional_items_inr_cr            DECIMAL(12,2) NULL,
    profit_after_tax_inr_cr             DECIMAL(12,2) NULL,
    source_id                           VARCHAR(50) NULL,
    source_confidence                   VARCHAR(30) NULL
);

CREATE TABLE fact_expense_breakdown (
    exp_id                  INT IDENTITY(1,1) PRIMARY KEY,
    company_code            VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES dim_company(company_code),
    raw_company_label       NVARCHAR(120) NOT NULL,
    fiscal_year             VARCHAR(10) NOT NULL,
    reporting_basis         NVARCHAR(100) NOT NULL,
    expense_or_cost_metric  NVARCHAR(120) NOT NULL,
    amount_inr_cr           DECIMAL(12,3) NULL,
    unit                    VARCHAR(40) NULL,
    source_id               VARCHAR(50) NULL
);

CREATE TABLE fact_operational_metrics (
    ops_id                  INT IDENTITY(1,1) PRIMARY KEY,
    company_code            VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES dim_company(company_code),
    period_label            VARCHAR(20) NOT NULL,
    period_type             VARCHAR(40) NULL,
    metric_name             NVARCHAR(100) NOT NULL,
    metric_value            DECIMAL(14,2) NULL,
    unit                    VARCHAR(40) NULL,
    source_id               VARCHAR(50) NULL
);

CREATE TABLE fact_course_pricing (
    price_id                INT IDENTITY(1,1) PRIMARY KEY,
    company_code            VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES dim_company(company_code),
    exam                    NVARCHAR(50) NOT NULL,
    delivery_mode           NVARCHAR(100) NOT NULL,
    product_name            NVARCHAR(180) NOT NULL,
    displayed_price_inr     DECIMAL(10,2) NOT NULL,
    snapshot_date           VARCHAR(30) NULL,
    source_id               VARCHAR(50) NULL
);

CREATE TABLE fact_market_demand (
    mkt_id                  INT IDENTITY(1,1) PRIMARY KEY,
    market_or_exam          NVARCHAR(120) NOT NULL,
    period_label            VARCHAR(20) NOT NULL,
    data_type               VARCHAR(40) NULL,
    metric_name             NVARCHAR(100) NOT NULL,
    metric_value            DECIMAL(14,2) NULL,
    unit                    VARCHAR(40) NULL,
    source_id               VARCHAR(50) NULL
);
GO
