"""Solver v3: target-directed greedy construction.

Design (redesign after v2's memo/escalation regression):
- Maintain available value set S and a 1-step forward closure F1 (values
  constructible in one operation from S), updated incrementally.
- Each round, every remaining target is priced exactly: 0 (in S), 1 (in F1),
  or 2 (some one-op preimage of the target lies in F1). Cheapest target first.
- Fallback for targets with no <=2-step construction: mixed-radix build
  t = q*m +/- r with m in S, where q and r are built by a binary addition
  chain from S (1 is built first via x/x). All intermediates <= value_limit
  are enforced (the minus variant is skipped if (q+1)*m would overflow).
- Output is a value-form history for solver.allocate; the caller verifies.
"""
import sys, time
sys.path.insert(0, ".")
from solver import allocate
from verifier import verify_program, Invalid

class _Timeout(Exception):
    pass

class Builder:
    def __init__(self, starting, targets, limit, deadline):
        self.limit = limit
        self.deadline = deadline
        self.S = set(starting)
        self.hist = []
        self.F1 = set()
        self.targets = set(targets)
        self._rebuild_f1()

    def _check_time(self):
        if time.time() > self.deadline:
            raise _Timeout()

    def _f1_add_pairs(self, new_vals):
        S, lim, F1 = self.S, self.limit, self.F1
        for a in new_vals:
            for b in S:
                r = a + b
                if r <= lim and r not in S: F1.add(r)
                r = a * b
                if r <= lim and r not in S: F1.add(r)
                if a > b: F1.add(a - b)
                elif b > a: F1.add(b - a)
                if b and a % b == 0 and a // b not in S: F1.add(a // b)
                if a and b % a == 0 and b // a not in S: F1.add(b // a)

    def _rebuild_f1(self):
        self.F1 = set()
        vals = list(self.S)
        # full pair closure over current S (used once at init / after big adds)
        S, lim, F1 = self.S, self.limit, self.F1
        for i, a in enumerate(vals):
            for b in vals[i:]:
                r = a + b
                if r <= lim and r not in S: F1.add(r)
                r = a * b
                if r <= lim and r not in S: F1.add(r)
                if a > b: F1.add(a - b)
                elif b > a: F1.add(b - a)
                if b and a % b == 0: F1.add(a // b)
                if a and b % a == 0: F1.add(b // a)
        F1 -= S

    def add_step(self, op, a, b, r):
        if r in self.S:
            return  # value already available; step would be redundant
        self.hist.append((op, a, b, r))
        if r not in self.S:
            self.S.add(r)
            self.F1.discard(r)
            self._f1_add_pairs([r])

    def find_step(self, u):
        """One (op, a, b) with both operands in S producing u, or None."""
        S, lim = self.S, self.limit
        if u <= 0 or u > lim or u in S: return None
        for a in S:
            if u - a in S: return ("+", a, u - a)
        for a in S:
            if a - u in S: return ("-", a, a - u)
        # division: a / b = u  <=>  a = u * b, both in S
        for b in S:
            if b and u * b <= lim and (u * b) in S: return ("/", u * b, b)
        # multiplication: u = s * (u/s) with both in S
        for s in S:
            if s > 1 and u % s == 0 and (u // s) in S: return ("*", s, u // s)
        return None

    def _price2(self, t):
        S, lim = self.S, self.limit
        cands = set()
        for s in S:
            if t - s > 0: cands.add(t - s)
            if t + s <= lim: cands.add(t + s)
            if s > t: cands.add(s - t)
            if t % s == 0: cands.add(t // s)
            if t * s <= lim: cands.add(t * s)
            if s % t == 0: cands.add(s // t)
        for u in cands:
            if u in self.S or u <= 0 or u > lim or u not in self.F1: continue
            st = self.find_step(u)
            if st:
                fin = self._final_step(t, u)
                if fin: return (2, [st + (u,), fin + (t,)])
        return None

    def price(self, t):
        """(cost, steps) exact for cost <= 2, else None."""
        if t in self.S: return (0, [])
        if t not in self.F1: return self._price2(t)
        st = self.find_step(t)
        if st: return (1, [st + (t,)])
        S, lim = self.S, self.limit
        cands = set()
        for s in S:
            if t - s > 0: cands.add(t - s)
            if t + s <= lim: cands.add(t + s)
            if s > t: cands.add(s - t)
            if t % s == 0: cands.add(t // s)
            if t * s <= lim: cands.add(t * s)
            if s % t == 0: cands.add(s // t)
        for u in cands:
            if u in self.S or u <= 0 or u > lim or u not in self.F1: continue
            st = self.find_step(u)
            if st:
                # final step from (u, s) for some s in S: find it
                fin = self._final_step(t, u)
                if fin: return (2, [st + (u,), fin + (t,)])
        return None

    def _final_step(self, t, u):
        S, lim = self.S, self.limit
        for s in S:
            if u + s == t: return ("+", u, s)
            if s + u == t: return ("+", s, u)
            if u - s == t: return ("-", u, s)
            if s - u == t: return ("-", s, u)
            if u * s == t: return ("*", u, s)
            if s != 0 and u % s == 0 and u // s == t: return ("/", u, s)
            if u != 0 and s % u == 0 and s // u == t: return ("/", s, u)
        return None

    def build_int(self, n):
        """Binary addition chain for n using S (assumes 1 in S or n in S/F1)."""
        if n in self.S: return
        st = self.find_step(n) if n in self.F1 else None
        if st:
            self.add_step(st[0], st[1], st[2], n); return
        if n % 2 == 0:
            self.build_int(n // 2)
            self.add_step("+", n // 2, n // 2, n)
        else:
            self.build_int(n - 1)
            self.add_step("+", n - 1, 1, n)

    def fallback(self, t):
        """Mixed-radix construction of one stubborn target. Returns True on success."""
        self._check_time()
        best = None
        for m in self.S:
            if m < 2: continue
            q, r = divmod(t, m)
            if q < 1: continue
            est = (q.bit_length() + bin(q).count("1") + r.bit_length() + bin(r).count("1"))
            if best is None or est < best[0]: best = (est, m, q, r, +1)
            r2 = (q + 1) * m - t
            if r2 > 0 and (q + 1) * m <= self.limit:
                est2 = (q + 1).bit_length() + bin(q + 1).count("1") + r2.bit_length() + bin(r2).count("1")
                if est2 < best[0]: best = (est2, m, q + 1, r2, -1)
        if best is None: return False
        _, m, q, r, sign = best
        self.build_int(q)
        if r: self.build_int(r)
        qm = q * m
        if sign > 0:
            if r == 0:
                self.add_step("*", q, m, t)
            else:
                self.add_step("*", q, m, qm)
                self.add_step("+", qm, r, t)
        else:
            self.add_step("*", q, m, qm)
            self.add_step("-", qm, r, t)
        return t in self.S

def solve3(starting, targets, limit, time_budget=60):
    deadline = time.time() + time_budget
    b = Builder(starting, targets, limit, deadline)
    remaining = [t for t in targets if t not in b.S]
    try:
        if remaining and 1 not in b.S and starting:
            s0 = starting[0]
            b.add_step("/", s0, s0, 1)
        # small shared base 2..12 via chain (cheap, unlocks many 2-step builds)
        for n in range(2, 13):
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
                for st in best_r[1]:
                    b.add_step(*st)
                remaining.remove(best_t)
                continue
            # no <=2-step target: fallback on the smallest remaining target
            t = min(remaining)
            if not b.fallback(t):
                return None
            remaining = [x for x in remaining if x not in b.S]
    except (_Timeout, RecursionError):
        return None
    return b.hist

def allocate_safe(starting, hist):
    """Register allocation with Belady eviction + on-demand recomputation.
    Starting registers are pinned (they have no defining step). Any other
    evicted value can be recomputed from its defining step in the history."""
    import bisect
    def_step = {}
    for op, a, b, r in hist:
        def_step[r] = (op, a, b)
    uses = {}
    for i, (op, a, b, r) in enumerate(hist):
        uses.setdefault(a, []).append(i)
        if b != a: uses.setdefault(b, []).append(i)
    regs = [None] * 48
    reg_of = {}
    pinned = set()
    for i, v in enumerate(starting):
        regs[i] = v; reg_of[v] = i; pinned.add(i)
    prog = []
    sys.setrecursionlimit(10000)

    def next_use(v, i):
        lst = uses.get(v, [])
        j = bisect.bisect_right(lst, i)
        return lst[j] if j < len(lst) else 10 ** 9

    def alloc_reg(protected, cur_i):
        for i, v in enumerate(regs):
            if v is None: return i
        best, best_nu = None, -1
        for i, v in enumerate(regs):
            if i in pinned or i in protected: continue
            nu = next_use(v, cur_i)
            if nu > best_nu: best, best_nu = i, nu
        if best is None: raise Invalid("no evictable register")
        if reg_of.get(regs[best]) == best: del reg_of[regs[best]]
        regs[best] = None
        return best

    def ensure(v, protected, cur_i, depth=0):
        if v in reg_of: return reg_of[v]
        if depth > 200: raise Invalid("recompute too deep")
        op, a, b = def_step[v]
        ra = ensure(a, protected, cur_i, depth + 1)
        rb = ensure(b, protected | {ra}, cur_i, depth + 1)
        if reg_of.get(a) != ra: ra = ensure(a, protected | {rb}, cur_i, depth + 1)
        d = alloc_reg(protected | {ra, rb}, cur_i)
        prog.append([op, ra, rb, d])
        regs[d] = v; reg_of[v] = d
        return d

    for i, (op, a, b, r) in enumerate(hist):
        ra = ensure(a, set(), i)
        rb = ensure(b, {ra}, i)
        if reg_of.get(a) != ra: ra = ensure(a, {rb}, i)
        d = alloc_reg({ra, rb}, i)
        prog.append([op, ra, rb, d])
        regs[d] = r; reg_of[r] = d
    return prog

def solve_puzzle3(starting, targets, limit, time_budget=60):
    hist = solve3(starting, targets, limit, time_budget=time_budget)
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
