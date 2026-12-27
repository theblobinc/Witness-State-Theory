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
    return {"k": k, "A": A, "n0": n0, "P": P, "D": D, "S": S, "UQ": UQ,
            "ratio": Fraction(n0, 1) / UQ, "gap": Fraction(D - P, P),
            "RgD": Fraction(n0, D), "SD": Fraction(S, D)}

def regime(c):
    if c["gap"] >= 1: return "LG"
    if c["RgD"] >= Fraction(1, 2): return "SGM"
    return "SGR"

allc, win = [], []
mism = 0
for ks, r in sorted(rows.items(), key=lambda kv: int(kv[0])):
    k = int(ks)
    for bname in ("Amin", "Amin+1"):
        b = r.get(bname)
        if not b or b.get("best_n0") is None: continue
        c = cls(b["best_n0"], k)
        if abs(float(c["ratio"]) - b["best_ratio"]) > 1e-6 * max(1.0, b["best_ratio"]): mism += 1
        c["bucket"] = bname; c["reg"] = regime(c); c["winner"] = (bname == r["winner"])
        allc.append(c)
        if c["winner"]: win.append(c)

sgr_all = [c for c in allc if c["reg"] == "SGR"]
sgr_win = [c for c in win if c["reg"] == "SGR"]

def stats(cs):
    if not cs: return {"n": 0}
    mn = min(cs, key=lambda c: c["ratio"])
    return {"n": len(cs),
            "min_ratio": float(mn["ratio"]), "argmin_k": mn["k"], "argmin_bucket": mn["bucket"],
            "min_ratio_minus1_over_gap": float(min((c["ratio"]-1)/c["gap"] for c in cs)),
            "min_ratio_minus1": float(min(c["ratio"]-1 for c in cs)),
            "min_RgD": float(min(c["RgD"] for c in cs)), "max_RgD": float(max(c["RgD"] for c in cs)),
            "min_gap": float(min(c["gap"] for c in cs)), "max_gap": float(max(c["gap"] for c in cs)),
            "min_SD": float(min(c["SD"] for c in cs)), "max_SD": float(max(c["SD"] for c in cs))}

# Candidate forced bounds tested on SGR (all classes and winners):
# H1 ratio >= 1+gap ; H2 ratio >= 1/(1-gap) i.e. ratio*(1-gap)>=1 ; H3 RgD >= SD*gap/(?) --
# report exact minima of the test quantities; a bound holds on this population iff min>=threshold.
def tests(cs):
    if not cs: return {}
    return {
        "H1_min_(ratio-1)/gap": float(min((c["ratio"]-1)/c["gap"] for c in cs)),
        "H2_min_ratio*(1-gap)": float(min(c["ratio"]*(1-c["gap"]) for c in cs)),
        "H3_min_RgD/SD": float(min(c["RgD"]/c["SD"] for c in cs)),
        "H4_min_ratio-1-gap": float(min(c["ratio"]-1-c["gap"] for c in cs)),
        "min_margin": float(min(c["n0"]-c["UQ"] for c in cs)),
    }

bands = {}
for lo, hi in [(0, Fraction(1,4)), (Fraction(1,4), Fraction(1,2)), (Fraction(1,2), Fraction(3,4)), (Fraction(3,4), 1)]:
    cs = [c for c in sgr_all if lo <= c["gap"] < hi]
    bands[f"[{float(lo)},{float(hi)})"] = stats(cs)

res = {"mismatches": mism, "sgr_all": stats(sgr_all), "sgr_win": stats(sgr_win),
       "tests_all": tests(sgr_all), "tests_win": tests(sgr_win), "bands": bands,
       "sgr_win_rows": [{"k": c["k"], "bucket": c["bucket"], "gap": float(c["gap"]),
                         "RgD": float(c["RgD"]), "SD": float(c["SD"]), "ratio": float(c["ratio"])}
                        for c in sorted(sgr_win, key=lambda c: c["k"])]}
open(LAB + "/staging746/sgr746.json", "w").write(json.dumps(res))
print(json.dumps(res, indent=1)[:3500])
