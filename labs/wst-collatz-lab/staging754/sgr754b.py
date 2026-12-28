import json
from fractions import Fraction
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
rows = json.loads('{"10": {"winner": "Amin", "Amin": {"best_n0": 359, "best_ratio": 23.147362561997436}, "Amin+1": {"best_n0": 1519, "best_ratio": 1230.7815027731215}}, "11": {"winner": "Amin", "Amin": {"best_n0": 2651, "best_ratio": 552.9565933324335}, "Amin+1": {"best_n0": 511, "best_ratio": 987.1015096796452}}, "12": {"winner": "Amin+1", "Amin": {"best_n0": 1511, "best_ratio": 624.8923259873917}, "Amin+1": {"best_n0": 239, "best_ratio": 410.369567911321}}, "13": {"winner": "Amin", "Amin": {"best_n0": 1007, "best_ratio": 166.98379526191636}, "Amin+1": {"best_n0": 159, "best_ratio": 175.5261807236538}}, "14": {"winner": "Amin", "Amin": {"best_n0": 1115, "best_ratio": 381.6899781550331}, "Amin+1": {"best_n0": 1279, "best_ratio": 2448.0441780078127}}, "15": {"winner": "Amin", "Amin": {"best_n0": 743, "best_ratio": 69.79980483344399}, "Amin+1": {"best_n0": 1487, "best_ratio": 764.6527917137179}}, "16": {"winner": "Amin", "Amin": {"best_n0": 991, "best_ratio": 267.78992887900444}, "Amin+1": {"best_n0": 1959, "best_ratio": 1891.5011864879564}}, "17": {"winner": "Amin", "Amin": {"best_n0": 795, "best_ratio": 14.490778565997244}, "Amin+1": {"best_n0": 495, "best_ratio": 297.59673815598785}}, "18": {"winner": "Amin+1", "Amin": {"best_n0": 3391, "best_ratio": 480.82870765096607}, "Amin+1": {"best_n0": 167, "best_ratio": 143.44357555909872}}, "19": {"winner": "Amin", "Amin": {"best_n0": 111, "best_ratio": 55.079718310248886}, "Amin+1": {"best_n0": 223, "best_ratio": 248.72500390167448}}, "20": {"winner": "Amin", "Amin": {"best_n0": 5791, "best_ratio": 644.4118319908512}, "Amin+1": {"best_n0": 1695, "best_ratio": 1034.0050993753555}}, "21": {"winner": "Amin", "Amin": {"best_n0": 1307, "best_ratio": 424.80233595898386}, "Amin+1": {"best_n0": 11175, "best_ratio": 8413.785813425742}}, "22": {"winner": "Amin", "Amin": {"best_n0": 871, "best_ratio": 50.077230601469026}, "Amin+1": {"best_n0": 1743, "best_ratio": 900.9469918176817}}, "23": {"winner": "Amin", "Amin": {"best_n0": 927, "best_ratio": 144.43008291724342}, "Amin+1": {"best_n0": 5151, "best_ratio": 4083.3281132953107}}, "24": {"winner": "Amin+1", "Amin": {"best_n0": 3839, "best_ratio": 2436.352987071961}, "Amin+1": {"best_n0": 671, "best_ratio": 777.3540551274671}}, "25": {"winner": "Amin+1", "Amin": {"best_n0": 3175, "best_ratio": 312.4932228575256}, "Amin+1": {"best_n0": 155, "best_ratio": 74.54372701748305}}, "26": {"winner": "Amin", "Amin": {"best_n0": 103, "best_ratio": 29.555843582321945}, "Amin+1": {"best_n0": 3323, "best_ratio": 3234.552321058399}}, "27": {"winner": "Amin", "Amin": {"best_n0": 2151, "best_ratio": 128.15851847481417}, "Amin+1": {"best_n0": 2215, "best_ratio": 1434.217655108173}}, "28": {"winner": "Amin", "Amin": {"best_n0": 91, "best_ratio": 17.37533896775719}, "Amin+1": {"best_n0": 10367, "best_ratio": 9980.876257310028}}, "29": {"winner": "Amin", "Amin": {"best_n0": 3431, "best_ratio": 30.72824073919443}, "Amin+1": {"best_n0": 4891, "best_ratio": 1310.0448478532107}}, "30": {"winner": "Amin", "Amin": {"best_n0": 3399, "best_ratio": 334.8406123806304}, "Amin+1": {"best_n0": 9215, "best_ratio": 7880.748430664146}}, "31": {"winner": "Amin", "Amin": {"best_n0": 4347, "best_ratio": 884.8283470835105}, "Amin+1": {"best_n0": 30143, "best_ratio": 30719.198730191005}}, "32": {"winner": "Amin", "Amin": {"best_n0": 71, "best_ratio": 4.885525089918168}, "Amin+1": {"best_n0": 18427, "best_ratio": 9405.479763945867}}, "33": {"winner": "Amin", "Amin": {"best_n0": 6395, "best_ratio": 1146.240837486329}, "Amin+1": {"best_n0": 28991, "best_ratio": 29845.876332173604}}, "34": {"winner": "Amin", "Amin": {"best_n0": 63, "best_ratio": 1.7472395084299632}, "Amin+1": {"best_n0": 47, "best_ratio": 20.28616368061602}}, "35": {"winner": "Amin", "Amin": {"best_n0": 31, "best_ratio": 6.420576294627966}, "Amin+1": {"best_n0": 29935, "best_ratio": 29694.032273445115}}, "36": {"winner": "Amin", "Amin": {"best_n0": 2047, "best_ratio": 948.5763017422985}, "Amin+1": {"best_n0": 38591, "best_ratio": 29806.20643534219}}, "37": {"winner": "Amin", "Amin": {"best_n0": 27, "best_ratio": 3.0944466471236485}, "Amin+1": {"best_n0": 25727, "best_ratio": 14413.51925737053}}, "38": {"winner": "Amin", "Amin": {"best_n0": 1819, "best_ratio": 554.0699417963466}, "Amin+1": {"best_n0": 16551, "best_ratio": 13103.589015220887}}, "39": {"winner": "Amin", "Amin": {"best_n0": 25407, "best_ratio": 700.0810465775735}, "Amin+1": {"best_n0": 36031, "best_ratio": 11619.127620362971}}, "40": {"winner": "Amin", "Amin": {"best_n0": 6887, "best_ratio": 1176.2510813434872}, "Amin+1": {"best_n0": 30491, "best_ratio": 17424.559032368685}}}')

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
pass  # fleet job: result via stdout
print(json.dumps(res, indent=1)[:3500])
