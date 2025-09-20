from app_pages.booking_detail import booking_detail_body
from app_pages.booking_summary import booking_summary_body
from app_pages.load_detail import load_detail_body
from app_pages.load_summary import load_summary_body
from app_pages.multi_page import MultiPage


def main():

    app = MultiPage(app_name="Carrier Load Sales Automation")

    app.app_page(
        "Loads Summary",
        load_summary_body,
    )

    app.app_page(
        "Load Detail",
        load_detail_body,
    )

    app.app_page(
        "Booking Summary",
        booking_summary_body,
    )

    app.app_page(
        "Booking Detail",
        booking_detail_body,
    )

    app.page_run()


if __name__ == "__main__":
    main()
