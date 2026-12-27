import json
# Run 723 step-4 closed form: for first-3 words in {(1,1,1),(1,1,2),(1,2,1)},
# S_{j+1} = 3*S_j + 2^{A_j}, S_0 = 0 (typed initial condition), n_4 = (81*n0 + S_4)/2^{A_4}.
# Verify closed form on every qualifying start and the exact descent threshold per word.
WORDS = {(1,1,1), (1,1,2), (1,2,1)}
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
for n0 in range(3, 100002, 2):
    a, _ = steps(n0, 3)
    if tuple(a) not in WORDS: continue
    # no descent in steps 1..3
    n, ok = n0, True
    for v in a:
        n = (3*n+1)//(1 << v)
        if n < n0: ok = False; break
    if not ok: continue
    a4, n4 = steps(n, 1)[0][0], None
    a4l, n4 = steps(n0, 4)
    assert a4l[3] == a4
    A, S = 0, 0
    for v in a4l:
        S = 3*S + (1 << A); A += v
    if (81*n0 + S) != n4 * (1 << A): cf_fail += 1
    total += 1
    w = tuple(a)
    d = stats.setdefault(w, {"S4": S, "A3": A - a4, "count": 0, "desc_by_a4": {}, "thr_ok": True})
    d["count"] += 1
    key = str(a4)
    e = d["desc_by_a4"].setdefault(key, [0, 0])
    e[1] += 1
    if n4 < n0: e[0] += 1
    # unified threshold claim: descent at step 4 iff A_4 >= 7
    if (n4 < n0) != (A >= 7): d["thr_ok"] = False
out = {"total_qualifying": total, "closed_form_failures": cf_fail, "words": {}}
for w, d in stats.items():
    thr = sorted(int(k) for k, v in d["desc_by_a4"].items() if v[0] == v[1] and v[1] > 0)
    out["words"][str(w)] = {"S4": d["S4"], "A3": d["A3"], "count": d["count"],
                            "min_a4_with_full_descent": thr[0] if thr else None,
                            "unified_A4_ge_7_threshold_holds": d["thr_ok"],
                            "desc_by_a4": d["desc_by_a4"]}
print(json.dumps(out))
