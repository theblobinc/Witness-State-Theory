import json
from fractions import Fraction
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
rep = json.load(open(LAB + "/staging741/extract741b.json"))
rows = rep["decision_rows"]

def traj_word(n0, k):
    n, A, S, word = n0, 0, 0, []
    for j in range(k):
        S = 3 * S + (1 << A)
        m = 3 * n + 1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v; word.append(v)
    return word, A, S, n

def features(n0, k):
    word, A, S, nk = traj_word(n0, k)
    P = 3 ** k; D = 1 << A
    assert (P * n0 + S) == nk * D, "closed form mismatch"
    UQ = Fraction(S, D - P)
    ratio = Fraction(n0, 1) / UQ
    half = k // 2
    ge2pos = [j + 1 for j, a in enumerate(word) if a >= 2]
    f = {
        "a_first": word[0], "a_last": word[-1], "a_max": max(word),
        "n_ge2": len(ge2pos), "n_eq1": sum(1 for a in word if a == 1),
        "A_mod3": A % 3, "A_mod4": A % 4,
        "n0_mod3": n0 % 3, "n0_mod5": n0 % 5, "n0_mod7": n0 % 7,
        "n0_mod8": n0 % 8, "n0_mod16": n0 % 16,
        "S_mod3": S % 3, "S_mod5": S % 5,
        "last_ge2_pos": ge2pos[-1] if ge2pos else 0,
        "first_ge2_pos": ge2pos[0] if ge2pos else 0,
        "A_first_half": sum(word[:half]), "A_second_half": sum(word[half:]),
        "nk_mod3": nk % 3,
    }
    return f, float(ratio)

out_rows = {}
mism = 0; checked = 0
feat_names = None
for ks, r in sorted(rows.items(), key=lambda kv: int(kv[0])):
    k = int(ks)
    entry = {"winner": r["winner"], "buckets": {}}
    for bname in ("Amin", "Amin+1"):
        b = r.get(bname)
        if not b or b.get("best_n0") is None: continue
        f, ratio = features(b["best_n0"], k)
        checked += 1
        if abs(ratio - b["best_ratio"]) > 1e-6 * max(1.0, b["best_ratio"]): mism += 1
        entry["buckets"][bname] = f
        feat_names = list(f.keys())
    out_rows[ks] = entry

sep = {}
for fn in feat_names:
    W, L, ties = [], [], 0
    for ks, e in out_rows.items():
        if len(e["buckets"]) < 2: continue
        w = e["buckets"][e["winner"]][fn]
        lname = "Amin+1" if e["winner"] == "Amin" else "Amin"
        l = e["buckets"][lname][fn]
        if w == l: ties += 1
        W.append(w); L.append(l)
    separable = (max(W) < min(L)) or (max(L) < min(W))
    overlap = not separable
    sep[fn] = {"separable": separable, "ties": ties, "n": len(W),
               "winner_range": [min(W), max(W)], "loser_range": [min(L), max(L)]}
n_sep = sum(1 for v in sep.values() if v["separable"])
res = {"checked_classes": checked, "ratio_roundtrip_mismatches": mism,
       "n_features": len(feat_names), "n_separable": n_sep, "separation": sep}
open(LAB + "/staging744/residue744.json", "w").write(json.dumps(res))
print(json.dumps({"checked_classes": checked, "ratio_mismatches": mism,
                  "n_features": len(feat_names), "n_separable": n_sep,
                  "separable_features": [f for f, v in sep.items() if v["separable"]]}))
for f, v in sep.items():
    print(f, "sep" if v["separable"] else "overlap", "ties", v["ties"], "W", v["winner_range"], "L", v["loser_range"])
