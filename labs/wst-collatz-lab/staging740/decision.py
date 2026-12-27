import json, math
from fractions import Fraction
# Amin vs Amin+1 decision analysis (run 740): for each k* in 10..40 over stabilized
# classes (odd n0<=1e6, R_g=n0 verified), bucket classes by A in {Amin, Amin+1}
# (Amin=floor(k* log2 3)+1). Per bucket report: count, best-ratio class (n0, word, S,
# U_Q float, ratio float, S/D, gap (D-P)/P, a1, last a_k), min-U class, min-(S/D) class.
# Also global argmin and which bucket wins. Ratios typed U_Q (rational) throughout.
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
def clsrec(n0, word, A, S, ratio, U):
    D = 1 << A; P = 3**len(word)
    return {"n0": n0, "word": word, "A": A, "S": S, "U_float": float(U),
            "ratio_float": float(ratio), "S_over_D": S / D, "gap_DminusP_over_P": (D - P) / P,
            "a1": word[0], "a_last": word[-1]}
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
    amin = math.floor(k*LOG)+1
    if A not in (amin, amin+1): continue
    pk = per.setdefault(k, {"buckets": {}, "argmin": None, "argmin_ratio": None})
    b = pk["buckets"].setdefault(A, {"count": 0, "best_ratio": None, "best": None,
                                     "min_U": None, "min_U_cls": None, "min_SD": None, "min_SD_cls": None})
    b["count"] += 1
    rec = clsrec(n0, word, A, S, ratio, U)
    if b["best_ratio"] is None or ratio < b["best_ratio"]:
        b["best_ratio"] = ratio; b["best"] = rec
    if b["min_U"] is None or U < b["min_U"]:
        b["min_U"] = U; b["min_U_cls"] = rec
    sd = Fraction(S, D)
    if b["min_SD"] is None or sd < b["min_SD"]:
        b["min_SD"] = sd; b["min_SD_cls"] = rec
    if pk["argmin_ratio"] is None or ratio < pk["argmin_ratio"]:
        pk["argmin_ratio"] = ratio; pk["argmin"] = rec
out = {}
for k in sorted(per):
    pk = per[k]; amin = math.floor(k*LOG)+1
    bs = {}
    for A, b in sorted(pk["buckets"].items()):
        bs[str(A)] = {"count": b["count"], "best_ratio_float": float(b["best_ratio"]),
                      "best": b["best"], "min_U_float": float(b["min_U"]), "min_U_n0": b["min_U_cls"]["n0"],
                      "min_S_over_D": float(b["min_SD"]), "min_SD_n0": b["min_SD_cls"]["n0"]}
    winner = "Amin" if pk["argmin"]["A"] == amin else "Amin+1"
    out[str(k)] = {"Amin": amin, "buckets": bs, "argmin_A": pk["argmin"]["A"],
                   "argmin_n0": pk["argmin"]["n0"], "winner": winner}
winners = {k: v["winner"] for k, v in out.items()}
print(json.dumps({"per_kstar": out, "winners": winners}))
