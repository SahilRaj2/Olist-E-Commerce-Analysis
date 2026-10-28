from pathlib import Path
import pandas as pd
import streamlit as st
import plotly.express as px

BASE_DIR = Path(__file__).resolve().parent
DATA_DIR = BASE_DIR / "data"

FILES = {
    "orders": ["cleaned_orders.csv", "orders.csv"],
    "customers": ["cleaned_customers.csv", "customers.csv"],
    "items": ["cleaned_order_items.csv", "order_items.csv"],
    "payments": [
    "cleaned_order_payment.csv",
    "cleaned_order_payments.csv",
    "order_payments.csv"
],
    "reviews": ["cleaned_order_reviews.csv", "order_reviews.csv"],
    "products": ["cleaned_products.csv", "products.csv"],
    "sellers": ["cleaned_sellers.csv", "sellers.csv"],
}

def load_data(key):
    for filename in FILES[key]:
        path = DATA_DIR / filename
        if path.exists():
            try:
                return pd.read_csv(path, low_memory=False)
            except Exception as e:
                st.error(f"Could not read {path}: {e}")
    return None

def get_col(df, candidates):
    if df is None:
        return None
    lookup = {str(c).lower(): c for c in df.columns}
    for candidate in candidates:
        if candidate.lower() in lookup:
            return lookup[candidate.lower()]
    return None

def to_num(df, column):
    return pd.to_numeric(df[column], errors="coerce")

def need_data(*tables):
    missing = [t for t in tables if t is None]
    if missing:
        st.warning("Some data files are missing. Add your cleaned CSV files to the `data` folder. See `README_pages_addon.md`.")
        return False
    return True

def read_all():
    d = {key: load_data(key) for key in FILES}
    o, c, i, p, r, pr, s = (d[x] for x in ["orders","customers","items","payments","reviews","products","sellers"])
    cols = {
        "oid": get_col(o, ["order_id"]),
        "status": get_col(o, ["order_status","status"]),
        "purchase": get_col(o, ["order_purchase_timestamp","purchase_timestamp"]),
        "delivered": get_col(o, ["order_delivered_customer_date","delivered_customer_date"]),
        "estimated": get_col(o, ["order_estimated_delivery_date","estimated_delivery_date"]),
        "order_customer_id": get_col(o, ["customer_id"]),
        "customer_id": get_col(c, ["customer_id"]),
        "unique_customer": get_col(c, ["customer_unique_id"]),
        "state": get_col(c, ["customer_state","state"]),
        "city": get_col(c, ["customer_city","city"]),
        "item_oid": get_col(i, ["order_id"]),
        "price": get_col(i, ["price"]),
        "freight": get_col(i, ["freight_value"]),
        "item_pid": get_col(i, ["product_id"]),
        "item_sid": get_col(i, ["seller_id"]),
        "review_oid": get_col(r, ["order_id"]),
        "score": get_col(r, ["review_score"]),
        "product_id": get_col(pr, ["product_id"]),
        "category": get_col(pr, ["product_category_name_english","product_category_name","category"]),
        "payment_type": get_col(p, ["payment_type"]),
    }
    if o is not None:
        for key in ["purchase","delivered","estimated"]:
            cc=cols[key]
            if cc: o[cc]=pd.to_datetime(o[cc],errors="coerce")
    return d, cols

def monthly_revenue(d, c):
    o,i=d["orders"],d["items"]
    if o is None or i is None or not all(c[k] for k in ["oid","purchase","item_oid","price"]):
        return None
    if not o[c["oid"]].is_unique:
        return None
    q=i[[c["item_oid"],c["price"]]].merge(o[[c["oid"],c["purchase"]]],left_on=c["item_oid"],right_on=c["oid"],how="left")
    q=q.dropna(subset=[c["purchase"]])
    q["Revenue"]=pd.to_numeric(q[c["price"]],errors="coerce")
    q["Month"]=q[c["purchase"]].dt.to_period("M").dt.to_timestamp()
    return q.groupby("Month",as_index=False)["Revenue"].sum()

def revenue_by_state(d,c):
    o,cu,it=d["orders"],d["customers"],d["items"]
    keys=["oid","order_customer_id","customer_id","state","item_oid","price"]
    if any(not c[k] for k in keys) or o is None or cu is None or it is None or not o[c["oid"]].is_unique:
        return None
    q=it[[c["item_oid"],c["price"]]].merge(o[[c["oid"],c["order_customer_id"]]],left_on=c["item_oid"],right_on=c["oid"],how="left")
    q=q.merge(cu[[c["customer_id"],c["state"]]].drop_duplicates(c["customer_id"]),left_on=c["order_customer_id"],right_on=c["customer_id"],how="left")
    q["Sales"]=pd.to_numeric(q[c["price"]],errors="coerce")
    return q.groupby(c["state"],dropna=False)["Sales"].sum().sort_values(ascending=False).reset_index()

def revenue_by_category(d,c):
    it,pr=d["items"],d["products"]
    keys=["item_pid","price","product_id","category"]
    if any(not c[k] for k in keys) or it is None or pr is None: return None
    q=it[[c["item_pid"],c["price"]]].merge(pr[[c["product_id"],c["category"]]].drop_duplicates(c["product_id"]),left_on=c["item_pid"],right_on=c["product_id"],how="left")
    q["Sales"]=pd.to_numeric(q[c["price"]],errors="coerce")
    return q.groupby(c["category"],dropna=False)["Sales"].sum().sort_values(ascending=False).reset_index()
