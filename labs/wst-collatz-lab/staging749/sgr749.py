import json
from fractions import Fraction
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
rep = json.load(open(LAB + "/staging741/extract741b.json"))
rows = rep["decision_rows"]

def traj(n0, k):
    n, A, S = n0, 0, 0
    for j in range(k):
        S = 3 * S + (1 << A)
        m = 3 * n + 1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v
    return A, S, n

def cls(n0, k):
    A, S, nk = traj(n0, k)
    P = 3 ** k; D = 1 << A
    assert (P * n0 + S) == nk * D
    UQ = Fraction(S, D - P)
    # Exact margin integer: M = n0*(D-P) - S. Then ratio-1 = M/S exactly,
    # and ratio > 1 (descent at crossing) iff M >= 1 (M is an integer).
    M = n0 * (D - P) - S
    return {"k": k, "A": A, "n0": n0, "P": P, "D": D, "S": S, "UQ": UQ, "M": M,
            "ratio": Fraction(n0, 1) / UQ, "gap": Fraction(D - P, P),
            "RgD": Fraction(n0, D), "SD": Fraction(S, D)}

def regime(c):
    if c["gap"] >= 1: return "LG"
    if c["RgD"] >= Fraction(1, 2): return "SGM"
    return "SGR"

allc, win = [], []
mism = 0; ident_fail = 0
for ks, r in sorted(rows.items(), key=lambda kv: int(kv[0])):
    k = int(ks)
    for bname in ("Amin", "Amin+1"):
        b = r.get(bname)
        if not b or b.get("best_n0") is None: continue
        c = cls(b["best_n0"], k)
        if abs(float(c["ratio"]) - b["best_ratio"]) > 1e-6 * max(1.0, b["best_ratio"]): mism += 1
        # verify exact identity ratio-1 == M/S
        if c["ratio"] - 1 != Fraction(c["M"], c["S"]): ident_fail += 1
        c["bucket"] = bname; c["reg"] = regime(c); c["winner"] = (bname == r["winner"])
        allc.append(c)
        if c["winner"]: win.append(c)

sgr_win = [c for c in win if c["reg"] == "SGR"]
sgr_all = [c for c in allc if c["reg"] == "SGR"]
def mstats(cs):
    if not cs: return {"n": 0}
    mn = min(cs, key=lambda c: c["M"])
    arg = min(cs, key=lambda c: c["ratio"])
    return {"n": len(cs), "min_M": mn["M"], "min_M_k": mn["k"], "min_M_bucket": mn["bucket"],
            "M_eq_1_count": sum(1 for c in cs if c["M"] == 1),
            "min_ratio": float(arg["ratio"]), "argmin_ratio_k": arg["k"],
            "argmin_ratio_M": arg["M"], "argmin_ratio_S": arg["S"],
            "min_(ratio-1)/gap": float(min((c["ratio"]-1)/c["gap"] for c in cs)),
            "bound_check_ratio_ge_1+1/S": all(c["ratio"] >= 1 + Fraction(1, c["S"]) for c in cs),
            "bound_check_(ratio-1)/gap_ge_P/(S*(D-P))_via_Mge1": all((c["ratio"]-1)/c["gap"] >= Fraction(c["P"], c["S"]*(c["D"]-c["P"])) for c in cs)}
res = {"mismatches": mism, "identity_failures_ratio_minus1_eq_M_over_S": ident_fail,
       "sgr_win": mstats(sgr_win), "sgr_all": mstats(sgr_all), "all_win": mstats(win),
       "note": "ratio-1 = M/S with M a positive integer is an exact algebraic identity given UQ=S/(D-P); M>=1 is equivalent to n0>UQ. The open analytic question is a lower bound on M or an upper bound on S/(D-P) in the SGR regime."}
open(LAB + "/staging749/sgr749.json", "w").write(json.dumps(res))
print(json.dumps(res, indent=1)[:3500])
