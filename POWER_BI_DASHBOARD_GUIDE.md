# Power BI Dashboard Guide

## Import
1. Open Power BI Desktop.
2. Select **Get Data → Text/CSV** and import `data/cleaned_ecommerce_orders.csv`.
3. Confirm date columns are Date/Time and numeric columns are numeric.
4. Select **Close & Apply**.

## Suggested report pages
### Page 1 — Executive Overview
Cards: Total Sales, Unique Orders, Order Items, Late Delivery Rate, Average Item Sales.
Charts: monthly sales line chart; sales by market/region bar chart; delivery status donut.
### Page 2 — Product & Customer
Charts: sales by category, top 10 products, sales/profit by customer segment, payment type.
Slicers: order date, market, category, customer segment.
### Page 3 — Shipping & Operations
Charts: late rate by shipping mode, average shipping delay by region, delivery status by market.
Slicers: shipping mode, delivery status, order region.

## Suggested DAX measures
```DAX
Total Sales = SUM(ecommerce_orders[sales])
Unique Orders = DISTINCTCOUNT(ecommerce_orders[order_id])
Order Items = COUNTROWS(ecommerce_orders)
Total Order Profit = SUM(ecommerce_orders[order_profit_per_order])
Late Delivery Rate = DIVIDE(SUM(ecommerce_orders[is_late_delivery]), COUNTROWS(ecommerce_orders))
Average Item Sales = AVERAGE(ecommerce_orders[sales])
```

Save your finished report as `powerbi/ecommerce_analytics_dashboard.pbix`. The PBIX is not generated automatically; create it in Power BI Desktop using this guide.
