import json
# Step-10 closed form for a1=1 non-descending prefixes: n10 = (59049*n0 + S10)/2^A10.
# Qualifying: odd n0<=100001, a1=1, n_j>=n0 for j=1..9. Group by first-9 word.
def traj(n0, steps=10):
    n, A, S, word = n0, 0, 0, []
    ns = []
    for j in range(steps):
        S = 3*S + (1 << A)
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v; word.append(v); ns.append(n)
    return word, A, S, ns
groups = {}
fails = 0; total = 0
for n0 in range(1, 100002, 2):
    word, A10, S10, ns = traj(n0)
    if word[0] != 1: continue
    if any(ns[j] < n0 for j in range(9)): continue
    total += 1
    w9 = tuple(word[:9])
    if (59049*n0 + S10) != ns[9] * (1 << A10): fails += 1
    g = groups.setdefault(w9, {"S10": S10, "A9": None, "count": 0,
        "max_A10_nondesc": -1, "min_A10_desc": None})
    g["A9"] = sum(word[:9])
    if g["S10"] != S10: fails += 1
    g["count"] += 1
    if ns[9] >= n0:
        g["max_A10_nondesc"] = max(g["max_A10_nondesc"], A10)
    else:
        g["min_A10_desc"] = A10 if g["min_A10_desc"] is None else min(g["min_A10_desc"], A10)
out = {"qualifying": total, "closed_form_failures": fails, "words": {}}
for w, g in sorted(groups.items()):
    out["words"][str(w)] = g
print(json.dumps(out))
