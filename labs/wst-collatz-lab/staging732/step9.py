import json
# Step-9 closed form for a1=1 non-descending prefixes: n9 = (19683*n0 + S9)/2^A9.
# Qualifying: odd n0<=100001, a1=1, n_j>=n0 for j=1..8. Group by first-8 word.
def traj(n0, steps=9):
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
    word, A9, S9, ns = traj(n0)
    if word[0] != 1: continue
    if any(ns[j] < n0 for j in range(8)): continue
    total += 1
    w8 = tuple(word[:8])
    if (19683*n0 + S9) != ns[8] * (1 << A9): fails += 1
    g = groups.setdefault(w8, {"S9": S9, "A8": None, "count": 0,
        "max_A9_nondesc": -1, "min_A9_desc": None})
    g["A8"] = sum(word[:8])
    if g["S9"] != S9: fails += 1
    g["count"] += 1
    if ns[8] >= n0:
        g["max_A9_nondesc"] = max(g["max_A9_nondesc"], A9)
    else:
        g["min_A9_desc"] = A9 if g["min_A9_desc"] is None else min(g["min_A9_desc"], A9)
out = {"qualifying": total, "closed_form_failures": fails, "words": {}}
for w, g in sorted(groups.items()):
    out["words"][str(w)] = g
print(json.dumps(out))
