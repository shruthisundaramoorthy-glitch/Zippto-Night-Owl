
import streamlit as st
import pandas as pd

st.set_page_config(page_title="Zippto Night Owl Dashboard", layout="wide")

st.title("Zippto Night Owl – Business Dashboard")
st.caption("Night-time delivery performance and profitability analysis")

@st.cache_data
def load_data():
    df = pd.read_csv("night_orders_analysis.csv")
    return df

df = load_data()

st.sidebar.header("Filters")

if "city" in df.columns:
    cities = ["All"] + sorted(df["city"].dropna().unique().tolist())
    selected_city = st.sidebar.selectbox("City", cities)
    if selected_city != "All":
        df = df[df["city"] == selected_city]

if "hour_band" in df.columns:
    bands = ["All"] + sorted(df["hour_band"].dropna().unique().tolist())
    selected_band = st.sidebar.selectbox("Hour Band", bands)
    if selected_band != "All":
        df = df[df["hour_band"] == selected_band]

c1, c2, c3 = st.columns(3)

c1.metric("Total Orders", f"{len(df):,}")

if "gmv" in df.columns:
    c2.metric("Total GMV", f"₹{df['gmv'].sum():,.0f}")

if "aov" in df.columns:
    c3.metric("Average AOV", f"₹{df['aov'].mean():,.2f}")

st.subheader("Orders by City")
if "city" in df.columns:
    st.bar_chart(df.groupby("city").size())

st.subheader("Hourly Order Analysis")
if "hour" in df.columns:
    st.bar_chart(df.groupby("hour").size())

st.subheader("Data Preview")
st.dataframe(df.head(100), use_container_width=True)
