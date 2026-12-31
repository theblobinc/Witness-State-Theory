#!/usr/bin/env python3
"""W5 finite probe family, extension stage (work_id collatz-lts-w5-probe-family-20261231).

Extends the first stage (docs/LTS-W5-WINDOW-PROBES-20261231.md, work_id
collatz-lts-w5-window-probes-20261231) of work-list item W5
(docs/LTS-COLLATZ-WORKLIST-20261230.md): desk step
CollatzConjecture.collatz_conjecture.R1.H1.R1.H1 (Terras contraction,
@Twalways) -- every never-descending divergent seed n >= 10000 in the 13
classes mod 128 reaches a prefix with 3^o < 2^e.

The first stage probed the eight terminal-minimum cutoff windows that
the envelope evaluation (docs/P2_TERMINAL_MINIMUM_CUTOFF_EVAL.md) permits
at depths k <= 120 over the 39 residual starts. This extension:

  1. re-derives the residual-39 set independently (odd starts in
     [3, 100001] with no descent in the first 49 accelerated steps) and
     asserts equality with the recorded set;
  2. extends the envelope cutoff scan to depths k <= K (K = 2000) over
     the same 39 starts, with the control that the k <= 120 part
     reproduces exactly the eight recorded windows and their bounds;
  3. runs the first stage's directed window probe, with its predicate
     unchanged, on every permitted window the extended scan finds
     (2,167 windows; the eight known windows included, as a replication
     control against the first stage's recorded table).

Probe implementation note: the per-start scan uses early termination
(a start whose first crossing precedes depth k, or which reaches 1
before depth k, is skipped by the first stage's predicate as well;
starts crossing exactly at k are re-run with the full trajectory and
evaluated by the identical predicate code). The driver validates the
fast path against the first stage's verbatim probe on the eight known
windows and on every window cheap enough to run both ways, and asserts
equality before writing results.

All arithmetic is exact integer arithmetic (stdlib only). A HIT would be
a realized minimal-depth failure shape inside a window. No hit = the
window contains no failure of this shape among its directed starts:
finite evidence about the scanned windows only. The desk step's
universal statement is NOT proved by this probe family; see the record
document for the named obstruction.

Subcommands:
  scan K OUTFILE   write the scan JSON (controls + window list)
  probe K OUTFILE STATUSFILE
                   probe every permitted window (parallel chunks),
                   write the results JSON; progress to STATUSFILE
Output JSON is deterministic (sort_keys) so independent runs on
different nodes can be compared byte for byte.
"""
import json, sys, hashlib
from multiprocessing import Pool

WORK_ID = "collatz-lts-w5-probe-family-20261231"
FIRST_STAGE_ID = "collatz-lts-w5-window-probes-20261231"

RECORDED_RESIDUAL = [703, 1055, 1407, 2111, 10087, 14695, 15039, 22559,
                     34239, 35655, 37503, 41407, 45055, 45127, 50815, 56255,
                     57115, 60975, 62079, 64255, 67583, 68479, 69375, 69535,
                     73575, 73755, 75007, 77031, 77671, 83815, 84383, 84975,
                     90111, 93119, 94959, 95463, 96383, 96703, 99007]

RECORDED_WINDOWS_120 = [
    (703, 41, 225), (703, 82, 197), (703, 94, 1339),
    (1055, 41, 41), (1055, 82, 17), (1055, 94, 1132),
    (1407, 94, 941), (2111, 94, 574),
]
# first stage's recorded starts-scanned per window, same order
RECORDED_SCANNED_120 = [226, 198, 1340, 42, 18, 1133, 942, 575]

CHUNK_STARTS = 20000       # odd starts per work chunk
WORKERS = 24


def v2(m):
    return (m & -m).bit_length() - 1


def Amin(k):
    A = 0
    while (1 << A) <= 3**k:
        A += 1
    return A


