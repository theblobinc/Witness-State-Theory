#!/usr/bin/env python3
"""W5 window probes (work_id collatz-lts-w5-window-probes-20261231).

Directed residue-class probes for the eight P2 terminal-minimum cutoff
windows (docs/P2_TERMINAL_MINIMUM_CUTOFF_EVAL.md; work list W5 in
docs/LTS-COLLATZ-WORKLIST-20261230.md). Stdlib only, exact integers.

Window (n, k, T): the terminal-minimum lemma permits a minimal-depth
failure at depth k with start n only if its endpoint satisfies
x_k = n + 2t with t <= T (cutoff at envelope A = A_min(k)).
Word-shape form of the probe: scan every odd start x0 in the window's
directed start interval [n, n + 2T] (the starts the endpoint bound
allows), follow its genuine accelerated trajectory, and test the
failure conditions at depth exactly k:
  - genuine: no x_i = 1 for i < k;
  - first crossing exactly at k: 2^{A_i} < 3^i for 1 <= i < k and
    2^{A_k} > 3^k;
  - non-descent at k: x_k >= x0, with t = (x_k - x0)/2 <= T;
  - terminal minimum (lemma): x_k < x_i for all 1 <= i < k;
  - the hit's own lemma cutoff t_max(x0, k, A_k) >= t.
A HIT is a start satisfying all of them: a realized minimal-depth
failure shape inside the window. No hit = the window contains no
failure of this shape among its directed starts (finite evidence
about the window only; the universal statements stay open).

Internal control: the script first recomputes every window's T from
the lemma's cutoff formula at envelope A and asserts equality with
the recorded bounds (225, 197, 1339, 41, 17, 1132, 941, 574).
"""
import json, sys, hashlib

def v2(m):
    return (m & -m).bit_length() - 1

def Amin(k):
    A = 0
    while (1 << A) <= 3**k:
        A += 1
    return A

def t_cutoff(n, k, A):
    """Lemma cutoff at (start n, depth k, total A): floor((floor((6mC-1)/(A9-C9)) - n)/2),
    A9 = D^9 (3n)^9, C9 = P^9 (3n+1)^9, D = 2^A, P = 3^k, m = floor(k/2)."""
    m = k // 2
    D = 1 << A
    P = 3**k
    A9 = D**9 * (3*n)**9
    C9 = P**9 * (3*n + 1)**9
    if A9 <= C9:
        return None
    return (((6*m*C9 - 1)//(A9 - C9)) - n)//2

WINDOWS = [
    (703, 41, 225), (703, 82, 197), (703, 94, 1339),
    (1055, 41, 41), (1055, 82, 17), (1055, 94, 1132),
    (1407, 94, 941), (2111, 94, 574),
]

def traj_marks(n, kmax):
    """Accelerated trajectory; returns list of (x_i, A_i) for i=0..kmax,
    and first crossing depth (or None within kmax)."""
    x = n; A = 0; out = [(x, 0)]; fc = None
    for i in range(1, kmax + 1):
        a = v2(3*x + 1)
        A += a
        x = (3*x + 1) >> a
        out.append((x, A))
        if fc is None and (1 << A) > 3**i:
            fc = i
    return out, fc

def probe_window(n, k, T):
    Aenv = Amin(k)
    starts = 0
    hits = []
    near = []  # first-crossing-at-k + non-descent at k but failing another condition
    for x0 in range(n, n + 2*T + 1, 2):
        starts += 1
        tr, fc = traj_marks(x0, k)
        xs = [p[0] for p in tr]
        if any(x == 1 for x in xs[1:k]):
            continue  # not genuine to depth k
        if fc != k:
            continue
        xk, Ak = tr[k]
        if xk < x0:
            continue  # descends at its first crossing: not a failure
        t = (xk - x0)//2
        term_min = all(xk < xs[i] for i in range(1, k))
        tmax_own = t_cutoff(x0, k, Ak)
        rec = dict(x0=x0, Ak=Ak, xk=xk, t=t, terminal_minimum=bool(term_min),
                   t_max_own_cutoff=tmax_own, word=[v2(3*xs[i] + 1) for i in range(k)])
        if term_min and t <= T and tmax_own is not None and t <= tmax_own:
            hits.append(rec)
        else:
            near.append(rec)
    # the window start's own trajectory detail
    trn, fcn = traj_marks(n, k)
    own = dict(first_crossing_depth=fcn, Ak_at_k=trn[k][1], xk_at_k=trn[k][0],
               descends_at_k=bool(trn[k][0] < n))
    return dict(n=n, k=k, T=T, A_envelope=Aenv, starts_scanned=starts,
                hits=hits, near_misses=near, own_trajectory=own,
                verdict=("HIT" if hits else "NO FAILURE SHAPE IN WINDOW"))

def main():
    # internal control: reproduce the recorded cutoffs from the lemma formula
    control = []
    for (n, k, T) in WINDOWS:
        tc = t_cutoff(n, k, Amin(k))
        control.append(dict(n=n, k=k, recorded_T=T, recomputed_T=tc, match=(tc == T)))
    assert all(c["match"] for c in control), "cutoff control FAILED"
    results = [probe_window(n, k, T) for (n, k, T) in WINDOWS]
    out = dict(work_id="collatz-lts-w5-window-probes-20261231",
               cutoff_control=control, windows=results)
    s = json.dumps(out, indent=1, sort_keys=True)
    print(s)
    print("SHA256", hashlib.sha256(s.encode()).hexdigest(), file=sys.stderr)

if __name__ == "__main__":
    main()
