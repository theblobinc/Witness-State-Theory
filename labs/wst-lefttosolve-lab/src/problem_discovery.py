"""Read-only Left to Solve catalogue client. External data is never executable."""
import json
import re
import time
from urllib.parse import urlencode, quote
from urllib.request import Request, build_opener, HTTPRedirectHandler

BASE = "https://lefttosolve.com"
ID = re.compile(r"[A-Za-z0-9][A-Za-z0-9_.-]{0,199}\Z", re.ASCII)
MAX_BODY = 2_000_000

def problem_id(value):
    if not isinstance(value, str) or not ID.fullmatch(value) or ".." in value:
        raise ValueError("invalid problem identifier")
    return value

class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, *args, **kwargs):
        raise ValueError("unexpected redirect from catalogue")

class Catalogue:
    def __init__(self, delay=3.0, opener=None):
        self.delay = max(3.0, delay)
        self.opener = opener or build_opener(NoRedirect())
        self.last = None

    def _get(self, path):
        if self.last is not None:
            time.sleep(max(0, self.delay - (time.monotonic() - self.last)))
        self.last = time.monotonic()
        req = Request(BASE + path, headers={"User-Agent": "WST-LeftToSolve/0.1 (read-only discovery)", "Accept": "application/json, text/plain"})
        with self.opener.open(req, timeout=20) as response:
            body = response.read(MAX_BODY + 1)
        if len(body) > MAX_BODY:
            raise ValueError("catalogue body too large")
        return body

    def search(self, query, kind="", limit=10):
        if not 1 <= limit <= 50 or kind not in ("", "known", "step", "open"):
            raise ValueError("invalid search filter")
        params = {"q":query, "limit":limit, "offset":0}
        if kind: params["kind"] = kind
        value = json.loads(self._get("/api/problems?" + urlencode(params)))
        if not isinstance(value,dict) or not isinstance(value.get("items"),list):
            raise ValueError("unexpected catalogue schema")
        rows = []
        for item in value["items"]:
            if not isinstance(item,dict): raise ValueError("invalid catalogue item")
            problem_id(item.get("id"))
            rows.append(item)
        return {"items":rows, "upstream":value.get("upstream"), "total":value.get("total")}

    def brief(self, identifier):
        return self._get("/p/" + quote(problem_id(identifier),safe="") + "/agent.txt")
