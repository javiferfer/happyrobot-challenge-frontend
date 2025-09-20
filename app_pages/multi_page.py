import streamlit as st
from PIL import Image


class MultiPage:

    def __init__(self, app_name) -> None:
        self.pages = []
        self.app_name = app_name
        dentsu_logo = Image.open("./assets/happyrobot_logo_black.png")

        st.set_page_config(
            page_title=self.app_name,
            layout="wide",
            page_icon=dentsu_logo,
        )

    def app_page(self, title, func, *params) -> None:
        self.pages.append(
            {
                "title": title,
                "function": func,
                "params": params,
            }
        )

    def page_run(self):
        st.logo(
            image="./assets/happyrobot_logo_gray.png",
            icon_image="./assets/happyrobot_logo_gray.png",
        )

        page = st.sidebar.selectbox(
            "Select Page...",
            self.pages,
            format_func=lambda page: page["title"],
        )

        page["function"](*page["params"])
