import streamlit as st

from src.styling import st_layout_style, visualizations_style


def load_detail_body():
    """Load detail"""

    st_layout_style()

    with st.container():
        visualizations_style()

        st.header("📋 Load detail")
