#!/usr/bin/env python3
"""Python reference for the WCAS Collatz segment statistic — the run probe's
own code (segment bounds parameterized), used as the cross-check oracle for
collatz_kernel.c. Exact big-integer arithmetic throughout."""
import json, sys, time

def t_of(k):
    A = 0; p3 = pow(3, k)
    while (1 << A) <= p3: A += 1
    return A

def segment(lo, hi):
    tc = {}
    def get_t(k):
        if k not in tc: tc[k] = t_of(k)
        return tc[k]
    best1 = 99; cnt1 = 0; bad = 0; best_other = 99; cnt_other = 0; N = 0
    for n0 in range(lo, hi + 1, 2):
        n = n0; k = 0; A = 0; hist = []
        while True:
            v = 3 * n + 1; a = (v & -v).bit_length() - 1; hist.append(a); n = v >> a; k += 1; A += a
            if n < n0: break
        N += 1
        if k < 2: continue
        s = get_t(k) - (A - hist[-1])
        if hist[-2] == 1:
            cnt1 += 1
            if s < best1: best1 = s
            if s <= 2: bad += 1
        else:
            cnt_other += 1
            if s < best_other: best_other = s
    return dict(N=N, a_prev_eq1=dict(count=cnt1, smin=best1, counterexamples_s_le2=bad),
                a_prev_gt1=dict(count=cnt_other, smin=best_other), range="%d..%d odd" % (lo, hi))

if __name__ == "__main__":
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    t0 = time.time(); res = segment(lo, hi); dt = time.time() - t0
    res["seconds"] = round(dt, 3)
    res["starts_per_sec"] = round(res["N"] / dt, 1) if dt > 0 else None
    print(json.dumps(res))
