import requests
from requests.adapters import HTTPAdapter
from urllib3.util.retry import Retry

def make_session() -> requests.Session:
    """Build a session for API calls with retry settings and defined User-Agent"""
    s = requests.Session()
    s.headers.update({
        "User-Agent": "nhl-databricks (+https://github.com/edwalk/nhl-databricks)"
    })

    retry = Retry(
        total=4,
        backoff_factor=1,
        status_forcelist = [429, 500, 502, 503, 504],
        allowed_methods = ["GET"],
    )

    s.mount("https://", HTTPAdapter(max_retries = retry))

    return s


def call_nhl_api(s: requests.Session, url: str) -> requests.Response:
     response = s.get(url, timeout = 30)
     response.raise_for_status()
     return response