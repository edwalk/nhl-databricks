from datetime import datetime, timedelta, timezone

MAX_DATES = 31


def find_last_two_days():
    today = datetime.now(timezone.utc)
    yesterday = today - timedelta(days=1)
    day_before = today - timedelta(days=2)
    return yesterday, day_before


def parse_datetime(date):
    return datetime.strftime(date, "%Y-%m-%d")


def parse_date_list(raw: str) -> list[str]:
    """Parse 'YYYY-MM-DD,...' into sorted, unique, zero-padded date strings. Empty input -> []."""
    today = datetime.now(timezone.utc).date()
    dates = set()
    for item in raw.split(","):
        item = item.strip()
        if not item:
            continue
        # strptime raises ValueError for bad format or impossible dates (e.g. 2026-13-45)
        day = datetime.strptime(item, "%Y-%m-%d").date()
        if day > today:
            raise ValueError(f"Date {item} is in the future (UTC today is {today})")
        dates.add(day.isoformat())  # normalises e.g. 2026-1-5 to 2026-01-05

    if len(dates) > MAX_DATES:
        raise ValueError(f"Too many dates: {len(dates)} given, maximum is {MAX_DATES}")
    return sorted(dates)
