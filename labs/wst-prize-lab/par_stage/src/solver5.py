"""Solver v5: multi-restart randomized solver3 (portfolio config s5).

Rationale (run 10): the deterministic portfolio (s3, s4b12, s4b20) at <=60 s
budgets stopped improving both the hardest puzzles and mid-length puzzles —
it always walks the same greedy path. solver3's greedy loop has three
arbitrary deterministic choices: (1) among equal-cost targets it takes the
first in list order, (2) the fallback always takes the smallest remaining
target, (3) the shared base is fixed at 2..12. Different choices produce
different shared intermediates and different total lengths. solver5 samples
those choices with a seeded RNG and keeps the shortest VERIFIED program
across restarts within the total budget. Soundness is unchanged: every
candidate passes the exact verifier inside solve_puzzle3's allocate path
(re-checked here) and the chunk runner re-verifies before accepting.
"""
import random, time
from solver3 import Builder, _Timeout, allocate_safe
from verifier import verify_program, Invalid


def solve5_hist(starting, targets, limit, deadline, rng, base_max):
    b = Builder(starting, targets, limit, deadline)
    remaining = [t for t in targets if t not in b.S]
    try:
        if remaining and 1 not in b.S and starting:
            s0 = starting[0]
            b.add_step("/", s0, s0, 1)
        for n in range(2, base_max + 1):
            if n <= limit and n not in b.S:
                try:
                    b.build_int(n)
                except RecursionError:
                    pass
        while remaining:
            b._check_time()
            priced = []
            best_cost = None
            for t in remaining:
                r = b.price(t)
                if r:
                    if best_cost is None or r[0] < best_cost:
                        best_cost, priced = r[0], [(t, r)]
                    elif r[0] == best_cost:
                        priced.append((t, r))
                    if best_cost == 0:
                        break
            if priced:
                t, r = priced[rng.randrange(len(priced))]
                for st in r[1]:
                    b.add_step(*st)
                remaining.remove(t)
                continue
            # fallback: random choice among the 4 smallest remaining targets
            pool = sorted(remaining)[:4]
            t = pool[rng.randrange(len(pool))]
            if not b.fallback(t):
                return None
            remaining = [x for x in remaining if x not in b.S]
    except (_Timeout, RecursionError):
        return None
    return b.hist


def solve_puzzle5(starting, targets, limit, time_budget=60, seed=0):
    """Run seeded restarts until the budget is spent; return shortest verified."""
    deadline = time.time() + time_budget
    rng_master = random.Random(seed)
    best = None
    bases = [12, 8, 16, 20, 6, 24, 10, 14]
    attempt = 0
    while time.time() < deadline:
        per = min(deadline - time.time(), max(5.0, time_budget / 5.0))
        rng = random.Random(rng_master.randrange(1 << 30))
        base_max = bases[attempt % len(bases)]
        attempt += 1
        try:
            hist = solve5_hist(starting, targets, limit,
                               time.time() + per, rng, base_max)
        except Exception:
            hist = None
        if not hist:
            if hist == []:
                return []
            # a failed/timed-out attempt still consumed time; loop re-checks budget
            if time.time() >= deadline:
                break
            continue
        try:
            prog = allocate_safe(starting, hist)
            r = verify_program(starting, targets, limit, prog)
        except Invalid:
            continue
        if r["valid"] and (best is None or len(prog) < len(best)):
            best = prog
        if attempt >= 40:
            break
    return best
