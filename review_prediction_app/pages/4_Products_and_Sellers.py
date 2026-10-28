import streamlit as st
import plotly.express as px
import pandas as pd
from utils import read_all, revenue_by_category, to_num

st.set_page_config(page_title="Products & Sellers",page_icon="📦",layout="wide")

from auth_utils import require_login
require_login()
st.title("Products & Sellers")
st.caption("Best-selling categories, products, and sellers")
d,c=read_all(); it,pr=d["items"],d["products"]
a,b=st.columns(2)
with a:
    st.subheader("Top 10 Product Categories by Sales")
    q=revenue_by_category(d,c)
    if q is not None:
        cat=c["category"]; q=q.head(10).sort_values("Sales"); q[cat]=q[cat].fillna("Unknown")
        st.plotly_chart(px.bar(q,x="Sales",y=cat,orientation="h"),use_container_width=True)
    else: st.info("Add order_items and products CSVs.")
with b:
    st.subheader("Top 10 Sellers by Sales")
    if it is not None and c["item_sid"] and c["price"]:
        q=it[[c["item_sid"],c["price"]]].copy(); q["Sales"]=to_num(q,c["price"])
        q=q.groupby(c["item_sid"])["Sales"].sum().nlargest(10).sort_values().reset_index()
        st.plotly_chart(px.bar(q,x="Sales",y=c["item_sid"],orientation="h"),use_container_width=True)
    else: st.info("Order items must contain seller_id and price.")
st.subheader("Top 10 Products by Sales")
if it is not None and c["item_pid"] and c["price"]:
    q=it[[c["item_pid"],c["price"]]].copy(); q["Sales"]=to_num(q,c["price"])
    q=q.groupby(c["item_pid"])["Sales"].sum().nlargest(10).sort_values().reset_index()
    st.plotly_chart(px.bar(q,x="Sales",y=c["item_pid"],orientation="h"),use_container_width=True)
else: st.info("Order items must contain product_id and price.")
