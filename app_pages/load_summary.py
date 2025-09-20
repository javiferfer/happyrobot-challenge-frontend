import streamlit as st

from src.styling import st_layout_style, visualizations_style


def load_summary_body():
    """Load summary"""

    st_layout_style()

    with st.container():
        visualizations_style()

        st.header("📋 Load summary")
