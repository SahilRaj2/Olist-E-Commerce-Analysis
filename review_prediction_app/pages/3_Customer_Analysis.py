import streamlit as st
import plotly.express as px
from utils import read_all

st.set_page_config(page_title="Customer Analysis",page_icon="👥",layout="wide")

from auth_utils import require_login
require_login()
st.title("Customer Analysis")
st.caption("Customer reach, location, and repeat-purchase patterns")
d,c=read_all(); cu,o=d["customers"],d["orders"]
if cu is None:
    st.info("Add cleaned_customers.csv to the data folder.")
else:
    uid=c["unique_customer"] or c["customer_id"]
    n=cu[uid].nunique() if uid else len(cu)
    cols=st.columns(3)
    cols[0].metric("Customer Records",f"{len(cu):,}")
    cols[1].metric("Unique Customers",f"{n:,}")
    cols[2].metric("States Covered",f"{cu[c['state']].nunique()}" if c["state"] else "—")
    a,b=st.columns(2)
    with a:
        st.subheader("Customer Region Distribution")
        if c["state"]:
            q=cu[c["state"]].value_counts().rename_axis("State").reset_index(name="Customers")
            st.plotly_chart(px.bar(q,x="State",y="Customers"),use_container_width=True)
    with b:
        st.subheader("Top 10 Cities by Customers")
        if c["city"]:
            q=cu[c["city"]].value_counts().head(10).sort_values().rename_axis("City").reset_index(name="Customers")
            st.plotly_chart(px.bar(q,x="Customers",y="City",orientation="h"),use_container_width=True)
    st.subheader("One-Time vs Repeat Customers")
    if o is not None and c["oid"] and c["order_customer_id"] and c["customer_id"] and c["unique_customer"] and o[c["oid"]].is_unique:
        q=o[[c["oid"],c["order_customer_id"]]].merge(cu[[c["customer_id"],c["unique_customer"]]].drop_duplicates(c["customer_id"]),left_on=c["order_customer_id"],right_on=c["customer_id"],how="left")
        counts=q.groupby(c["unique_customer"])[c["oid"]].nunique()
        repeat=(counts>1).sum(); once=(counts==1).sum()
        pie=__import__("pandas").DataFrame({"Customer Type":["One-Time","Repeat"],"Customers":[once,repeat]})
        st.plotly_chart(px.pie(pie,names="Customer Type",values="Customers",hole=.5),use_container_width=True)
    else:
        st.caption("Repeat-customer chart needs orders linked to customer_unique_id.")
