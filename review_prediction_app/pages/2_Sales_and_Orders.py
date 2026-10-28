import streamlit as st
import plotly.express as px
from utils import read_all, monthly_revenue, to_num

st.set_page_config(page_title="Sales & Orders", page_icon="💰", layout="wide")

from auth_utils import require_login
require_login()
st.title("Sales & Orders")
st.caption("Revenue trends, order status, and payment methods")
d,c=read_all(); o,it,p=d["orders"],d["items"],d["payments"]
a,b=st.columns(2)
with a:
    st.subheader("Order Status Distribution")
    if o is not None and c["status"]:
        q=o[c["status"]].fillna("Unknown").value_counts().rename_axis("Status").reset_index(name="Orders")
        st.plotly_chart(px.bar(q.sort_values("Orders"),x="Orders",y="Status",orientation="h"),use_container_width=True)
    else: st.info("Add orders CSV.")
with b:
    st.subheader("Payment Types")
    if p is not None and c["payment_type"]:
        q=p[c["payment_type"]].fillna("Unknown").value_counts().rename_axis("Payment Type").reset_index(name="Transactions")
        st.plotly_chart(px.pie(q,names="Payment Type",values="Transactions",hole=.45),use_container_width=True)
    else: st.info("Add order_payments CSV.")
st.subheader("Monthly Revenue")
q=monthly_revenue(d,c)
if q is not None: st.plotly_chart(px.bar(q,x="Month",y="Revenue"),use_container_width=True)
else: st.info("Monthly revenue requires order_purchase_timestamp, order_id and price.")
if o is not None and it is not None and c["oid"] and c["item_oid"] and c["price"]:
    st.subheader("Top Cities by Sales")
    ocid=c["order_customer_id"]; cid=c["customer_id"]; city=c["city"]
    if all([ocid,cid,city]) and o[c["oid"]].is_unique:
        q=it[[c["item_oid"],c["price"]]].merge(o[[c["oid"],ocid]],left_on=c["item_oid"],right_on=c["oid"],how="left")
        q=q.merge(d["customers"][[cid,city]].drop_duplicates(cid),left_on=ocid,right_on=cid,how="left")
        q["Sales"]=to_num(q,c["price"])
        q=q.groupby(city)["Sales"].sum().nlargest(10).sort_values().reset_index()
        st.plotly_chart(px.bar(q,x="Sales",y=city,orientation="h"),use_container_width=True)
    else: st.caption("Customer city relationship columns were not found.")
