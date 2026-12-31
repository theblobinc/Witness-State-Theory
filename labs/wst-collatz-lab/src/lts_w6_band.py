#!/usr/bin/env python3
"""W6 band verifier: for each hard-class n in [lo,hi) (n%32 in {7,15,27,31},
n%3 != 2), find the first prefix length m whose step counts (e even, o odd)
satisfy Twalways's R2.H2 ratio 3001^o < 2^e * 1000^o, verified in exact
integer arithmetic. Float tracking only locates candidates; the recorded
witness is always the exact check."""
import sys, json, hashlib, math
lo, hi, out_csv, out_json = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], sys.argv[4]
HARD32 = (7, 15, 27, 31)
DLN = math.log(3001.0) - math.log(1000.0)  # per odd step decrement of f
LN2 = math.log(2.0)
CAP = 20000
rows = []
count = 0; failures = []; max_m = 0; max_o = 0
min_margin = None; argmin = None
for n in range(lo, hi):
    if n % 32 not in HARD32 or n % 3 == 2:
        continue
    count += 1
    x = n; e = 0; o = 0; m = 0; f = 0.0; found = None; recheck_at = 1e-9
    while m <= CAP:
        if x % 2 == 0:
            x //= 2; e += 1; f += LN2
        else:
            x = 3 * x + 1; o += 1; f -= DLN
        m += 1
        if f > recheck_at:
            if pow(3001, o) < (1 << e) * pow(1000, o):
                found = (m, e, o); break
            recheck_at = f + 0.01  # exact margin was <= 0; do not recheck until f grows
    if found is None:
        failures.append(n)
        continue
    m, e, o = found
    margin = e * LN2 - o * DLN
    if min_margin is None or margin < min_margin:
        min_margin = margin; argmin = n
    max_m = max(max_m, m); max_o = max(max_o, o)
    rows.append(f"{n},{m},{e},{o}")
blob = "\n".join(rows) + ("\n" if rows else "")
with open(out_csv, "w") as fh:
    fh.write(blob)
summary = {
    "lo": lo, "hi": hi, "hard_count": count, "discharged": len(rows),
    "failures": failures, "max_m": max_m, "max_o": max_o,
    "min_float_margin": min_margin, "argmin_n": argmin,
    "csv_sha256": hashlib.sha256(blob.encode()).hexdigest(),
    "script_sha256": hashlib.sha256(open(__file__, 'rb').read()).hexdigest(),
}
with open(out_json, "w") as fh:
    json.dump(summary, fh, indent=1, sort_keys=True)
print(json.dumps(summary, sort_keys=True))
