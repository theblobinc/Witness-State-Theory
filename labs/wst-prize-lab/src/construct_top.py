"""Top-300 direct-construction attack (WS3, pace directive + acceleration review item C).

From-scratch per-puzzle constructor with the three named frontier methods:
(1) multi-target addition chains — one shared arithmetic DAG across ALL of a
    puzzle's targets (recipes share intermediates by construction);
(2) joint factorization across targets — the helper set is built from the
    divisors of ALL targets jointly, so shared factors are built once;
(3) simultaneous quotient-remainder synthesis — v = q*d + r recipes compete
    with factor/sum/difference recipes in one memoized cost search.
ML/router factorisation tuples, when available, enter as extra factor-pair
candidates (candidate generation only). The 0858-family Solver-7 return is
folded in as an expanded predecessor (reverse-decomposition) candidate set
for puzzles of that family. Exact verifier is ground truth; only
strictly-shorter verified programs are exported (diff-only import).

Gate: --ids file with puzzle ids, --budget seconds per puzzle.
Writes results/<tag>_construct.json + workers/import-<tag>.csv (improved rows).
"""
import argparse, csv, json, os, sys, time
from math import isqrt

LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, LAB + "/src")
from verifier import verify_program  # noqa: E402

csv.field_size_limit(1 << 24)


def _rho(n):
    """Pollard's rho: one nontrivial factor of n (n composite), deterministic seeds."""
    if n % 2 == 0:
        return 2
    if n % 3 == 0:
        return 3
    import random as _r
    rng = _r.Random(0xC0FFEE ^ n)
    while True:
        x = rng.randrange(2, n)
        c = rng.randrange(1, n)
        y = x
        d = 1
        while d == 1:
            x = (x * x + c) % n
            y = (y * y + c) % n
            y = (y * y + c) % n
            d = __import__("math").gcd(abs(x - y), n)
        if d != n:
            return d


