# Data Cleaning Log

- Source workbook: second new data of e-comeerce customers.xlsx
- Source sheet: DataCoSupplyChainDataset
- Source rows: 99,999; columns: 49
- Public cleaned rows: 99,999; columns: 45
- Exact duplicate rows removed: 0
- Removed direct personal identifiers and sensitive location details: customer first/last names, customer street, customer/customer-order IDs, customer/order ZIP codes, latitude and longitude.
- Trimmed whitespace in text columns and standardized column names to snake_case.
- Parsed order and shipping dates; added shipping delay, late-delivery flag, year, month and month-name fields.
- Kept repeated order IDs because each row is an order item, not necessarily a duplicate order.
- No raw source workbook is included in this public ZIP to avoid publishing personal/customer-level details.

## Important metric note
`order_profit_per_order` is repeated across line items in the source in some versions of this dataset. Treat summed profit as a dataset-level line-item aggregation and validate its business definition before presenting it as accounting profit. `sales` is the order-item sales value.
