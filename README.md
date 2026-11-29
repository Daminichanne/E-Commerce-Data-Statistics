# E-Commerce & Supply Chain Analytics

A portfolio project exploring order sales, product categories, customer segments, regional performance and delivery operations using Excel, SQL and Power BI.

## Dataset
The supplied workbook contains 99,999 records and 49 source columns in the `DataCoSupplyChainDataset` sheet. The cleaned public dataset has 99,999 rows and 45 columns. Dates range from 2015-01-01 to 2018-01-31.

**Privacy:** The public dataset excludes customer names, street addresses, customer identifiers, postal codes and latitude/longitude. The original workbook is intentionally not included in this public repository.

## Tools
- Excel: data review and KPI summary
- SQL: business analysis queries
- Power BI: interactive dashboard (build using the guide in `powerbi/`)

## Repository Structure
```text
├── data/
│   └── cleaned_ecommerce_orders.csv
├── analysis/
│   ├── clean_data.py
│   ├── ecommerce_analysis_summary.xlsx
│   └── initial_insights.md
├── sql/
│   └── ecommerce_queries.sql
├── powerbi/
│   └── POWER_BI_DASHBOARD_GUIDE.md
├── docs/
│   ├── data_cleaning_log.md
│   └── data_dictionary.md
└── README.md
```

## Key Questions
1. How do sales change over time?
2. Which categories, products and regions contribute most to sales?
3. How do customer segments and payment types compare?
4. Which shipping modes show higher late-delivery rates?
5. How are discounts associated with sales and profit metrics?

## Initial KPIs
| KPI | Value |
|---|---:|
| Order-line records | 99,999 |
| Distinct orders | 47,061 |
| Total sales | 19,510,881.95 |
| Late delivery rate | 58.10% |

Currency is not explicitly stated in the source, so values are shown without a currency symbol.

## How to Use
1. Load `data/cleaned_ecommerce_orders.csv` into Excel, Power BI or your SQL database.
2. Run queries from `sql/ecommerce_queries.sql` after importing the CSV as `ecommerce_orders`.
3. Follow `powerbi/POWER_BI_DASHBOARD_GUIDE.md` to create the dashboard.
4. Review the cleaning rules and field definitions in `docs/`.

## Metric Caution
Each row is an order item. Do not count rows as unique orders; use `COUNT(DISTINCT order_id)`. Profit-related fields should be checked against the dataset's business definition before being interpreted as financial statements.

## License / Attribution
This repository contains a cleaned derivative of a dataset supplied by the project owner. Before public redistribution, confirm that you have the right to publish the source dataset and comply with its original license/terms.
