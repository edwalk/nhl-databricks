import argparse
import requests
import logging
import sys
from datetime import datetime, timezone
from pathlib import Path
import pyarrow as pa
import pyarrow.parquet as pq
from nhl_databricks.api import make_session, call_nhl_api
from nhl_databricks.dates import parse_datetime, find_last_two_days, parse_date_list

log = logging.getLogger(__name__)

URL_base = "https://api-web.nhle.com/v1/score/"


def get_days() -> list[str]:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--dates",
        default="",
        help="Comma-separated YYYY-MM-DD dates. Empty = default last two days.",
    )
    args = parser.parse_args()

    try:
        days = parse_date_list(args.dates)
    except ValueError as e:
        log.error("Invalid --dates: %s", e)
        sys.exit(2)

    if not days:
        days = [parse_datetime(d) for d in find_last_two_days()]
    return days


def main():
    logging.basicConfig(level=logging.INFO)

    days = get_days()
    out_dir = Path("parquet/output")
    out_dir.mkdir(parents=True, exist_ok=True)

    log.info("Fetching scores for dates: %s", days)

    try:
        with make_session() as s:
            for day in days:
                url = f"{URL_base}{day}"
                # out = Path("parquet/test/games.parquet")
                out = out_dir / f"{day}_scores.parquet"

                response = call_nhl_api(s, url)
                data = response.json()
                if not data.get("games"):
                    # An empty list has no element type, so parquet would store it as
                    # INT32 and clash with real game data. Leave the column out instead.
                    data.pop("games", None)
                table = pa.Table.from_pylist([data])

                ingestion_ts = datetime.now(timezone.utc)
                ingestion_col = pa.array(
                    [ingestion_ts] * table.num_rows,
                    type=pa.timestamp("us", tz="UTC"),
                )
                table = table.append_column("ingestion_timestamp", ingestion_col)

                pq.write_table(table, out)

    except requests.exceptions.RequestException as e:
        status = e.response.status_code if e.response is not None else "no response"
        log.exception(f"NHL API call failed: {status}")
        sys.exit(1)

if __name__ == "__main__":
    main()
