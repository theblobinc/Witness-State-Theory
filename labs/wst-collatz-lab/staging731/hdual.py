import json
from fractions import Fraction
# HDUAL-RESIDUAL (P2 core): for the residual class (first P>D crossing k* >= 30,
# odd n0 <= 100001), compute at the first crossing, exactly:
#   P=3^k*, D=2^A, S (closed-form numerator), U_Q = S/(D-P) (rational),
#   R_g = least positive realizer of the prefix word via the direct formula
#         r = (D - S) * P^{-1} mod 2D   (Lean 068/069 form; modulus 2^{A+1}=2D),
#         verified by re-running the engine on r and matching the word.
# Descent at crossing iff n0 > U_Q. P2 for this class follows if R_g > U_Q
# for every prefix (any realizer n0 >= R_g > U_Q then descends at crossing).
# Report exact min margin R_g - U_Q, min ratio, argmins, exact-branch
# (R_g == n0) subset stats, verification failures, descent failures.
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
count = 0; verify_fail = 0; descend_fail = 0; cf_fail = 0
min_margin = None; argmin_margin = None
min_ratio = None; argmin_ratio = None
exact_count = 0; exact_min_margin = None; exact_argmin = None
kmax = 0
for n0 in range(3, 100002, 2):
    k, word, A, S, nk = traj_word(n0)
    if k is None or k < 30: continue
    count += 1; kmax = max(kmax, k)
    P = 3**k; D = 1 << A
    if (P*n0 + S) != nk * D: cf_fail += 1
    U = Fraction(S, D - P)
    inv = pow(P, -1, 2*D)
    r = ((D - S) * inv) % (2*D)
    if r == 0: r = 2*D
    if word_of(r, k) != word: verify_fail += 1
    if not (n0 > U): descend_fail += 1
    margin = Fraction(r) - U
    ratio = Fraction(r) / U
    if min_margin is None or margin < min_margin:
        min_margin = margin; argmin_margin = (n0, k)
    if min_ratio is None or ratio < min_ratio:
        min_ratio = ratio; argmin_ratio = (n0, k)
    if r == n0:
        exact_count += 1
        if exact_min_margin is None or margin < exact_min_margin:
            exact_min_margin = margin; exact_argmin = (n0, k)
out = {"residual_class_count_kstar_ge_30": count, "kstar_max": kmax,
       "closed_form_failures": cf_fail, "Rg_word_verify_failures": verify_fail,
       "descent_at_crossing_failures": descend_fail,
       "min_Rg_minus_UQ": str(min_margin) if min_margin is not None else None,
       "min_Rg_minus_UQ_float": float(min_margin) if min_margin is not None else None,
       "argmin_margin_n0_kstar": argmin_margin,
       "min_Rg_over_UQ": str(min_ratio) if min_ratio is not None else None,
       "min_Rg_over_UQ_float": float(min_ratio) if min_ratio is not None else None,
       "argmin_ratio_n0_kstar": argmin_ratio,
       "exact_branch_Rg_eq_n0_count": exact_count,
       "exact_branch_min_margin": str(exact_min_margin) if exact_min_margin is not None else None,
       "exact_branch_argmin": exact_argmin}
print(json.dumps(out))
