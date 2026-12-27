import json
from fractions import Fraction
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
rep = json.load(open(LAB + "/staging741/extract741b.json"))
rows = rep["decision_rows"]

# Two-regime dual-bound split (P2 redirect, run 745). Pre-registered regimes
# on the winner (argmin-ratio) class of each decision row k*=10..40:
#   LG  large-gap:        gap g=(D-P)/P >= 1   (D >= 2P; U_Q envelope small)
#   SGM small-gap/modulus: g < 1 and R_g >= D/2 (realizer at modulus scale)
#   SGR small-gap/residual: g < 1 and R_g < D/2 (the hard core, if any)
# Exact rational arithmetic throughout; closed form asserted per class.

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
    return {"k": k, "A": A, "n0": n0, "P": P, "D": D, "S": S,
            "UQ": UQ, "ratio": Fraction(n0, 1) / UQ,
            "gap": Fraction(D - P, P), "Rg_over_D": Fraction(n0, D)}

def regime(c):
    if c["gap"] >= 1: return "LG"
    if c["Rg_over_D"] >= Fraction(1, 2): return "SGM"
    return "SGR"

win = {"LG": [], "SGM": [], "SGR": []}
allc = {"LG": [], "SGM": [], "SGR": []}
mism = 0
for ks, r in sorted(rows.items(), key=lambda kv: int(kv[0])):
    k = int(ks)
    for bname in ("Amin", "Amin+1"):
        b = r.get(bname)
        if not b or b.get("best_n0") is None: continue
        c = cls(b["best_n0"], k)
        if abs(float(c["ratio"]) - b["best_ratio"]) > 1e-6 * max(1.0, b["best_ratio"]): mism += 1
        c["bucket"] = bname; c["is_winner"] = (bname == r["winner"])
        allc[regime(c)].append(c)
        if c["is_winner"]: win[regime(c)].append(c)

def summ(d):
    o = {}
    for reg, cs in d.items():
        if not cs:
            o[reg] = {"n": 0}; continue
        mn = min(cs, key=lambda c: c["ratio"])
        o[reg] = {"n": len(cs), "min_ratio": float(mn["ratio"]),
                  "argmin_k": mn["k"], "argmin_bucket": mn.get("bucket"),
                  "min_margin_Rg_minus_UQ": float(min(c["n0"] - c["UQ"] for c in cs)),
                  "ks": sorted(c["k"] for c in cs)}
    return o

res = {"ratio_roundtrip_mismatches": mism,
       "winner_regimes": summ(win), "all_regimes": summ(allc),
       "sgr_winner_rows": [{"k": c["k"], "gap": float(c["gap"]),
                            "Rg_over_D": float(c["Rg_over_D"]),
                            "ratio": float(c["ratio"])} for c in win["SGR"]],
       "covered_winners": len(win["LG"]) + len(win["SGM"]),
       "total_winners": sum(len(v) for v in win.values())}
open(LAB + "/staging745/tworegime745.json", "w").write(json.dumps(res))
print(json.dumps(res, indent=1)[:3000])