def t_cutoff(n, k, A):
    """Lemma cutoff at (start n, depth k, total A): floor((floor((6mC-1)/(A9-C9)) - n)/2),
    A9 = D^9 (3n)^9, C9 = P^9 (3n+1)^9, D = 2^A, P = 3^k, m = floor(k/2).
    None when A9 <= C9 (no crossing possible at the envelope)."""
    m = k // 2
    D = 1 << A
    P = 3**k
    A9 = D**9 * (3*n)**9
    C9 = P**9 * (3*n + 1)**9
    if A9 <= C9:
        return None
    return (((6*m*C9 - 1)//(A9 - C9)) - n)//2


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


def evaluate_start(tr, x0, k, T):
    """The first stage's per-start predicate, applied to a full trajectory
    known to have first crossing exactly at k. Returns ('hit'|'near', rec)
    or None when the start descends at its first crossing."""
    xs = [p[0] for p in tr]
    xk, Ak = tr[k]
    if xk < x0:
        return None  # descends at its first crossing: not a failure
    t = (xk - x0)//2
    term_min = all(xk < xs[i] for i in range(1, k))
    tmax_own = t_cutoff(x0, k, Ak)
    rec = dict(x0=x0, Ak=Ak, xk=xk, t=t, terminal_minimum=bool(term_min),
               t_max_own_cutoff=tmax_own, word=[v2(3*xs[i] + 1) for i in range(k)])
    if term_min and t <= T and tmax_own is not None and t <= tmax_own:
        return ("hit", rec)
    return ("near", rec)


def probe_window_reference(n, k, T):
    """The first stage's probe_window, verbatim logic (validation path)."""
    Aenv = Amin(k)
    starts = 0
    hits = []
    near = []
    for x0 in range(n, n + 2*T + 1, 2):
        starts += 1
        tr, fc = traj_marks(x0, k)
        xs = [p[0] for p in tr]
        if any(x == 1 for x in xs[1:k]):
            continue  # not genuine to depth k
        if fc != k:
            continue
        r = evaluate_start(tr, x0, k, T)
        if r is None:
            continue
        (hits if r[0] == "hit" else near).append(r[1])
    trn, fcn = traj_marks(n, k)
    own = dict(first_crossing_depth=fcn, Ak_at_k=trn[k][1], xk_at_k=trn[k][0],
               descends_at_k=bool(trn[k][0] < n))
    return dict(n=n, k=k, T=T, A_envelope=Aenv, starts_scanned=starts,
                hits=hits, near_misses=near, own_trajectory=own,
                verdict=("HIT" if hits else "NO FAILURE SHAPE IN WINDOW"))


def scan_start_fast(x0, k):
    """Early-termination scan of one start. Returns True iff the start's
    first crossing is exactly at depth k and it is genuine to depth k
    (no x_i = 1 for i < k); the caller then re-runs the full trajectory
    and applies evaluate_start. Equivalent to the reference predicate's
    skip conditions."""
    x = x0; A = 0
    for i in range(1, k + 1):
        a = v2(3*x + 1)
        A += a
        x = (3*x + 1) >> a
        if x == 1 and i < k:
            return False  # not genuine to depth k
        if (1 << A) > 3**i:
            return i == k  # first crossing at i: candidate iff i == k
    return False  # no crossing within depth k


def probe_chunk(job):
    """Probe odd starts x0 in [lo, hi] (inclusive, step 2) of one window.
    Returns (window_index, lo, starts_scanned, hits, near_misses)."""
    wi, n, k, T, lo, hi = job
    starts = 0
    hits = []
    near = []
    x0 = lo
    while x0 <= hi:
        starts += 1
        if scan_start_fast(x0, k):
            tr, fc = traj_marks(x0, k)
            assert fc == k
            r = evaluate_start(tr, x0, k, T)
            if r is not None:
                (hits if r[0] == "hit" else near).append(r[1])
        x0 += 2
    return (wi, lo, starts, hits, near)


def residual_set():
    out = []
    for n in range(3, 100002, 2):
        x = n
        ok = True
        for _ in range(49):
            x = (3*x + 1) >> v2(3*x + 1)
            if x < n:
                ok = False
                break
        if ok:
            out.append(n)
    return out


def scan(K):
    """Envelope cutoff scan over the residual starts, depths 1..K.
    Incremental powers keep it fast; results identical to t_cutoff."""
    res = residual_set()
    assert res == RECORDED_RESIDUAL, "residual control FAILED"
    windows = []
    P = 1          # 3^k
    A = 0          # Amin(k), nondecreasing in k
    for k in range(1, K + 1):
        P *= 3
        while (1 << A) <= P:
            A += 1
        # A == Amin(k) now
        D9 = 1 << (9 * A)          # (2^A)^9
        P9 = P**9                  # (3^k)^9
        m = k // 2
        for n in res:
            A9 = D9 * (3*n)**9
            C9 = P9 * (3*n + 1)**9
            if A9 <= C9:
                continue
            T = (((6*m*C9 - 1)//(A9 - C9)) - n)//2
            if T >= 0:
                windows.append((n, k, T))
    w120 = [w for w in windows if w[1] <= 120]
    assert sorted(w120) == sorted(RECORDED_WINDOWS_120), \
        "k<=120 window control FAILED: %r" % (w120,)
    return res, windows


def dump(obj, path):
    s = json.dumps(obj, indent=1, sort_keys=True)
    with open(path, "w") as f:
        f.write(s + "\n")
    print("SHA256", hashlib.sha256((s + "\n").encode()).hexdigest(), file=sys.stderr)
    print("WROTE", path, file=sys.stderr)


def run_probe(K, outfile, statusfile):
    res, windows = scan(K)

    # validation: fast path vs the first stage's verbatim probe on the
    # eight known windows and on every window cheap enough to run both
    # ways; equality of the full result dicts is asserted.
    validation = []
    jobs = []
    for wi, (n, k, T) in enumerate(windows):
        lo = n
        hi = n + 2*T
        x = lo
        while x <= hi:
            jobs.append((wi, n, k, T, x, min(x + 2*(CHUNK_STARTS - 1), hi)))
            x += 2*CHUNK_STARTS
        if (n, k, T) in RECORDED_WINDOWS_120 or (T + 1) * k <= 200000:
            validation.append(wi)
    with open(statusfile, "w") as f:
        f.write("windows %d chunks %d validation %d\n" % (len(windows), len(jobs), len(validation)))

    per_window = {wi: dict(starts=0, hits=[], near=[]) for wi in range(len(windows))}
    done = 0
    with Pool(WORKERS) as pool:
        for (wi, lo, starts, hits, near) in pool.imap_unordered(probe_chunk, jobs, chunksize=1):
            pw = per_window[wi]
            pw["starts"] += starts
            pw["hits"].extend(hits)
            pw["near"].extend(near)
            done += 1
            if done % 200 == 0:
                with open(statusfile, "a") as f:
                    f.write("chunks_done %d/%d\n" % (done, len(jobs)))
    # hits/near were appended per chunk; restore start order deterministically
    results = []
    for wi, (n, k, T) in enumerate(windows):
        pw = per_window[wi]
        pw["hits"].sort(key=lambda r: r["x0"])
        pw["near"].sort(key=lambda r: r["x0"])
        trn, fcn = traj_marks(n, k)
        own = dict(first_crossing_depth=fcn, Ak_at_k=trn[k][1], xk_at_k=trn[k][0],
                   descends_at_k=bool(trn[k][0] < n))
        results.append(dict(n=n, k=k, T=T, A_envelope=Amin(k),
                            starts_scanned=pw["starts"], hits=pw["hits"],
                            near_misses=pw["near"], own_trajectory=own,
                            verdict=("HIT" if pw["hits"] else "NO FAILURE SHAPE IN WINDOW")))

    validation_out = []
    for wi in validation:
        n, k, T = windows[wi]
        ref = probe_window_reference(n, k, T)
        got = results[wi]
        same = (ref["starts_scanned"] == got["starts_scanned"]
                and ref["hits"] == got["hits"]
                and ref["near_misses"] == got["near_misses"]
                and ref["own_trajectory"] == got["own_trajectory"])
        validation_out.append(dict(window=[n, k, T], fast_matches_reference=bool(same),
                                   starts_scanned=got["starts_scanned"],
                                   hits=len(got["hits"]), near_misses=len(got["near_misses"])))
        assert same, "fast/reference MISMATCH on window %r" % ((n, k, T),)

    replication = []
    for j, (n, k, T) in enumerate(RECORDED_WINDOWS_120):
        wi = windows.index((n, k, T))
        r = results[wi]
        replication.append(dict(window=[n, k, T], starts_scanned=r["starts_scanned"],
                                recorded_scanned=RECORDED_SCANNED_120[j],
                                match=(r["starts_scanned"] == RECORDED_SCANNED_120[j]),
                                hits=len(r["hits"]), near_misses=len(r["near_misses"])))
    assert all(c["match"] for c in replication), "replication control FAILED"

    total_starts = sum(r["starts_scanned"] for r in results)
    total_hits = sum(len(r["hits"]) for r in results)
    total_near = sum(len(r["near_misses"]) for r in results)
    out = dict(work_id=WORK_ID, first_stage_id=FIRST_STAGE_ID, K=K,
               residual_control=dict(match=True, count=len(res)),
               window_control_120=dict(match=True),
               replication_control=replication,
               validation=validation_out,
               totals=dict(windows=len(results), starts_scanned=total_starts,
                           hits=total_hits, near_misses=total_near),
               windows=results)
    dump(out, outfile)
    with open(statusfile, "a") as f:
        f.write("DONE windows %d starts %d hits %d near %d\n"
                % (len(results), total_starts, total_hits, total_near))


def main():
    cmd = sys.argv[1]
    K = int(sys.argv[2])
    if cmd == "scan":
        res, windows = scan(K)
        out = dict(work_id=WORK_ID, first_stage_id=FIRST_STAGE_ID, K=K,
                   residual_control=dict(recomputed=res, recorded=RECORDED_RESIDUAL,
                                         match=(res == RECORDED_RESIDUAL)),
                   window_control_120=dict(recomputed=sorted(list(w) for w in windows if w[1] <= 120),
                                           recorded=sorted(list(w) for w in RECORDED_WINDOWS_120),
                                           match=(sorted(w for w in windows if w[1] <= 120)
                                                  == sorted(RECORDED_WINDOWS_120))),
                   windows=[list(w) for w in windows],
                   new_windows=[list(w) for w in windows if w[1] > 120])
        dump(out, sys.argv[3])
    elif cmd == "probe":
        run_probe(K, sys.argv[3], sys.argv[4])
    else:
        raise SystemExit("unknown subcommand")


if __name__ == "__main__":
    main()
