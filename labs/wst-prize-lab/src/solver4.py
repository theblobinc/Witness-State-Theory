"""Solver v4: solver3 Builder + 3-step pricing + factor-aware fallback.

Witness/DUO framing: every Builder state is a witness state (S = defined
register values with typed status: in-S / in-F1 (1-step) / priced-2 / priced-3 /
unresolved; undefined vs exact-zero vs inadmissible kept distinct by the
verifier). Pricing is exact for costs <=3; fallback is a heuristic
construction whose output is only accepted after exact verification.
Improvements over v3:
- price() extends to cost 3 (preimage priced at 2, then a final step).
- fallback() chooses m by a real addition-chain cost estimate, considers
  m in F1 (1-step builds) as well as m in S, and tries direct factorisation
  t = a*b (+/- r) when a factor pair is cheaper than the mixed-radix route.
- main loop: when no target prices <=2, try price3 on the smallest few
  remaining targets before falling back.
"""
import sys, time
sys.path.insert(0, ".")
from solver3 import Builder, _Timeout, allocate_safe
from verifier import verify_program, Invalid

def chain_cost(n, S):
    """Approx cost to build n from S by binary addition chain (1 already in S)."""
    if n in S: return 0
    if n <= 1: return 0
    return n.bit_length() - 1 + bin(n).count("1") - 1 + 1  # doublings + adds, rough

class Builder4(Builder):
    def price3(self, t):
        """Exact cost-3 construction or None. Preimage u priced at 2."""
        S, lim = self.S, self.limit
        cands = set()
        for s in S:
            if t - s > 0: cands.add(t - s)
            if t + s <= lim: cands.add(t + s)
            if s > t: cands.add(s - t)
            if s > 1 and t % s == 0: cands.add(t // s)
            if t * s <= lim: cands.add(t * s)
            if t and s % t == 0: cands.add(s // t)
        tried = 0
        for u in cands:
            if u in S or u <= 0 or u > lim: continue
            if u in self.F1: continue  # that would be cost <=2, already priced
            r2 = self._price2(u)
            if r2:
                fin = self._final_step(t, u)
                if fin:
                    return (3, r2[1] + [fin + (t,)])
            tried += 1
            if tried > 40: break
        return None

    def fallback(self, t):
        self._check_time()
        S, lim = self.S, self.limit
        best = None  # (est, kind, payload)
        # direct factorisation t = a*b, a<=b, both buildable
        a = 2
        while a * a <= t:
            if t % a == 0:
                b = t // a
                est = chain_cost(a, S) + chain_cost(b, S) + 1
                if best is None or est < best[0]: best = (est, "fact", (a, b))
            a += 1
            if a > 5000: break
        # mixed radix with m in S or F1
        mcands = [m for m in S if m >= 2] + [m for m in self.F1 if m >= 2][:60]
        for m in mcands:
            q, r = divmod(t, m)
            if q < 1: continue
            base = 0 if m in S else 1
            est = base + chain_cost(q, S) + (chain_cost(r, S) if r else 0) + 1 + (1 if r else 0)
            if best is None or est < best[0]: best = (est, "radix", (m, q, r, +1))
            if (q + 1) * m <= lim:
                r2 = (q + 1) * m - t
                if r2 > 0:
                    est2 = base + chain_cost(q + 1, S) + chain_cost(r2, S) + 2
                    if est2 < best[0]: best = (est2, "radix", (m, q + 1, r2, -1))
        if best is None: return False
        kind = best[1]
        if kind == "fact":
            a, b = best[2]
            self.build_int(a); self.build_int(b)
            self.add_step("*", a, b, t)
            return t in self.S
        m, q, r, sign = best[2]
        if m not in self.S:
            st = self.find_step(m)
            if not st: return False
            self.add_step(st[0], st[1], st[2], m)
        self.build_int(q)
        if r: self.build_int(r)
        qm = q * m
        if sign > 0:
            if r == 0: self.add_step("*", q, m, t)
            else:
                self.add_step("*", q, m, qm); self.add_step("+", qm, r, t)
        else:
            self.add_step("*", q, m, qm); self.add_step("-", qm, r, t)
        return t in self.S

def solve4(starting, targets, limit, time_budget=60, base_max=12):
    deadline = time.time() + time_budget
    b = Builder4(starting, targets, limit, deadline)
    remaining = [t for t in targets if t not in b.S]
    try:
        if remaining and 1 not in b.S and starting:
            s0 = starting[0]
            b.add_step("/", s0, s0, 1)
        for n in range(2, base_max + 1):
            if n <= limit and n not in b.S:
                try: b.build_int(n)
                except RecursionError: pass
        while remaining:
            b._check_time()
            best_t, best_r = None, None
            for t in remaining:
                r = b.price(t)
                if r and (best_r is None or r[0] < best_r[0]):
                    best_t, best_r = t, r
                    if r[0] <= 1: break
            if best_r is not None:
                for st in best_r[1]: b.add_step(*st)
                remaining.remove(best_t)
                continue
            # try exact 3-step pricing on the smallest few remaining
            done = False
            for t in sorted(remaining)[:4]:
                r3 = b.price3(t)
                if r3:
                    for st in r3[1]: b.add_step(*st)
                    remaining = [x for x in remaining if x not in b.S]
                    done = True
                    break
            if done: continue
            t = min(remaining)
            if not b.fallback(t):
                return None
            remaining = [x for x in remaining if x not in b.S]
    except (_Timeout, RecursionError):
        return None
    return b.hist

def solve_puzzle4(starting, targets, limit, time_budget=60, base_max=12):
    hist = solve4(starting, targets, limit, time_budget=time_budget, base_max=base_max)
    if hist is None: return None
    if not hist: return []
    try:
        prog = allocate_safe(starting, hist)
    except Invalid:
        return None
    try:
        r = verify_program(starting, targets, limit, prog)
    except Invalid:
        return None
    return prog if r["valid"] else None
