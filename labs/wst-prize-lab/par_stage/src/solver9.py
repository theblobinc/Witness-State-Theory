"""Solver 9: WST Minimum Realization Cost R(T,S) (run 220).

R(T,S) = minimum legal instructions to realize all targets T from state S.
This generation makes the witness-state machinery operational in the search
itself, per the P4/P5 spec:

- Witness state: (S defined values, F1 one-step closure, remaining targets,
  g = instructions spent, verified upper bound U = incumbent length).
- Admissible lower bounds L (ONLY proven bounds prune/order):
  * per-target: L(t) = 0 if t in S; 1 if t in F1 (exact); 2 if an exact
    2-step plan exists (solver3 price); else 3 if an exact 3-step plan
    exists (enumerated below); else 3 as a floor (t not in S, not in F1,
    no 2-step plan => at least 3 instructions are necessary before t can
    exist: any construction of t uses a last step whose operands must
    first be built, and neither operand pair is available within 2).
    Precisely: if t not in S and t not in F1 then >=2; the 3-floor is used
    ONLY for ordering, never for pruning, unless price() proved no 2-plan.
    With price() returning None (exact <=2 check), >=3 IS proven.
  * whole-set: L_remaining >= number of remaining targets not in S
    (each instruction creates exactly one new value, so each missing
    target needs at least one distinct instruction whose result is that
    target). No double-counting: this bound is used alone for pruning.
- Pruning (sound only): if g + L_remaining >= U (incumbent length for this
  puzzle), the branch cannot strictly beat the incumbent -> abandon this
  construction path and fall back to the plain solver3 skeleton, whose
  result is still verified and kept only if shorter.
- Search: best-first target selection by (L(t), exact price) — targets the
  bound says are cheapest are realized first, which maximizes the chance
  the whole-set bound prunes early; exact 3-step plans are used when found
  (they are constructions solver3's <=2 pricing + mixed-radix fallback
  does not directly take).
Every returned program passes the exact verifier; nothing promotes
unverified.
"""
import time
from solver3 import Builder, _Timeout, allocate_safe, solve_puzzle3
from verifier import verify_program, Invalid


def _price3(bd, t):
    """Exact 3-step plan for t, or None. A 3-step plan is: build u in
    <=2 steps (exact price), then one final step u -> t. Enumerate final
    step preimages u of t (one-op predecessors) and price each exactly."""
    S, lim = bd.S, bd.limit
    cands = set()
    for s in S:
        if t - s > 0: cands.add(t - s)
        if t + s <= lim: cands.add(t + s)
        if s > t: cands.add(s - t)
        if s and t % s == 0: cands.add(t // s)
        if t * s <= lim: cands.add(t * s)
        if t and s % t == 0: cands.add(s // t)
    for u in list(cands)[:40]:
        bd._check_time()
        if u <= 0 or u > lim or u in S:
            continue
        p = bd.price(u)
        if p is None:
            continue
        cost, steps = p
        if cost > 2:
            continue
        fin = bd._final_step(t, u)
        if fin:
            return (cost + 1, steps + [fin + (t,)])
    return None


def lower_bound_target(bd, t):
    """(L, plan or None): proven per-target lower bound and an exact plan
    achieving cost <=3 when one is found."""
    if t in bd.S:
        return (0, (0, []))
    if t in bd.F1:
        p = bd.price(t)
        return (1, p)
    p = bd.price(t)
    if p is not None:
        return (p[0], p)
    p3 = _price3(bd, t)
    if p3 is not None:
        return (3, p3)
    return (3, None)  # proven >=3 (no <=2 plan); no exact 3-plan found


def solve9(starting, targets, limit, deadline, incumbent_len=None):
    bd = Builder(starting, targets, limit, deadline)
    remaining = [t for t in targets if t not in bd.S]
    if not remaining:
        return bd.hist
    if 1 not in bd.S and starting:
        s0 = starting[0]
        bd.add_step("/", s0, s0, 1)
    U = incumbent_len if incumbent_len is not None else float("inf")
    try:
        while True:
            bd._check_time()
            remaining = [t for t in bd.targets if t not in bd.S]
            if not remaining:
                break
            # sound whole-set bound prune
            if len(bd.hist) + len(remaining) >= U:
                return None  # cannot strictly beat incumbent on this path
            # rank remaining targets by admissible bound, then exact cost
            best = None
            for t in remaining:
                bd._check_time()
                L, plan = lower_bound_target(bd, t)
                key = (L, plan[0] if plan else 99, t)
                if best is None or key < best[0]:
                    best = (key, t, plan)
            _, t, plan = best
            if plan is not None and plan[1]:
                for st in plan[1]:
                    bd.add_step(*st)
                continue
            if plan is not None and plan[0] == 0:
                continue
            # no exact <=3 plan for the cheapest-bound target: fall back to
            # solver3's mixed-radix build for this one target
            before = set(bd.S)
            try:
                bd.build_int(t)
            except RecursionError:
                return None
            if t not in bd.S:
                return None
            _ = before
    except _Timeout:
        return None
    return bd.hist


def solve_puzzle9(starting, targets, limit, time_budget=60, seed=0, incumbent_len=None):
    deadline = time.time() + time_budget
    best = None
    # witness B&B construction first, capped at 60% of budget (v1.1: v1's
    # unbounded price3 enumeration starved the fallback and blew the gate
    # budget on scored_0585 — deadline checks now inside _price3 too)
    wdeadline = time.time() + 0.6 * time_budget
    try:
        hist = solve9(starting, targets, limit, wdeadline, incumbent_len)
    except Exception:
        hist = None
    if hist is not None:
        try:
            prog = allocate_safe(starting, hist)
            r = verify_program(starting, targets, limit, prog)
            if r["valid"]:
                best = prog
        except Exception:
            pass
    # fallback: plain solver3 skeleton in remaining budget (verified)
    if time.time() < deadline:
        try:
            p3 = solve_puzzle3(starting, targets, limit,
                                time_budget=max(1, deadline - time.time()))
        except Exception:
            p3 = None
        if p3 is not None and (best is None or len(p3) < len(best)):
            best = p3
    return best
