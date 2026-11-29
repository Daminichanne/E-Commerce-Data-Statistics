"""Clean the authorized source workbook into a privacy-reduced public CSV."""
import pandas as pd, re
from pathlib import Path
SOURCE = Path("second new data of e-comeerce customers.xlsx")
OUTPUT = Path("data/cleaned_ecommerce_orders.csv")
df = pd.read_excel(SOURCE, sheet_name="DataCoSupplyChainDataset")
df.columns = [re.sub(r"_+", "_", re.sub(r"[^a-z0-9]+", "_", c.lower())).strip("_") for c in df.columns]
remove = ["customer_fname", "customer_lname", "customer_street", "customer_zipcode", "customer_id", "order_customer_id", "order_zipcode", "latitude", "longitude"]
df = df.drop(columns=[c for c in remove if c in df.columns]).drop_duplicates()
for c in df.select_dtypes(include="object").columns:
    df[c] = df[c].astype("string").str.strip().replace({"": pd.NA})
for c in ["order_date_dateorders", "shipping_date_dateorders"]:
    df[c] = pd.to_datetime(df[c], errors="coerce")
df["shipping_delay_days"] = df["days_for_shipping_real"] - df["days_for_shipment_scheduled"]
df["is_late_delivery"] = (df["shipping_delay_days"] > 0).astype("int8")
df["order_year"] = df["order_date_dateorders"].dt.year
df["order_month"] = df["order_date_dateorders"].dt.month
df["order_month_name"] = df["order_date_dateorders"].dt.strftime("%b")
OUTPUT.parent.mkdir(parents=True, exist_ok=True)
df.to_csv(OUTPUT, index=False)
print(f"Saved {len(df):,} rows to {OUTPUT}")
