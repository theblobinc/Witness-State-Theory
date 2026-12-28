#!/usr/bin/env python3
"""Compact status summary of all step receipts + STATE head/tail."""
import json, os
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
for n in list(range(11, 27)) + ["11b"]:
    p = f"{LAB}/results/step{n}_receipt.json"
    if not os.path.exists(p):
        print(n, "NO_RECEIPT"); continue
    d = json.load(open(p))
    parts = []
    for k, v in d.items():
        if "status" in k or k.endswith("_rc") or "sorry" in k:
            parts.append(f"{k}={v}")
        elif isinstance(v, dict) and "pass" in v:
            parts.append(f"{k}={v['pass']}P/{v.get('fail')}F")
    print(n, " ".join(parts)[:420])
st = open(f"{LAB}/STATE.md").read()
print("STATE_REVS", [l for l in st.splitlines() if l.startswith("## Rev")][-8:])
print("STATE_BYTES", len(st))
