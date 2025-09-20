import streamlit as st

from src.styling import st_layout_style, visualizations_style


def booking_summary_body():
    """Booking summary"""

    st_layout_style()

    with st.container():
        visualizations_style()

        st.header("📋 Booking summary")
