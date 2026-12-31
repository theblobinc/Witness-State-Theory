#!/usr/bin/env python3
"""W6 independent witness recheck: reads a band CSV (n,m,e,o per line),
recomputes the first m Collatz iterates of n by a separate code path
(parity list first, counts second), and verifies e, o and the exact
inequality 3001^o < 2^e * 1000^o for every row."""
import sys, json, hashlib
csv_path, out_json = sys.argv[1], sys.argv[2]
bad = []
total = 0
for line in open(csv_path):
    line = line.strip()
    if not line:
        continue
    total += 1
    n, m, e, o = (int(v) for v in line.split(","))
    x = n
    par = []
    for _ in range(m):
        par.append(x & 1)
        x = (x // 2) if x % 2 == 0 else 3 * x + 1
    e2 = par.count(0); o2 = par.count(1)
    ok = (e2 == e and o2 == o and pow(3001, o) < (1 << e) * pow(1000, o)
          and n % 32 in (7, 15, 27, 31) and n % 3 != 2 and 1000 <= n)
    if not ok:
        bad.append({"n": n, "m": m, "e": e, "o": o, "e2": e2, "o2": o2})
res = {"csv": csv_path, "rows": total, "bad": bad,
       "csv_sha256": hashlib.sha256(open(csv_path, 'rb').read()).hexdigest(),
       "verdict": "ALL-VERIFIED" if not bad else "MISMATCH"}
with open(out_json, "w") as fh:
    json.dump(res, fh, indent=1, sort_keys=True)
print(json.dumps({"rows": total, "bad": len(bad), "verdict": res["verdict"],
                  "csv_sha256": res["csv_sha256"]}))
