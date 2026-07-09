import streamlit as st
import pandas as pd
import joblib

# ---------------- PAGE CONFIG ----------------
st.set_page_config(
    page_title="Online Retail Customer Purchase Prediction",
    page_icon="🛒",
    layout="centered"
)

# ---------------- LOAD MODEL ----------------
model = joblib.load("customer_purchase_prediction_model.pkl")
scaler = joblib.load("scaler.pkl")

# ---------------- TITLE ----------------
st.title("🛒 Online Retail Customer Purchase Prediction")

st.write(
    """
This application predicts whether a customer is **likely to make a future purchase**
based on their **RFM (Recency, Frequency, Monetary)** values.
"""
)

st.markdown("---")

# ---------------- USER INPUT ----------------

recency = st.number_input(
    "Recency (Days since last purchase)",
    min_value=0,
    value=30
)

frequency = st.number_input(
    "Frequency (Number of purchases)",
    min_value=1,
    value=5
)

monetary = st.number_input(
    "Monetary (Total Amount Spent)",
    min_value=0.0,
    value=1000.0,
    step=10.0
)

st.markdown("---")

# ---------------- PREDICT ----------------

if st.button("🔍 Predict Purchase"):

    # Create dataframe
    input_df = pd.DataFrame({
        "Recency": [recency],
        "Frequency": [frequency],
        "Monetary": [monetary]
    })

    # Scale
    input_scaled = scaler.transform(input_df)

    # Prediction
    prediction = model.predict(input_scaled)[0]

    # Probability
    probability = model.predict_proba(input_scaled)[0][1]

    st.subheader("Prediction Result")

    if prediction == 1:
        st.success("✅ Customer is likely to make a future purchase.")
    else:
        st.error("❌ Customer is unlikely to make a future purchase.")

    st.subheader("Prediction Probability")

    st.progress(float(probability))

    st.write(f"**Likelihood of Purchase:** {probability:.2%}")

    st.markdown("---")

    st.write("### Customer Summary")

    st.write(f"**Recency:** {recency} days")
    st.write(f"**Frequency:** {frequency}")
    st.write(f"**Monetary Value:** {monetary:.2f}")

st.markdown("---")

st.caption(
    "Developed using Logistic Regression, Scikit-learn, Streamlit, and the Online Retail Dataset."
)