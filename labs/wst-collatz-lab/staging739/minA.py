import json, math
from fractions import Fraction
# Minimal-A candidate lemma test: for each k* in 10..40 over stabilized classes
# (odd n0<=1e6, R_g=n0 i.e. n0<2D), is the per-k* argmin of R_g/U_Q (U_Q rational)
# always attained at a class whose A equals the minimal feasible A_min(k*)=floor(k* log2 3)+1?
# Also report: class min A, argmin A, whether argmin A == class min A, min excess.
LOG = math.log2(3)
def traj_word(n0, cap=300):
    n, A, S, word = n0, 0, 0, []
    for k in range(1, cap+1):
        S = 3*S + (1 << A)
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v; word.append(v)
        if (1 << A) > 3**k:
            return k, word, A, S, n
    return None, word, A, S, n
per = {}
for n0 in range(3, 1000002, 2):
    k, word, A, S, nk = traj_word(n0)
    if k is None or k < 10 or k > 40: continue
    D = 1 << A; P = 3**k
    if n0 >= 2*D: continue
    U = Fraction(S, D-P)
    r = ((D - S) * pow(P, -1, 2*D)) % (2*D)
    if r == 0: r = 2*D
    if r != n0: continue
    ratio = Fraction(r)/U
    pk = per.setdefault(k, {"count":0,"min_ratio":None,"argmin":None,"class_min_A":None,"min_ratio_at_minA":None})
    pk["count"] += 1
    if pk["class_min_A"] is None or A < pk["class_min_A"]: pk["class_min_A"] = A
    if pk["min_ratio"] is None or ratio < pk["min_ratio"]:
        pk["min_ratio"] = ratio; pk["argmin"] = (n0, r, A, word)
    amin = math.floor(k*LOG)+1
    if A == amin:
        if pk["min_ratio_at_minA"] is None or ratio < pk["min_ratio_at_minA"]:
            pk["min_ratio_at_minA"] = ratio
out = {}
holds = 0; total_k = 0; exceptions = []
for k in sorted(per):
    pk = per[k]; amin = math.floor(k*LOG)+1
    argA = pk["argmin"][2]
    is_min = (argA == pk["class_min_A"]); is_floor = (argA == amin)
    same = (pk["min_ratio_at_minA"] == pk["min_ratio"])
    total_k += 1
    if is_min and is_floor and same: holds += 1
    else: exceptions.append(k)
    out[str(k)] = {"count": pk["count"], "min_ratio": str(pk["min_ratio"]), "min_ratio_float": float(pk["min_ratio"]),
                   "argmin_n0_Rg_A": pk["argmin"][:3], "argmin_word": pk["argmin"][3],
                   "class_min_A": pk["class_min_A"], "floor_min_A": amin,
                   "argmin_A_is_class_min": is_min, "argmin_A_is_floor_min": is_floor,
                   "min_ratio_attained_at_minA": same,
                   "min_ratio_at_minA": (str(pk["min_ratio_at_minA"]) if pk["min_ratio_at_minA"] is not None else None)}
print(json.dumps({"per_kstar": out, "kstar_tested": total_k, "lemma_holds_count": holds, "exception_kstars": exceptions}))
