import json
def traj(n0, steps=21):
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
P21 = 3**21
for n0 in range(1, 100002, 2):
    word, A21, S21, ns = traj(n0)
    if word[0] != 1: continue
    if any(ns[j] < n0 for j in range(20)): continue
    total += 1
    w = tuple(word[:20])
    if (P21*n0 + S21) != ns[20] * (1 << A21): fails += 1
    g = groups.setdefault(w, {"S21": S21, "count": 0, "max_A21_nondesc": -1, "min_A21_desc": None})
    if g["S21"] != S21: fails += 1
    g["count"] += 1
    if ns[20] >= n0:
        g["max_A21_nondesc"] = max(g["max_A21_nondesc"], A21)
    else:
        g["min_A21_desc"] = A21 if g["min_A21_desc"] is None else min(g["min_A21_desc"], A21)
nonuniform = []
global_max_nd = -1; global_min_d = None
for w, g in sorted(groups.items()):
    global_max_nd = max(global_max_nd, g["max_A21_nondesc"])
    if g["min_A21_desc"] is not None:
        global_min_d = g["min_A21_desc"] if global_min_d is None else min(global_min_d, g["min_A21_desc"])
    if g["min_A21_desc"] is not None and g["min_A21_desc"] != g["max_A21_nondesc"] + 1:
        nonuniform.append((str(w), g))
print(json.dumps({"qualifying": total, "closed_form_failures": fails, "word_count": len(groups),
                  "global_max_A21_nondesc": global_max_nd, "global_min_A21_desc": global_min_d,
                  "nonuniform_words_sample": nonuniform[:10], "nonuniform_count": len(nonuniform)}))
