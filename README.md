# Zepto MySQL Inventory Analysis

SQL data cleaning and exploratory analysis of Zepto retail/inventory data in MySQL, structured into modular scripts for schema setup, cleaning, and 10 analytical queries.

## Project Structure
```text
zepto-mysql-analysis/
├── .gitignore
├── README.md
└── Sql/
    ├── Table_creation.sql
    ├── 02_data_cleaning.sql
    └── 03_analysis_queries.sql
```

## Dataset & MySQL Adaptations
- **Source:** Zepto retail/inventory dataset (`zepto_v1.xlsx` — excluded from Git via `.gitignore`).
- **Scope:** ~3,728 imported rows across ~1,674 distinct product names (verify exact post-cleaning counts from your runs).
- **MySQL adjustments:** Handled column casing differences, zero/null checks, safe `DELETE`/`UPDATE` guards, and paise-to-rupee price scaling.

## Highlights (10 Queries)
- **Baseline & stock health:** Category breakdowns, stock vs. out-of-stock counts, and duplicate SKU/name checks.
- **Pricing & discounts:** MRP vs. discounted selling price checks, discount erosion, and category averages.
- **Window functions & CTEs:** Standardized on `DENSE_RANK()` for clean tiering and top-N cutoffs without gaps after ties.

## How to Run
1. Create the database/table using `Sql/Table_creation.sql`.
2. Import your local dataset in MySQL Workbench and run `Sql/02_data_cleaning.sql`.
3. Run `Sql/03_analysis_queries.sql` to reproduce the 10 insights.
