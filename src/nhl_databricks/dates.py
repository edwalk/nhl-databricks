from datetime import datetime, timedelta

def find_last_two_days():
    today = datetime.now()
    yesterday = today - timedelta(days=1)
    day_before = today - timedelta(days=2)
    return yesterday, day_before


def parse_datetime(date):
    return datetime.strftime(date, "%Y-%m-%d")

