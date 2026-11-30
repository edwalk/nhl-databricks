from datetime import datetime, timedelta

def find_yesterday():
    today = datetime.now()
    yesterday = today - timedelta(days=1)
    return yesterday;


def parse_datetime(date):
    return datetime.strftime(date, "%Y-%m-%d")

