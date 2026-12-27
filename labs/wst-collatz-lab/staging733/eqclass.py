import json
from fractions import Fraction
# EQCLASS: (1) k*=1 equality classification: group all first-crossing-at-1 classes
# (odd n0<=100001) by word (a1); per word R_g via r=(D-S)*P^{-1} mod 2D (P=3,S=1,D=2^a1),
# U_Q=S/(D-P) rational, margin, equality flag, word-verify of R_g.
# (2) k*>=10 exact-branch mechanism: cross-tabulate (R_g==n0) vs stabilization
# condition n0 < 2D = 2^{A+1} (Lean 072 form) over ALL classes, split by k*<10 / k*>=10;
# also max n0/(2D) ratio per split and counterexamples to either implication.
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
def word_of(n0, k):
    n, w = n0, []
    for _ in range(k):
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; w.append(v)
    return w
k1 = {}
fails = {"cf":0,"verify":0,"nocross":0}
# cross-tab keys: split -> {(exact, stab): count}; counterexamples lists capped
ct = {"lt10": {}, "ge10": {}}
maxratio = {"lt10": None, "ge10": None}
eq_cases = []
for n0 in range(3, 100002, 2):
    k, word, A, S, nk = traj_word(n0)
    if k is None:
        fails["nocross"] += 1; continue
    P = 3**k; D = 1 << A
    if (P*n0 + S) != nk * D: fails["cf"] += 1
    U = Fraction(S, D - P)
    r = ((D - S) * pow(P, -1, 2*D)) % (2*D)
    if r == 0: r = 2*D
    if word_of(r, k) != word: fails["verify"] += 1
    margin = Fraction(r) - U
    if margin == 0:
        eq_cases.append((n0, k, word))
    exact = (r == n0)
    stab = (n0 < 2*D)
    split = "lt10" if k < 10 else "ge10"
    key = str((exact, stab))
    ct[split][key] = ct[split].get(key, 0) + 1
    ratio = Fraction(n0, 2*D)
    if maxratio[split] is None or ratio > maxratio[split][0]:
        maxratio[split] = (ratio, (n0, k))
    if k == 1:
        a = word[0]
        g = k1.setdefault(a, {"count":0, "Rg": r, "UQ": str(U), "margin": str(margin),
                              "equality": bool(margin == 0), "min_n0": n0})
        g["count"] += 1
        if g["Rg"] != r or g["margin"] != str(margin): fails["verify"] += 1
out = {"kstar1_by_a1": {str(a): g for a, g in sorted(k1.items())},
       "equality_cases_all_k": eq_cases[:20], "equality_case_count": len(eq_cases),
       "failures": fails,
       "crosstab_exact_vs_stab_n0_lt_2D": ct,
       "max_n0_over_2D": {s: {"ratio": str(v[0]), "float": float(v[0]), "at": v[1]} for s, v in maxratio.items() if v}}
print(json.dumps(out))
