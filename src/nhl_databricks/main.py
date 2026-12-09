import requests
import logging
import sys
from datetime import datetime, timezone
from pathlib import Path
import pyarrow as pa
import pyarrow.parquet as pq
from nhl_databricks.api import make_session, call_nhl_api
from nhl_databricks.dates import parse_datetime, find_last_two_days

log = logging.getLogger(__name__)

URL_base = "https://api-web.nhle.com/v1/score/"

def main():

    days = find_last_two_days()
    out_dir = Path("parquet/output")
    out_dir.mkdir(parents=True, exist_ok=True)

    try:
        with make_session() as s:
            for day_dt in days:
                day = parse_datetime(day_dt)
                url = f"{URL_base}{day}"
                # out = Path("parquet/test/games.parquet")
                out = out_dir / f"{day}_scores.parquet"

                response = call_nhl_api(s, url)
                data = response.json()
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
