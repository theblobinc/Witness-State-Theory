import json
# Step-11: a1=1, n_j>=n0 for j=1..10; group by first-10 word; summary only.
def traj(n0, steps=11):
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
P11 = 3**11
for n0 in range(1, 100002, 2):
    word, A11, S11, ns = traj(n0)
    if word[0] != 1: continue
    if any(ns[j] < n0 for j in range(10)): continue
    total += 1
    w10 = tuple(word[:10])
    if (P11*n0 + S11) != ns[10] * (1 << A11): fails += 1
    g = groups.setdefault(w10, {"S11": S11, "count": 0, "max_A11_nondesc": -1, "min_A11_desc": None})
    if g["S11"] != S11: fails += 1
    g["count"] += 1
    if ns[10] >= n0:
        g["max_A11_nondesc"] = max(g["max_A11_nondesc"], A11)
    else:
        g["min_A11_desc"] = A11 if g["min_A11_desc"] is None else min(g["min_A11_desc"], A11)
nonuniform = []
global_max_nd = -1; global_min_d = None
for w, g in sorted(groups.items()):
    global_max_nd = max(global_max_nd, g["max_A11_nondesc"])
    if g["min_A11_desc"] is not None:
        global_min_d = g["min_A11_desc"] if global_min_d is None else min(global_min_d, g["min_A11_desc"])
    if g["min_A11_desc"] is not None and g["min_A11_desc"] != g["max_A11_nondesc"] + 1:
        nonuniform.append((str(w), g))
print(json.dumps({"qualifying": total, "closed_form_failures": fails, "word_count": len(groups),
                  "global_max_A11_nondesc": global_max_nd, "global_min_A11_desc": global_min_d,
                  "nonuniform_words": nonuniform[:20], "nonuniform_count": len(nonuniform)}))
