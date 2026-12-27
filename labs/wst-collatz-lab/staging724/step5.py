import json
# Run 724 step-5 closed form: starts <=100001 with NO descent in steps 1..4.
# Closed form n_5=(243*n0+S_5)/2^{A_5}, S_{j+1}=3*S_j+2^{A_j}. Per first-4 word:
# S_5, A_4, descent-by-a5, and whether a uniform A_5 threshold separates descent.
def steps(n0, k):
    n, out = n0, []
    for _ in range(k):
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        out.append(v); n = m
    return out, n
stats = {}
cf_fail = 0; total = 0
global_maxA5_nondesc = -1; global_minA5_desc = None
for n0 in range(3, 100002, 2):
    a4, _ = steps(n0, 4)
    n, ok = n0, True
    for v in a4:
        n = (3*n+1)//(1 << v)
        if n < n0: ok = False; break
    if not ok: continue
    a5l, n5 = steps(n0, 5)
    A, S = 0, 0
    for v in a5l:
        S = 3*S + (1 << A); A += v
    if (243*n0 + S) != n5 * (1 << A): cf_fail += 1
    total += 1
    desc = n5 < n0
    if desc:
        if global_minA5_desc is None or A < global_minA5_desc: global_minA5_desc = A
    else:
        if A > global_maxA5_nondesc: global_maxA5_nondesc = A
    w = tuple(a4)
    d = stats.setdefault(w, {"S5": S, "A4": A - a5l[4], "count": 0, "desc_by_a5": {}, "maxA5_nondesc": -1, "minA5_desc": None})
    d["count"] += 1
    e = d["desc_by_a5"].setdefault(str(a5l[4]), [0, 0]); e[1] += 1
    if desc:
        e[0] += 1
        if d["minA5_desc"] is None or A < d["minA5_desc"]: d["minA5_desc"] = A
    else:
        if A > d["maxA5_nondesc"]: d["maxA5_nondesc"] = A
out = {"total_qualifying": total, "closed_form_failures": cf_fail,
       "global_max_A5_nondescending": global_maxA5_nondesc, "global_min_A5_descending": global_minA5_desc,
       "uniform_A5_threshold_separates": (global_minA5_desc is not None and global_minA5_desc == global_maxA5_nondesc + 1),
       "words": {}}
for w, d in stats.items():
    out["words"][str(w)] = {"S5": d["S5"], "A4": d["A4"], "count": d["count"],
                            "max_A5_nondescending": d["maxA5_nondesc"], "min_A5_descending": d["minA5_desc"],
                            "desc_by_a5": d["desc_by_a5"]}
print(json.dumps(out))
