import streamlit as st
import plotly.express as px
from utils import read_all, monthly_revenue, revenue_by_state, revenue_by_category, need_data, to_num

st.set_page_config(page_title="Project Overview", page_icon="📊", layout="wide")

from auth_utils import require_login
require_login()
st.title("Olist E-Commerce Analysis")
st.caption("Executive overview | Brazilian marketplace, 2016–2018")

# Project summary: explain the purpose before showing the dashboard metrics.
st.subheader("Project Summary")
st.markdown("""
This project analyzes the **Brazilian Olist e-commerce marketplace** using historical data on orders, customers, products, sellers, payments, delivery, and customer reviews. The goal is to understand marketplace performance, identify patterns in sales and customer behavior, and highlight areas where the business may improve its operations and customer experience.
""")

summary_cols = st.columns(3)
with summary_cols[0]:
    st.markdown("**Business Objective**")
    st.write("Measure sales and order performance, understand customer and product trends, and assess delivery and review outcomes.")
with summary_cols[1]:
    st.markdown("**Analysis Coverage**")
    st.write("Sales & Orders · Customer Analysis · Products & Sellers · Delivery & Reviews · Review Score Prediction")
with summary_cols[2]:
    st.markdown("**Expected Outcome**")
    st.write("Turn raw marketplace data into clear KPIs and insights that can support better business decisions.")

with st.expander("How to explore this project"):
    st.write("Use the pages in the sidebar to explore each analysis area. The overview below provides a high-level snapshot; the other pages contain more detailed breakdowns and the review-score prediction tool.")

st.divider()
d,c=read_all()
o,it,r,cu=d["orders"],d["items"],d["reviews"],d["customers"]
if all(d[k] is None for k in d):
    st.info("Add cleaned CSV files to the data folder. The existing Review Score Predictor remains in app.py.")
else:
    oid,status,price=c["oid"],c["status"],c["price"]
    total_orders=o[oid].nunique() if o is not None and oid else None
    revenue=to_num(it,price).sum() if it is not None and price else None
    cust_col=c["unique_customer"] or c["customer_id"]
    customers=cu[cust_col].nunique() if cu is not None and cust_col else None
    score=to_num(r,c["score"]).mean() if r is not None and c["score"] else None
    aov=revenue/total_orders if revenue is not None and total_orders else None
    cols=st.columns(5)
    cols[0].metric("Total Orders",f"{total_orders:,.0f}" if total_orders is not None else "—")
    cols[1].metric("Total Revenue",f"R$ {revenue/1e6:.2f}M" if revenue is not None else "—")
    cols[2].metric("Unique Customers",f"{customers:,.0f}" if customers is not None else "—")
    cols[3].metric("Average Order Value",f"{aov:,.2f}" if aov is not None else "—")
    cols[4].metric("Average Review Score",f"{score:.2f}" if score is not None else "—")
    a,b=st.columns(2)
    with a:
        st.subheader("Monthly Revenue Trend")
        trend=monthly_revenue(d,c)
        if trend is not None: st.plotly_chart(px.line(trend,x="Month",y="Revenue",markers=True),use_container_width=True)
        else: st.caption("Requires orders and order_items data.")
    with b:
        st.subheader("Order Status Distribution")
        if o is not None and status:
            q=o[status].fillna("Unknown").value_counts().rename_axis("Status").reset_index(name="Orders")
            st.plotly_chart(px.pie(q,names="Status",values="Orders",hole=.48),use_container_width=True)
        else: st.caption("Requires order_status in orders.")
    a,b=st.columns(2)
    with a:
        st.subheader("Top Product Categories by Sales")
        q=revenue_by_category(d,c)
        if q is not None:
            cat=c["category"]; q=q.head(5).sort_values("Sales"); q[cat]=q[cat].fillna("Unknown")
            st.plotly_chart(px.bar(q,x="Sales",y=cat,orientation="h"),use_container_width=True)
        else: st.caption("Requires order_items and products.")
    with b:
        st.subheader("Top States by Revenue")
        q=revenue_by_state(d,c)
        if q is not None:
            state=c["state"]; q=q.head(5).sort_values("Sales")
            st.plotly_chart(px.bar(q,x="Sales",y=state,orientation="h"),use_container_width=True)
        else: st.caption("Requires orders, customers, and order_items.")
