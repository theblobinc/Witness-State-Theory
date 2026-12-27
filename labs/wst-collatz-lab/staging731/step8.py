import json
# Step-8 closed form for a1=1 non-descending prefixes: n8 = (6561*n0 + S8)/2^A8.
# Qualifying: odd n0<=100001, a1=1, n_j>=n0 for j=1..7. Group by first-7 word.
def traj(n0, steps=8):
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
    word, A8, S8, ns = traj(n0)
    if word[0] != 1: continue
    if any(ns[j] < n0 for j in range(7)): continue
    total += 1
    w7 = tuple(word[:7])
    if (6561*n0 + S8) != ns[7] * (1 << A8): fails += 1
    g = groups.setdefault(w7, {"S8": S8, "A7": None, "count": 0,
        "max_A8_nondesc": -1, "min_A8_desc": None})
    g["A7"] = sum(word[:7])
    if g["S8"] != S8: fails += 1
    g["count"] += 1
    if ns[7] >= n0:
        g["max_A8_nondesc"] = max(g["max_A8_nondesc"], A8)
    else:
        g["min_A8_desc"] = A8 if g["min_A8_desc"] is None else min(g["min_A8_desc"], A8)
out = {"qualifying": total, "closed_form_failures": fails, "words": {}}
for w, g in sorted(groups.items()):
    out["words"][str(w)] = g
print(json.dumps(out))
