import json
# Step-7 closed form for a1=1 non-descending prefixes: n7 = (2187*n0 + S7)/2^A7.
# Qualifying: odd n0<=100001, a1=1, n_j>=n0 for j=1..6. Group by first-6 word.
def traj(n0, steps=7):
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
    word, A7, S7, ns = traj(n0)
    if word[0] != 1: continue
    if any(ns[j] < n0 for j in range(6)): continue
    total += 1
    w6 = tuple(word[:6])
    if (2187*n0 + S7) != ns[6] * (1 << A7): fails += 1
    g = groups.setdefault(w6, {"S7": S7, "A6": None, "count": 0,
        "max_A7_nondesc": -1, "min_A7_desc": None})
    g["A6"] = sum(word[:6])
    if g["S7"] != S7: fails += 1
    g["count"] += 1
    if ns[6] >= n0:
        g["max_A7_nondesc"] = max(g["max_A7_nondesc"], A7)
    else:
        g["min_A7_desc"] = A7 if g["min_A7_desc"] is None else min(g["min_A7_desc"], A7)
out = {"qualifying": total, "closed_form_failures": fails, "words": {}}
for w, g in sorted(groups.items()):
    out["words"][str(w)] = g
print(json.dumps(out))
