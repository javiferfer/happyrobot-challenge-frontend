import streamlit as st


def st_layout_style():
    st.markdown(
        """
            <style>
            .block-container
            {
                padding-top: 2rem;
                padding-bottom: 2rem;
                margin-top: -5rem;
                padding-right: 1rem;
                padding-left: 1rem;
            }
            </style>
        """,
        unsafe_allow_html=True,
    )


def visualizations_style():
    st.markdown("#")
    st.markdown(
        """
            <style>
                div[data-testid='stVerticalBlock']:
                {
                    padding-top: 5rem;
                    margin-top: 5rem;
                }
            </style>
        """,
        unsafe_allow_html=True,
    )
