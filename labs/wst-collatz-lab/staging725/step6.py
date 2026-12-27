import json
# Step-6 closed form for a1=1 non-descending prefixes: n6 = (729*n0 + S6)/2^A6.
# Qualifying: odd n0<=100001, a1=1, n_j>=n0 for j=1..5. Group by first-5 word.
def traj(n0, steps=6):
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
    word, A6, S6, ns = traj(n0)
    if word[0] != 1: continue
    if any(ns[j] < n0 for j in range(5)): continue
    total += 1
    w5 = tuple(word[:5])
    if (729*n0 + S6) != ns[5] * (1 << A6): fails += 1
    g = groups.setdefault(w5, {"S6": S6, "A5": None, "count": 0,
        "max_A6_nondesc": -1, "min_A6_desc": None})
    # A5 from word
    g["A5"] = sum(word[:5])
    if g["S6"] != S6: fails += 1
    g["count"] += 1
    if ns[5] >= n0:
        g["max_A6_nondesc"] = max(g["max_A6_nondesc"], A6)
    else:
        g["min_A6_desc"] = A6 if g["min_A6_desc"] is None else min(g["min_A6_desc"], A6)
out = {"qualifying": total, "closed_form_failures": fails, "words": {}}
for w, g in sorted(groups.items()):
    out["words"][str(w)] = g
print(json.dumps(out))
