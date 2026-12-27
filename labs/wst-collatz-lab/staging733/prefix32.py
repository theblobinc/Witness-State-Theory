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
surv31 = excl32 = resid32 = 0
excl_descend = 0; mism = 0; kmax_resid = 0
for n0 in range(3, 100002, 2):
    k, nk = first_crossing(n0)
    if k is None:
        mism += 1; continue
    if k > 31:
        surv31 += 1
        if k == 32:
            excl32 += 1
            if nk < n0: excl_descend += 1
        else:
            resid32 += 1
            if k > kmax_resid: kmax_resid = k
print(json.dumps({"survivors_after_31": surv31, "excluded_at_32": excl32,
                  "excluded_descend_at_32": excl_descend, "residual_after_32": resid32,
                  "residual_kstar_max_empirical": kmax_resid, "no_crossing_within_cap": mism}))