def _factor_into(n, acc):
    if n == 1:
        return
    # trial division by small primes first
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            acc.append(p)
            _factor_into(n // p, acc)
            return
    # deterministic Miller-Rabin for 64-bit
    def is_prob_prime(m):
        if m < 2:
            return False
        for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
            if m % p == 0:
                return m == p
        d = m - 1
        r = 0
        while d % 2 == 0:
            d //= 2
            r += 1
        for a in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
            if a % m == 0:
                continue
            x = pow(a, d, m)
            if x in (1, m - 1):
                continue
            for _ in range(r - 1):
                x = x * x % m
                if x == m - 1:
                    break
            else:
                return False
        return True
    if is_prob_prime(n):
        acc.append(n)
        return
    d = _rho(n)
    _factor_into(d, acc)
    _factor_into(n // d, acc)


def divisors(v):
    if v <= 1:
        return [1] if v == 1 else []
    acc = []
    _factor_into(v, acc)
    from collections import Counter
    cnt = Counter(acc)
    ds = [1]
    for p, e in cnt.items():
        ds = [d * p ** k for d in ds for k in range(e + 1)]
    return ds


class Constructor:
    def __init__(self, starting, targets, limit, budget_s, family=None, tuple_hints=None):
        self.starting = list(starting)
        self.start_set = set(starting)
        self.targets = list(targets)
        self.limit = limit
        self.deadline = time.time() + budget_s
        self.family = family
        self.nodes = 0
        self.fail_reason = None
        # joint helper set: divisors of ALL targets (joint factorization)
        helpers = set(self.start_set)
        for t in self.targets:
            helpers.update(divisors(t))
        # small chain seeds
        helpers.update(range(1, 17))
        self.helpers = sorted(h for h in helpers if 0 < h <= limit)
        self.tuple_hints = tuple_hints or {}  # value -> [(a, b), ...] factor pairs from ML tuples
        self.cost = {}
        self.recipe = {}
        for v in self.start_set:
            self.cost[v] = 0
            self.recipe[v] = None
        if self.start_set:
            x = self.starting[0]
            if 1 not in self.cost:
                self.cost[1] = 1
                self.recipe[1] = ("/", x, x)

    def c(self, v, depth):
        """Memoized minimal recipe cost for value v (instruction count of its DAG,
        shared subrecipes counted once per value, not per use)."""
        if v in self.cost:
            return self.cost[v]
        if depth <= 0 or time.time() > self.deadline:
            return None
        self.nodes += 1
        if self.nodes > 400000:
            return None
        best = None
        best_r = None

        def consider(r, *parts):
            nonlocal best, best_r
            tot = 1
            for p in parts:
                cp = self.c(p, depth - 1)
                if cp is None:
                    return
                tot += cp
            if best is None or tot < best:
                best, best_r = tot, r

        # (2) factor pairs (incl. ML tuple hints first)
        for (a, b) in self.tuple_hints.get(v, []):
            if a * b == v and a <= self.limit and b <= self.limit:
                consider(("*", a, b), a, b)
        for d in divisors(v):
            if d > 1 and d < v:
                consider(("*", d, v // d), d, v // d)
        # (3) quotient-remainder: v = q*d + r, d from joint helpers
        for d in self.helpers:
            if d <= 1 or d >= v:
                continue
            q, r = divmod(v, d)
            if q >= 1 and r >= 1 and q <= self.limit:
                consider(("qr", q, d, r), q, d, r)
        # (1) sum / difference with helpers (shared-DAG edges)
        for w in self.helpers:
            if w >= v:
                continue
            consider(("+", v - w, w), v - w, w)
            if v + w <= self.limit:
                consider(("-", v + w, w), v + w, w)
        # 0858-family feeder: expanded reverse predecessors (v +/- pool products)
        if self.family == "0858":
            for w in self.helpers:
                if w <= 1:
                    continue
                if v % w == 0:
                    continue
                q = v // w
                if q >= 2:
                    r = v - q * w
                    if r >= 1:
                        consider(("qr", q, w, r), q, w, r)
        if best is not None:
            self.cost[v] = best
            self.recipe[v] = best_r
        return best

    def plan(self):
        """Order targets by recipe cost; return emission order of values."""
        scored = []
        for t in set(self.targets):
            cst = self.c(t, 6)
            scored.append((cst if cst is not None else 10 ** 9, t))
        scored.sort()
        return [t for _, t in scored]

    def emit(self, order):
        """Emit instructions for the planned values with register allocation."""
        prog = []
        reg_of = {}
        free = []
        next_reg = 0
        for i, v in enumerate(self.starting):
            reg_of[v] = i
            next_reg = i + 1
        # use counts over the whole plan (recipes expanded)
        uses = {}

        def count_uses(v, seen):
            if v in seen or v not in self.recipe or self.recipe[v] is None:
                return
            seen.add(v)
            r = self.recipe[v]
            parts = r[1:] if r[0] != "qr" else (r[1], r[2], r[3])
            for p in parts:
                uses[p] = uses.get(p, 0) + 1
                count_uses(p, seen)

        for t in order:
            count_uses(t, set())
        alive = set(reg_of)

        def alloc():
            nonlocal next_reg
            if free:
                return free.pop()
            if next_reg >= 48:
                self.fail_reason = "registers_exhausted"
                return None
            r = next_reg
            next_reg += 1
            return r

        def release(v):
            if uses.get(v, 0) <= 0 and v in reg_of and v not in self.start_set:
                r = reg_of.pop(v)
                free.append(r)
                alive.discard(v)

        sys.setrecursionlimit(10000)

        def ensure(v):
            if v in reg_of:
                return reg_of[v]
            r = self.recipe.get(v)
            if r is None:
                return None
            if r[0] == "qr":
                _, q, d, rem = r
                rq, rd, rr = ensure(q), ensure(d), ensure(rem)
                if None in (rq, rd, rr):
                    return None
                out = alloc()
                if out is None:
                    return None
                prog.append(["*", rq, rd, out])
                tmp = out
                out2 = alloc()
                if out2 is None:
                    return None
                prog.append(["+", tmp, rr, out2])
                reg_of[v] = out2
                alive.add(v)
                for p in (q, d, rem):
                    uses[p] -= 1
                    release(p)
                return out2
            op, x, y = r
            rx, ry = ensure(x), ensure(y)
            if rx is None or ry is None:
                return None
            out = alloc()
            if out is None:
                return None
            prog.append([op, rx, ry, out])
            reg_of[v] = out
            alive.add(v)
            for p in (x, y):
                uses[p] = uses.get(p, 0) - 1
                release(p)
            return out

        for t in order:
            if self.recipe.get(t) is None:
                self.fail_reason = "no_recipe:%s" % t
                return None
            if ensure(t) is None:
                self.fail_reason = self.fail_reason or "ensure_failed:%s" % t
                return None
        return prog


def load_puzzles():
    puz = {}
    with open(LAB + "/data/puzzles.csv", newline="") as fh:
        for row in csv.DictReader(fh):
            puz[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]),
                              int(row["value_limit"]))
    return puz


def load_incumbent():
    inc = {}
    with open(LAB + "/results/submission_best.csv", newline="") as fh:
        for row in csv.DictReader(fh):
            inc[row["id"]] = json.loads(row["program"])
    return inc


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ids", required=True)
    ap.add_argument("--budget", type=float, default=30.0)
    ap.add_argument("--tag", required=True)
    ap.add_argument("--families", default=None)  # json: pid -> family label
    args = ap.parse_args()
    ids = [ln.strip() for ln in open(args.ids) if ln.strip()]
    fam = json.load(open(args.families)) if args.families else {}
    puz = load_puzzles()
    inc = load_incumbent()
    out = {"tag": args.tag, "budget": args.budget, "rows": []}
    improved = []
    t_all = time.time()
    cpu_all = time.process_time()
    for pid in ids:
        s, t, m = puz[pid]
        t0 = time.time()
        c0 = time.process_time()
        ctor = Constructor(s, t, m, args.budget, family=fam.get(pid))
        order = ctor.plan()
        prog = ctor.emit(order)
        ok = False
        if prog is not None:
            try:
                r = verify_program(s, t, m, prog)
                ok = bool(r["valid"]) and r["steps"] == len(prog)
            except Exception:
                ok = False
        rec = {"id": pid, "incumbent_len": len(inc[pid]),
               "constructed_len": len(prog) if prog is not None else None,
               "fail_reason": ctor.fail_reason,
               "valid": ok, "wall_s": round(time.time() - t0, 2),
               "cpu_s": round(time.process_time() - c0, 2), "nodes": ctor.nodes}
        if ok and len(prog) < len(inc[pid]):
            rec["saved"] = len(inc[pid]) - len(prog)
            improved.append((pid, prog))
        out["rows"].append(rec)
        print(pid, rec, flush=True)
    out["improved"] = len(improved)
    out["saved"] = sum(len(inc[p]) - len(pr) for p, pr in improved)
    out["wall_total_s"] = round(time.time() - t_all, 1)
    out["cpu_total_s"] = round(time.process_time() - cpu_all, 1)
    if out["cpu_total_s"] > 0:
        out["saved_per_cpu_hour"] = round(out["saved"] / (out["cpu_total_s"] / 3600.0), 1)
    with open(LAB + "/results/%s_construct.json" % args.tag, "w") as fh:
        json.dump(out, fh, indent=1)
    if improved:
        with open(LAB + "/workers/import-%s.csv" % args.tag, "w", newline="") as fh:
            w = csv.writer(fh)
            w.writerow(["id", "program"])
            for pid, prog in improved:
                w.writerow([pid, json.dumps(prog, separators=(",", ":"))])
    print("SUMMARY", json.dumps({k: out[k] for k in ("improved", "saved", "wall_total_s", "cpu_total_s")}), flush=True)


if __name__ == "__main__":
    main()
