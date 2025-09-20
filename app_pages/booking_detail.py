import streamlit as st

from src.styling import st_layout_style, visualizations_style


def booking_detail_body():
    """Booking detail"""

    st_layout_style()

    with st.container():
        visualizations_style()

        st.header("📋 Booking detail")
