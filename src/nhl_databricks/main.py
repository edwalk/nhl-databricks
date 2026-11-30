import requests
import logging
import sys
from pathlib import Path
import pyarrow as pa
import pyarrow.parquet as pq
from nhl_databricks.api import make_session, call_nhl_api

log = logging.getLogger(__name__)
URL = "https://api-web.nhle.com/v1/score/2026-11-28"

def main():
    out = Path("parquet/test/games.parquet")
    out.parent.mkdir(parents=True, exist_ok=True) 

    try:
        with make_session() as s:

            response = call_nhl_api(s, URL)
            data = response.json()
            table = pa.Table.from_pylist([data])

            pq.write_table(table, "parquet/test/games.parquet")
    except requests.exceptions.RequestException:
        log.exception(f"NHL API call failed {response.status_code}")
        sys.exit(1)

if __name__ == "__main__":
    main()
