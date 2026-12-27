"""Solver v2: greedy backward construction.
Maintain a set S of available values (starting + built). For each target, find a
short construction by backward decomposition: v = a op b where a,b are in S or
recursively constructible within a depth budget. Memo is keyed by (v, depth,
frozenset(S)) so cached results never leak across different value sets.
Targets are taken cheapest-first; on a stall, depth escalates and then a useful
intermediate (a proper divisor of a remaining target) is built instead.
Output: value-form history [(op, va, vb, res)] for solver.allocate + verifier.
"""
import math, random, sys, time
sys.path.insert(0, ".")
from solver import allocate, dce
from verifier import verify_program, Invalid

_rng = random.Random(12345)

def _is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d = n - 1; r = 0
    while d % 2 == 0: d //= 2; r += 1
    for a in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        if a % n == 0: continue
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(r - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def _rho(n):
    if n % 2 == 0: return 2
    if n % 3 == 0: return 3
    while True:
        c = _rng.randrange(1, n)
        f = lambda x: (x * x + c) % n
        x = _rng.randrange(n); y = x; d = 1
        while d == 1:
            x = f(x); y = f(f(y)); d = math.gcd(abs(x - y), n)
        if d != n: return d

def _factor(n, out):
    if n == 1: return
    if _is_prime(n): out.append(n); return
    d = _rho(n); _factor(d, out); _factor(n // d, out)

def divisors_simple(v):
    if v <= 1: return {1} if v == 1 else set()
    fac = []
    _factor(v, fac)
    ds = {1}
    for p in fac:
        ds = ds | {d * p for d in list(ds)}
    return ds

class _Timeout(Exception):
    pass

_DEADLINE = [None]
_CALLS = [0]

def build(v, S, limit, depth, memo):
    """(cost, steps) to construct v given frozenset S, or None. Steps use only
    values in S or produced by earlier steps in the same list."""
    if v in S:
        return (0, [])
    if v <= 0 or v > limit or depth == 0:
        return None
    _CALLS[0] += 1
    if _DEADLINE[0] is not None and _CALLS[0] % 2048 == 0 and time.time() > _DEADLINE[0]:
        raise _Timeout()
    key = (v, depth, S)
    if key in memo:
        return memo[key]
    best = None
    def consider(cs):
        nonlocal best
        if cs is not None and (best is None or cs[0] < best[0]):
            best = cs
    # multiplication: v = a * b over factor pairs
    for a in divisors_simple(v):
        if a == 1 or a == v:
            continue
        b = v // a
        ca = (0, []) if a in S else build(a, S, limit, depth - 1, memo)
        if ca is None: continue
        S2 = S | {s[3] for s in ca[1]}
        cb = (0, []) if b in S2 else build(b, S2, limit, depth - 1, memo)
        if cb is None: continue
        consider((ca[0] + cb[0] + 1, ca[1] + cb[1] + [("*", a, b, v)]))
        if best and best[0] == 1: break
    if not (best and best[0] == 1):
        # addition: one operand from S, other = v - a (in S or constructible)
        for a in S:
            if a >= v: continue
            b = v - a
            if b in S:
                consider((1, [("+", a, b, v)])); break
            if depth > 1:
                cb = build(b, S, limit, depth - 1, memo)
                if cb is not None:
                    consider((cb[0] + 1, cb[1] + [("+", a, b, v)]))
        # subtraction: v = a - b, a = v + b for b in S
        if not (best and best[0] == 1):
            for b in S:
                a = v + b
                if a > limit: continue
                if a in S:
                    consider((1, [("-", a, b, v)])); break
                if depth > 1:
                    ca = build(a, S, limit, depth - 1, memo)
                    if ca is not None:
                        consider((ca[0] + 1, ca[1] + [("-", a, b, v)]))
        # division: v = a / b, a = v * b for b in S
        if not (best and best[0] == 1):
            for b in S:
                if b == 1: continue
                a = v * b
                if a > limit: continue
                if a in S:
                    consider((1, [("/", a, b, v)])); break
                if depth > 1:
                    ca = build(a, S, limit, depth - 1, memo)
                    if ca is not None:
                        consider((ca[0] + 1, ca[1] + [("/", a, b, v)]))
    memo[key] = best
    return best

def solve2(starting, targets, limit, depth=3, time_budget=120, verbose=False):
    _DEADLINE[0] = time.time() + time_budget
    _CALLS[0] = 0
    S = frozenset(starting)
    remaining = [t for t in targets if t not in S]
    hist = []
    memo = {}
    try:
        while remaining:
            best_t, best_r = None, None
            for t in remaining:
                r = build(t, S, limit, depth, memo)
                if r is not None and (best_r is None or r[0] < best_r[0]):
                    best_t, best_r = t, r
                    if r[0] <= 1: break
            if best_r is None:
                # escalate depth for the first remaining target
                for d in (depth + 1, depth + 2):
                    r = build(remaining[0], S, limit, d, memo)
                    if r is not None:
                        best_t, best_r = remaining[0], r
                        break
            if best_r is None:
                # build a useful intermediate: largest proper divisor of a
                # remaining target that is itself buildable
                placed = False
                for t in remaining:
                    divs = sorted((d for d in divisors_simple(t) if d != 1 and d != t and d not in S), reverse=True)
                    for m in divs[:6]:
                        r = build(m, S, limit, depth, memo)
                        if r is not None:
                            best_t, best_r, placed = t, (r[0], r[1]), True
                            break
                    if placed: break
                if not placed:
                    return None
                for step in best_r[1]:
                    hist.append(step); S = S | {step[3]}
                continue
            for step in best_r[1]:
                hist.append(step); S = S | {step[3]}
            remaining.remove(best_t)
            if verbose:
                print("built", best_t, "cost", best_r[0], "steps", len(hist), "left", len(remaining))
    except _Timeout:
        return None
    return hist

def solve_puzzle2(starting, targets, limit, depth=3, do_dce=True, time_budget=120):
    hist = solve2(starting, targets, limit, depth=depth, time_budget=time_budget)
    if hist is None:
        return None
    if not hist:
        return []
    prog = allocate(starting, hist)
    try:
        r = verify_program(starting, targets, limit, prog)
    except Invalid:
        return None
    if not r["valid"]:
        return None
    if do_dce and len(prog) <= 300:
        prog = dce(starting, targets, limit, prog)
    return prog
