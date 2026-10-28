import streamlit as st
import plotly.express as px
from utils import read_all, to_num

st.set_page_config(page_title="Delivery & Reviews",page_icon="🚚",layout="wide")

from auth_utils import require_login
require_login()
st.title("Delivery & Reviews")
st.caption("Delivery timeliness and customer satisfaction")
d,c=read_all(); o,r=d["orders"],d["reviews"]
a,b=st.columns(2)
with a:
    st.subheader("On-Time vs Late Deliveries")
    if o is not None and c["delivered"] and c["estimated"]:
        q=o.dropna(subset=[c["delivered"],c["estimated"]]).copy()
        q["Delivery Status"]=q.apply(lambda x:"Late" if x[c["delivered"]]>x[c["estimated"]] else "On-Time",axis=1)
        counts=q["Delivery Status"].value_counts().rename_axis("Delivery Status").reset_index(name="Orders")
        st.plotly_chart(px.bar(counts,x="Delivery Status",y="Orders",color="Delivery Status"),use_container_width=True)
        if c["purchase"]:
            q["Delivery Days"]=(q[c["delivered"]]-q[c["purchase"]]).dt.total_seconds()/86400
            st.metric("Average Delivery Time",f"{q['Delivery Days'].mean():.2f} days")
    else: st.info("Orders need purchase, delivered, and estimated delivery timestamps.")
with b:
    st.subheader("Review Score Distribution")
    if r is not None and c["score"]:
        q=r[c["score"]].value_counts().sort_index().rename_axis("Review Score").reset_index(name="Reviews")
        st.plotly_chart(px.bar(q,x="Review Score",y="Reviews",color="Review Score"),use_container_width=True)
        st.metric("Average Review Score",f"{to_num(r,c['score']).mean():.2f}")
    else: st.info("Add order_reviews CSV.")
st.subheader("Average Review Score by Delivery Status")
if o is not None and r is not None and all(c[k] for k in ["oid","review_oid","delivered","estimated","score"]) and o[c["oid"]].is_unique:
    q=o[[c["oid"],c["delivered"],c["estimated"]]].merge(r[[c["review_oid"],c["score"]]],left_on=c["oid"],right_on=c["review_oid"],how="inner")
    q=q.dropna(subset=[c["delivered"],c["estimated"]])
    q["Delivery Status"]=q.apply(lambda x:"Late" if x[c["delivered"]]>x[c["estimated"]] else "On-Time",axis=1)
    q["Review Score"]=to_num(q,c["score"])
    avg=q.groupby("Delivery Status",as_index=False)["Review Score"].mean()
    st.plotly_chart(px.bar(avg,x="Delivery Status",y="Review Score",color="Delivery Status"),use_container_width=True)
else: st.caption("Needs orders and reviews with matching order IDs and delivery timestamps.")
