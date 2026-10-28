
import streamlit as st
import pandas as pd
import joblib

st.set_page_config(
    page_title="Review Score Predictor",
    page_icon="⭐",
    layout="centered"
)

from auth_utils import require_login
require_login()

# Load saved files only after authentication
from pathlib import Path
MODEL_DIR = Path(__file__).resolve().parent.parent
model = joblib.load(MODEL_DIR / "logistic_model_smote.pkl")
scaler = joblib.load(MODEL_DIR / "scaler.pkl")
selector = joblib.load(MODEL_DIR / "feature_selector.pkl")

st.title("⭐ Customer Review Score Predictor")
st.write(
    "Enter the order details below to predict the customer's review score."
)

st.info(
    "The model predicts a customer review score from 1 to 5 "
    "using the 10 selected features."
)

# Selected features in the exact training order
selected_features = [
    "total_items",
    "total_fright",
    "total_payment",
    "unique_product_categories",
    "delivery_days",
    "late_delivery_days",
    "unique_sellers",
    "unique_seller_states",
    "customer_state_RJ",
    "customer_state_SP"
]

with st.form("prediction_form"):

    st.subheader("Order Details")

    total_items = st.number_input(
        "Total Items",
        min_value=1,
        value=1,
        step=1
    )

    total_fright = st.number_input(
        "Total Freight",
        min_value=0.0,
        value=10.0,
        step=1.0
    )

    total_payment = st.number_input(
        "Total Payment",
        min_value=0.0,
        value=100.0,
        step=10.0
    )

    unique_product_categories = st.number_input(
        "Unique Product Categories",
        min_value=1,
        value=1,
        step=1
    )

    delivery_days = st.number_input(
        "Delivery Days",
        min_value=0,
        value=12,
        step=1
    )

    late_delivery_days = st.number_input(
        "Late Delivery Days",
        min_value=-15,
        value=0,
        step=1
    )

    unique_sellers = st.number_input(
        "Unique Sellers",
        min_value=1,
        value=1,
        step=1
    )

    unique_seller_states = st.number_input(
        "Unique Seller States",
        min_value=1,
        value=1,
        step=1
    )

    customer_state = st.selectbox(
        "Customer State",
        ["Other", "RJ", "SP"]
    )

    # Convert the state into the two dummy features
    customer_state_RJ = 1 if customer_state == "RJ" else 0
    customer_state_SP = 1 if customer_state == "SP" else 0

    submitted = st.form_submit_button(
        "Predict Review Score",
        use_container_width=True
    )

if submitted:

    # Create input in the exact feature order
    input_data = pd.DataFrame(
        [[
            total_items,
            total_fright,
            total_payment,
            unique_product_categories,
            delivery_days,
            late_delivery_days,
            unique_sellers,
            unique_seller_states,
            customer_state_RJ,
            customer_state_SP
        ]],
        columns=selected_features
    )

    try:
        # Scale using the original 39-feature scaler,
        # then select the same 10 features used during training.
        original_features = list(scaler.feature_names_in_)

        full_input = pd.DataFrame(
            0,
            index=[0],
            columns=original_features
        )

        for feature in selected_features:
            if feature not in full_input.columns:
                raise ValueError(
                    f"Feature '{feature}' is missing from the scaler."
                )

            full_input.loc[0, feature] = input_data.loc[0, feature]

        scaled_input = scaler.transform(full_input)

        scaled_df = pd.DataFrame(
            scaled_input,
            columns=original_features
        )

        selected_input = selector.transform(scaled_df)

        prediction = model.predict(selected_input)[0]

        st.success("Prediction completed!")

        st.subheader("Predicted Customer Review Score")

        st.metric(
            label="Review Score",
            value=f"⭐ {prediction} / 5"
        )

        if prediction >= 4:
            st.write("The model predicts a positive customer review.")
        elif prediction == 3:
            st.write("The model predicts a neutral customer review.")
        else:
            st.write("The model predicts a negative customer review.")

    except Exception as e:
        st.error(f"Prediction error: {e}")
        st.warning(
            "Check that the model, scaler, and feature selector "
            "were saved from the same training run."
        )
