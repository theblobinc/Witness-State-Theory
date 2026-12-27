import json
d=json.load(open("/datastore2/xavi-wg/math/wst-collatz-lab/data/admiss_002_summary.json"))
print(json.dumps({k:d[k] for k in ("realizability_failures","realizability_failure_count","adm_failure_count","negative_failure_count")},indent=1)[:2600])
