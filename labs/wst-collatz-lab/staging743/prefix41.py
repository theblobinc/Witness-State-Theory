import json
def first_crossing(n0, cap=300):
    n, A, P = n0, 0, 1
    for k in range(1, cap+1):
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v; P *= 3
        if (1 << A) > P:
            return k, n
    return None, n
surv39 = excl40 = resid40 = 0
excl_descend = 0; mism = 0; kmax_resid = 0
for n0 in range(3, 100002, 2):
    k, nk = first_crossing(n0)
    if k is None:
        mism += 1; continue
    if k > 40:
        surv39 += 1
        if k == 41:
            excl40 += 1
            if nk < n0: excl_descend += 1
        else:
            resid40 += 1
            if k > kmax_resid: kmax_resid = k
print(json.dumps({"survivors_after_40": surv39, "excluded_at_41": excl40,
                  "excluded_descend_at_41": excl_descend, "residual_after_41": resid40,
                  "residual_kstar_max_empirical": kmax_resid, "no_crossing_within_cap": mism}))
