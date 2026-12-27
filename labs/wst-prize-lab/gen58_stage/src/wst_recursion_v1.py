"""WST recursive self-referential re-derivation search (2026-12-23).

Hugh's directive: the solver should "use WST to recursively and self
referentially find better solutions". This pass treats the incumbent
program itself as the witness pool:

- The program is lifted to an SSA DAG. Every node is a witnessed state:
  (value, op, operand nodes, instruction cost) -- nothing about how a
  value was reached is discarded.
- For every node we search for a CHEAPER derivation of the same value
  whose operands are other nodes of the SAME program (self-reference),
  recursively: accepted substitutions change the pool, and the search
  re-runs over the new pool to a fixpoint.
- Acceptance is by exact cone accounting: a substitution is taken only
  if the set of nodes reachable from the targets strictly shrinks
  (the old derivation's exclusive cone dies), never on a heuristic price.
- Moves: M1 one-op re-derivation from any two pool nodes; M2 two-op
  re-derivation through one fresh intermediate (additive split with a
  pool factorization, or pool divisor with an additive split); M3
  signed-digit addition-chain replacement of an exclusive constant
  multiplication cone.
- The rewritten DAG is re-linearized with a liveness register allocator
  (48 registers) and the emitted program is accepted only if the lab's
  exact verifier passes it AND it is strictly shorter than the incumbent.

Differs from killed lines: Solver 10v2 re-synthesized windows with the
solver3 Builder (<=2-step pricing) from pre-window state; Gen 48 repaired
small obligation windows by value-set BFS; Gen 49 only dropped duplicate
live values. Here the pool is the whole program's witness DAG, moves are
algebraic re-derivations (different expression, same value), and the
accounting is global cone death, not a local price.
"""
import csv
import json
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from verifier import verify_program, load_submission_csv, Invalid  # noqa: E402

LAB = Path(__file__).resolve().parent.parent
GOAL = LAB.parent
SEED = 20261223
NREG = 48


def load_puzzles():
    csv.field_size_limit(1 << 24)
    puz = {}
    with open(GOAL / "kaggle-data" / "puzzles.csv", newline="") as f:
        for row in csv.DictReader(f):
            puz[row["id"]] = (json.loads(row["starting_values"]),
                              json.loads(row["targets"]),
                              int(row["value_limit"]))
    return puz


# ---------------------------------------------------------------- DAG ----
class Dag:
    def __init__(self, starting, targets, limit, program):
        self.limit = limit
        self.target_set = set(targets)
        self.op = []      # 'start' or one of +-*/
        self.a = []       # child node idx or -1
        self.b = []
        self.val = []
        reg2node = {}
        for i, v in enumerate(starting):
            reg2node[i] = len(self.val)
            self.op.append("start"); self.a.append(-1); self.b.append(-1)
            self.val.append(v)
        self.n_start = len(starting)
        for ins in program:
            op, ra, rb, rd = ins
            na, nb = reg2node[ra], reg2node[rb]
            va, vb = self.val[na], self.val[nb]
            if op == "+": v = va + vb
            elif op == "-": v = va - vb
            elif op == "*": v = va * vb
            else: v = va // vb
            reg2node[rd] = len(self.val)
            self.op.append(op); self.a.append(na); self.b.append(nb)
            self.val.append(v)
        self.n = len(self.val)
        self.recompute()

    def recompute(self):
        """users (slot counts), roots, live set, value index over live nodes."""
        n = self.n
        self.users = [[] for _ in range(n)]  # user node per slot
        for u in range(n):
            if self.op[u] != "start":
                self.users[self.a[u]].append(u)
                self.users[self.b[u]].append(u)
        self.roots = {i for i in range(n) if self.val[i] in self.target_set}
        live = set(self.roots)
        stack = list(self.roots)
        while stack:
            u = stack.pop()
            if self.op[u] != "start":
                for c in (self.a[u], self.b[u]):
                    if c not in live:
                        live.add(c); stack.append(c)
        self.live = live
        self.ucnt = [0] * n
        for u in live:
            if self.op[u] != "start":
                self.ucnt[self.a[u]] += 1
                self.ucnt[self.b[u]] += 1
        self.vidx = {}
        for i in sorted(live):
            self.vidx.setdefault(self.val[i], i)
        # descendant bitmasks over the full graph (cycle safety)
        self.desc = [0] * n
        order = self.topo_order(range(n))
        for u in reversed(order):
            m = 0
            for w in self.users[u]:
                m |= (1 << w) | self.desc[w]
            self.desc[u] = m
        # ancestor counts (cone sizes) for processing order
        self.anc = [0] * n
        self.ancmask = [0] * n
        for u in order:
            if self.op[u] != "start":
                self.ancmask[u] = (1 << self.a[u]) | (1 << self.b[u]) | self.ancmask[self.a[u]] | self.ancmask[self.b[u]]
            self.anc[u] = bin(self.ancmask[u]).count("1")

    def topo_order(self, nodes):
        nodes = set(nodes)
        indeg = {}
        for u in nodes:
            d = 0
            if self.op[u] != "start":
                if self.a[u] in nodes: d += 1
                if self.b[u] in nodes: d += 1
            indeg[u] = d
        import heapq
        heap = [u for u in nodes if indeg[u] == 0]
        heapq.heapify(heap)
        out = []
        children = {}
        for u in nodes:
            for w in self.users[u]:
                if w in nodes:
                    children.setdefault(u, []).append(w)
        while heap:
            u = heapq.heappop(heap)
            out.append(u)
            for w in children.get(u, ()):  # users of u inside the set
                indeg[w] -= 1
                if indeg[w] == 0:
                    heapq.heappush(heap, w)
        return out

    def live_count(self):
        return sum(1 for i in self.live if self.op[i] != "start")

    def deaths(self, node, removed_slots, added_slots):
        """Nodes that die if node's children change removed->added.
        removed/added are child node indices (per slot). Exact local
        propagation on a scratch copy of user counts."""
        cnt = self.ucnt[:]  # only meaningful for live nodes
        for c in removed_slots:
            cnt[c] -= 1
        for c in added_slots:
            cnt[c] += 1
        died = 0
        queue = [c for c in set(removed_slots) if cnt[c] == 0]
        seen = set(queue)
        while queue:
            u = queue.pop()
            if u in self.roots or u not in self.live:
                continue
            died += 1
            if self.op[u] != "start":
                for c in (self.a[u], self.b[u]):
                    cnt[c] -= 1
                    if cnt[c] == 0 and c not in seen:
                        seen.add(c); queue.append(c)
        return died

    def safe_dep(self, node, dep):
        return dep in self.live and not (self.desc[node] >> dep) & 1 and dep != node


# ------------------------------------------------------------- moves -----
def cand_y(v, vx, limit):
    """Yield (y_value, op, swapped) such that (vx op y) or (y op vx) == v."""
    y = v - vx
    if y > 0:
        yield y, "+", False
    y = vx - v
    if y > 0:
        yield y, "-", False       # vx - y = v
    y = v + vx
    if y <= limit:
        yield y, "-", True        # y - vx = v
    if vx and v % vx == 0:
        yield v // vx, "*", False
    if v and vx % v == 0:
        yield vx // v, "/", False  # vx / y = v
    y = v * vx
    if y <= limit:
        yield y, "/", True        # y / vx = v


def check_op(op, x, y):
    if op == "+": return x + y
    if op == "-": return x - y
    if op == "*": return x * y
    if y and x % y == 0: return x // y
    return None


def m1_sweep(dag, stats):
    """One-op re-derivation. Returns number of accepted substitutions."""
    accepted = 0
    order = sorted((i for i in dag.live if dag.op[i] != "start"),
                   key=lambda i: (-dag.anc[i], i))
    live_sorted = sorted(dag.live)
    for n in order:
        if n not in dag.live:
            continue
        v = dag.val[n]
        old = (dag.a[n], dag.b[n])
        best = None  # (gain, op, x, y)
        for x in live_sorted:
            if x == n or not dag.safe_dep(n, x):
                continue
            vx = dag.val[x]
            for yv, op, swapped in cand_y(v, vx, dag.limit):
                y = dag.vidx.get(yv)
                if y is None or not dag.safe_dep(n, y):
                    continue
                xx, yy = (y, x) if swapped else (x, y)
                if check_op(op, dag.val[xx], dag.val[yy]) != v:
                    continue
                if (xx, yy) == old:
                    continue
                gain = dag.deaths(n, old, (xx, yy))
                if gain > 0 and (best is None or gain > best[0]):
                    best = (gain, op, xx, yy)
        if best:
            _, op, xx, yy = best
            dag.op[n], dag.a[n], dag.b[n] = op, xx, yy
            dag.recompute()
            live_sorted = sorted(dag.live)
            accepted += 1
            stats["M1"] += 1
    return accepted


def build_prod_index(dag):
    """value -> (x, y) for products x*y of two live pool nodes whose value
    is NOT itself a pool value (those are M1 territory). Built once per
    puzzle; entries are re-validated (liveness + exact arithmetic) at
    use time, so staleness after accepts is safe."""
    idx = {}
    live = sorted(dag.live)
    vals = dag.val
    for i, x in enumerate(live):
        vx = vals[x]
        if vx < 2:
            continue
        for y in live[i:]:
            p = vx * vals[y]
            if p > dag.limit:
                continue
            if p not in dag.vidx and p not in idx:
                idx[p] = (x, y)
    return idx


def m2_sweep(dag, stats, prod_index):
    """Two-op re-derivation through one fresh intermediate (+1 node):
    (a) v = (x*y) +/- z forms via additive split + product index;
    (b) v = x * w where w = y +/- z from the pool (divisor split).
    Candidates are scored by a lower-bound gain, then verified exactly
    by live-count delta; failures revert cleanly (append-only undo)."""
    accepted = 0
    order = sorted((i for i in dag.live if dag.op[i] != "start"),
                   key=lambda i: (-dag.anc[i], i))
    live_sorted = sorted(dag.live)
    for n in order:
        if n not in dag.live:
            continue
        v = dag.val[n]
        oldop, olda, oldb = dag.op[n], dag.a[n], dag.b[n]
        old = (olda, oldb)
        best = None  # (lb_gain, w_value, w_op, wx, wy, op2, z, swapped2)

        def consider(wv, wop, wx, wy, op2, z, swapped2):
            nonlocal best
            if wv <= 0 or wv > dag.limit or wv == v:
                return
            if not (dag.safe_dep(n, wx) and dag.safe_dep(n, wy) and dag.safe_dep(n, z)):
                return
            if check_op(wop, dag.val[wx], dag.val[wy]) != wv:
                return
            zz = dag.val[z]
            res = check_op(op2, zz, wv) if swapped2 else check_op(op2, wv, zz)
            if res != v:
                return
            # lower bound on gain: deaths with z added twice can only
            # understate deaths vs the true added set {fresh w, z}.
            gain = dag.deaths(n, old, (z, z)) - 1
            if gain > 0 and (best is None or gain > best[0]):
                best = (gain, wv, wop, wx, wy, op2, z, swapped2)

        # (a) additive split: w = v - z, v + z, z - v ; w from product index
        for z in live_sorted:
            if not dag.safe_dep(n, z):
                continue
            vz = dag.val[z]
            for wv, op2, sw2 in ((v - vz, "+", False), (v + vz, "-", False),
                                 (vz - v, "-", True)):
                if wv <= 0 or wv > dag.limit:
                    continue
                hit = prod_index.get(wv)
                if hit is not None:
                    consider(wv, "*", hit[0], hit[1], op2, z, sw2)
        # (b) divisor split: v = x * w with w = y +/- z from pool
        for x in live_sorted:
            if not dag.safe_dep(n, x):
                continue
            vx = dag.val[x]
            if not vx or v % vx != 0:
                continue
            wv = v // vx
            if wv <= 1 or wv == v:
                continue
            for z in live_sorted:
                if not dag.safe_dep(n, z):
                    continue
                vz = dag.val[z]
                for yv, wop, wsw in ((wv - vz, "+", False), (wv + vz, "-", False),
                                     (vz - wv, "-", True)):
                    if yv <= 0:
                        continue
                    y = dag.vidx.get(yv)
                    if y is not None and dag.safe_dep(n, y):
                        wx, wy = (z, y) if wsw else (y, z)
                        if check_op(wop, dag.val[wx], dag.val[wy]) == wv:
                            consider(wv, wop, wx, wy, "*", x, False)
        if best:
            _, wv, wop, wx, wy, op2, z, sw2 = best
            before = dag.live_count()
            base_n = dag.n
            widx = dag.n
            dag.op.append(wop); dag.a.append(wx); dag.b.append(wy); dag.val.append(wv)
            dag.n += 1
            if sw2:
                dag.op[n], dag.a[n], dag.b[n] = op2, z, widx
            else:
                dag.op[n], dag.a[n], dag.b[n] = op2, widx, z
            dag.recompute()
            if dag.live_count() < before:
                accepted += 1
                stats["M2"] += 1
                live_sorted = sorted(dag.live)
            else:
                dag.op[n], dag.a[n], dag.b[n] = oldop, olda, oldb
                dag.op = dag.op[:base_n]; dag.a = dag.a[:base_n]
                dag.b = dag.b[:base_n]; dag.val = dag.val[:base_n]
                dag.n = base_n
                dag.recompute()
                live_sorted = sorted(dag.live)
    return accepted


def naf_chain(k):
    """Signed-digit (NAF) addition chain for k>=2 as a list of multipliers
    built from 1: returns list of (m, op, m1, m2) steps or None.
    Steps are expressed on multiplier values: start {1}; each step value
    is m1+m2 or m1-m2 of earlier values; last value must be k."""
    if k < 2:
        return None
    # binary method on NAF digits, MSB to LSB, tracking current multiplier
    digits = []
    kk = k
    while kk:
        if kk & 1:
            d = 2 - (kk & 3) if (kk & 3) == 3 else 1
            digits.append(d)
            kk = (kk - d) // 2
        else:
            digits.append(0)
            kk //= 2
    # digits are LSB-first NAF; walk MSB-first maintaining current value m
    steps = []  # (result_m, op, lhs_m, rhs_m) with rhs_m possibly 1 (== x itself)
    m = 1
    for d in reversed(digits[:-1]):
        steps.append((2 * m, "+", m, m))
        m = 2 * m
        if d == 1:
            steps.append((m + 1, "+", m, 1)); m += 1
        elif d == -1:
            steps.append((m - 1, "-", m, 1)); m -= 1
    assert m == k, (m, k)
    return steps


def m3_sweep(dag, stats):
    """Addition-chain replacement of an exclusive constant-multiply cone.
    The chain is built as fresh nodes on top of the x-side operand; the
    chain top's derivation is then copied into n itself (n keeps its
    value and identity), the copied-from top dies, and the k-side cone
    dies to the extent it was exclusive. Exact live-count check with
    append-only revert."""
    accepted = 0
    order = sorted((i for i in dag.live if dag.op[i] == "*"),
                   key=lambda i: (-dag.anc[i], i))
    for n in order:
        if n not in dag.live or dag.op[n] != "*":
            continue
        for xside, kside in ((dag.a[n], dag.b[n]), (dag.b[n], dag.a[n])):
            k = dag.val[kside]
            if k < 2 or k > (1 << 22):
                continue
            steps = naf_chain(k)
            if steps is None:
                continue
            chain_len = len(steps)
            # deaths if the k-side slot of n is removed (x-side kept)
            d = dag.deaths(n, (kside,), ())
            if chain_len - 1 >= d + 1:
                continue  # chain intermediates (chain_len-1 net) can't pay
            before = dag.live_count()
            base_n = dag.n
            oldop, olda, oldb = dag.op[n], dag.a[n], dag.b[n]
            node_of_mult = {1: xside}
            top = xside
            for (mv, op, m1, m2) in steps:
                idx = dag.n
                dag.op.append(op); dag.a.append(node_of_mult[m1])
                dag.b.append(node_of_mult[m2]); dag.val.append(mv * dag.val[xside])
                dag.n += 1
                node_of_mult[mv] = idx
                top = idx
            dag.op[n], dag.a[n], dag.b[n] = dag.op[top], dag.a[top], dag.b[top]
            dag.recompute()
            if dag.live_count() < before:
                accepted += 1
                stats["M3"] += 1
                break
            dag.op[n], dag.a[n], dag.b[n] = oldop, olda, oldb
            dag.op = dag.op[:base_n]; dag.a = dag.a[:base_n]
            dag.b = dag.b[:base_n]; dag.val = dag.val[:base_n]
            dag.n = base_n
            dag.recompute()
    return accepted


# ---------------------------------------------------------- emission -----
def emit(dag, variant=0):
    """Re-linearize the live DAG into a register program, or None if the
    liveness allocator cannot fit 48 registers."""
    import heapq
    live = dag.live
    order_nodes = [i for i in live if dag.op[i] != "start"]
    # topo order with variant priority
    indeg = {}
    users_in = {}
    for u in order_nodes:
        d = 0
        for c in (dag.a[u], dag.b[u]):
            if c in live and dag.op[c] != "start":
                d += 1
        indeg[u] = d
    for u in order_nodes:
        for c in (dag.a[u], dag.b[u]):
            users_in.setdefault(c, []).append(u)

    def prio(u):
        if variant == 0:
            return u
        return (-len(dag.users[u]), u)  # most-used first

    heap = []
    for u in order_nodes:
        if indeg[u] == 0:
            heapq.heappush(heap, (prio(u), u))
    topo = []
    while heap:
        _, u = heapq.heappop(heap)
        topo.append(u)
        for w in users_in.get(u, ()):
            indeg[w] -= 1
            if indeg[w] == 0:
                heapq.heappush(heap, (prio(w), w))
    if len(topo) != len(order_nodes):
        return None  # cycle (should not happen; moves are cycle-checked)
    pos = {u: t for t, u in enumerate(topo)}
    # last use position for every live node (starts: defined at -1)
    last_use = {}
    for i in live:
        last_use[i] = -1
    for u in order_nodes:
        for c in (dag.a[u], dag.b[u]):
            if pos[u] > last_use[c]:
                last_use[c] = pos[u]
    for i in live:
        if i not in last_use:
            last_use[i] = -1
    reg = {}
    free = []
    used = [False] * NREG
    for i in range(dag.n_start):
        if i in live:
            reg[i] = i
            used[i] = True
    next_fresh = dag.n_start
    program = []
    for t, u in enumerate(topo):
        ca, cb = dag.a[u], dag.b[u]
        ra, rb = reg[ca], reg[cb]
        # destination: prefer a register freed by this very step
        dest = None
        for c, rc in ((ca, ra), (cb, rb)):
            if last_use[c] == t and rc != dest:
                dest = rc
                break
        if dest is None:
            if free:
                dest = free.pop()
            elif next_fresh < NREG:
                dest = next_fresh; next_fresh += 1; used[dest] = True
            else:
                return None
        program.append([dag.op[u], ra, rb, dest])
        reg[u] = dest
        # free registers of operands whose last use is now (except dest)
        for c, rc in ((ca, ra), (cb, rb)):
            if last_use[c] == t and rc != dest and rc not in free:
                free.append(rc)
        # a start node never used and not needed: free at t=0 handled by
        # last_use=-1 entries below
        if t == 0:
            for i in range(dag.n_start):
                if (i in live and last_use[i] == -1 and i in reg
                        and reg[i] not in free and reg[i] != dest):
                    free.append(reg[i])
    return program


def emit_cached(dag, incumbent_len):
    """Cache-evaluation emission: walk the live DAG root by root with a
    48-register cache. Values evicted under pressure are recomputed from
    the DAG on their next use (cost counted). Starting values are pinned
    (they cannot be recomputed). Returns a program or None if the emitted
    length reaches the incumbent length (no possible win)."""
    import sys as _sys
    _sys.setrecursionlimit(100000)
    live = dag.live
    roots = sorted(r for r in dag.roots if dag.op[r] != "start")
    # static order (original index topo) for next-use estimates
    static_pos = {u: i for i, u in enumerate(dag.topo_order(live))}
    # remaining static uses per node
    rem_uses = {}
    for u in live:
        rem_uses[u] = 0
    for u in live:
        if dag.op[u] != "start":
            rem_uses[dag.a[u]] += 1
            rem_uses[dag.b[u]] += 1
    reg_of = {}
    node_at = {}
    free_regs = []
    for i in range(dag.n_start):
        if i in live:
            reg_of[i] = i
            node_at[i] = i
    next_fresh = dag.n_start
    program = []
    pinned = {}

    def pin(nd):
        pinned[nd] = pinned.get(nd, 0) + 1

    def unpin(nd):
        if pinned.get(nd, 0) <= 1:
            pinned.pop(nd, None)
        else:
            pinned[nd] -= 1

    def alloc(exclude=()):
        nonlocal next_fresh
        if free_regs:
            return free_regs.pop()
        if next_fresh < NREG:
            r = next_fresh
            next_fresh += 1
            return r
        # evict: unpinned, non-start; fewest remaining uses first,
        # then the oldest (largest static position)
        best_r, best_key = None, None
        for r, nd in list(node_at.items()):
            if nd in pinned or dag.op[nd] == "start":
                continue
            key = (-rem_uses.get(nd, 0), static_pos.get(nd, 0))
            if best_key is None or key > best_key:
                best_key, best_r = key, r
        if best_r is None:
            return None
        del reg_of[node_at[best_r]]
        del node_at[best_r]
        return best_r

    def release(node):
        if dag.op[node] == "start" or node in pinned:
            return  # starts pinned for the whole emission; pinned nodes
            # are operands of ancestor frames still being assembled
        r = reg_of.pop(node, None)
        if r is not None:
            node_at.pop(r, None)
            free_regs.append(r)

    class Abort(Exception):
        pass

    def ensure(node):
        if node in reg_of:
            return reg_of[node]
        if dag.op[node] == "start":
            return None  # evicted start value: unrecoverable (never evicted)
        ca, cb = dag.a[node], dag.b[node]
        ra = ensure(ca)
        if ra is None:
            return None
        pin(ca)
        rb = ensure(cb)
        if rb is None:
            return None
        pin(cb)
        # destination: prefer a dying operand's register (never a start
        # register: starting values must survive for later recomputes;
        # never a pinned node's register: it is an ancestor frame's
        # operand, captured before this subtree was emitted)
        dest = None
        for c, rc in ((ca, ra), (cb, rb)):
            if rem_uses[c] == 1 and dag.op[c] != "start" and c not in pinned:
                dest = rc
                break
        if dest is None:
            dest = alloc()
            if dest is None:
                return None
        program.append([dag.op[node], ra, rb, dest])
        unpin(ca)
        unpin(cb)
        if len(program) >= incumbent_len:
            raise Abort()
        old = node_at.get(dest)
        if old is not None and old != node:
            reg_of.pop(old, None)
        node_at[dest] = node
        reg_of[node] = dest
        # consume uses; free operands whose uses are exhausted
        for c in (ca, cb):
            rem_uses[c] -= 1
            if rem_uses[c] == 0 and c != node and reg_of.get(c) is not None and reg_of[c] != dest:
                release(c)
        return dest

    try:
        for r in roots:
            res = ensure(r)
            if res is None or len(program) >= incumbent_len:
                return None
            # a covered target with no remaining uses frees its register
            if rem_uses.get(r, 0) == 0 and r in reg_of:
                release(r)
    except Abort:
        return None
    except RecursionError:
        return None
    return program


def live_rederive(starting, targets, limit, program):
    """Pass R: register-live re-derivation on the incumbent timeline.

    Replay the incumbent; at each step the machine holds <=48 witnessed
    values (the register file). A step's result may be re-derived by a
    different operation over values live in registers at that step.
    Substitutions change only which registers a step reads -- never what
    any step writes -- so the replay state stays valid under any set of
    substitutions, and gains are exactly the steps that die under
    use-count DCE (target-producing steps are immortal). Acceptance is
    exact net accounting (deaths minus resurrections), iterated to a
    fixpoint. Emission is the original timeline minus dead steps, with
    original registers: no re-linearization, no liveness risk."""
    dag = Dag(starting, targets, limit, program)
    n = dag.n
    # replay: register -> node just before each step; step -> its node
    reg_node = {}
    for i in range(dag.n_start):
        reg_node[i] = i
    avail = []       # per instruction index: dict reg -> node
    step_node = []   # per instruction index: node produced
    node_of_step = {}
    k = dag.n_start
    for ins in program:
        avail.append(dict(reg_node))
        step_node.append(k)
        node_of_step[k] = len(step_node) - 1
        reg_node[ins[3]] = k
        k += 1
    # candidate search per step over live-register values
    stats = {"R": 0}
    changed = True
    passes = 0
    while changed and passes < 8:
        changed = False
        passes += 1
        order = sorted((i for i in dag.live if dag.op[i] != "start"),
                       key=lambda i: (-dag.anc[i], i))
        for node in order:
            if node not in dag.live or node not in node_of_step:
                continue
            si = node_of_step[node]
            v = dag.val[node]
            old = (dag.a[node], dag.b[node])
            state = avail[si]
            live_nodes = set(state.values())
            live_mask = 0
            for i in dag.live:
                live_mask |= 1 << i
            best = None
            for x in live_nodes:
                if x == node:
                    continue
                vx = dag.val[x]
                for yv, op, swapped in cand_y(v, vx, limit):
                    y = dag.vidx.get(yv)
                    if y is None or y not in live_nodes or y == node:
                        continue
                    xx, yy = (y, x) if swapped else (x, y)
                    if check_op(op, dag.val[xx], dag.val[yy]) != v:
                        continue
                    if (xx, yy) == old:
                        continue
                    # exact net: deaths from dropping old operands minus
                    # resurrections (a register-live value can still be
                    # DAG-dead if nothing uses it yet; using it revives
                    # its whole not-yet-live cone)
                    gain = dag.deaths(node, old, (xx, yy))
                    cone = (dag.ancmask[xx] | (1 << xx)) | (dag.ancmask[yy] | (1 << yy))
                    gain -= bin(cone & ~live_mask).count("1")
                    if gain > 0 and (best is None or gain > best[0]):
                        best = (gain, op, xx, yy)
            if best:
                _, op, xx, yy = best
                dag.op[node], dag.a[node], dag.b[node] = op, xx, yy
                dag.recompute()
                stats["R"] += 1
                changed = True
    if dag.live_count() >= len(program):
        return None, stats
    # emission: original timeline, dead steps removed, original registers;
    # operand register = the register holding that node at that step
    out = []
    for si, ins in enumerate(program):
        node = step_node[si]
        if node not in dag.live:
            continue
        state = avail[si]
        reg_of_node = {nd: r for r, nd in state.items()}
        na, nb = dag.a[node], dag.b[node]
        out.append([dag.op[node], reg_of_node[na], reg_of_node[nb], ins[3]])
    return out, stats


# -------------------------------------------------------------- main -----
def process_puzzle(pid, starting, targets, limit, program, deadline, per_puzzle_cap):
    t0 = time.time()
    dag = Dag(starting, targets, limit, program)
    base_live = dag.live_count()
    if base_live != len(program):
        print(f"  note {pid}: live {base_live} != program len {len(program)} "
              f"(dead instructions present)" if base_live < len(program) else
              f"  note {pid}: live {base_live} > len {len(program)} (impossible)",
              flush=True)
    stats = {"M1": 0, "M2": 0, "M3": 0, "R": 0}
    # fixpoint: M1 sweeps until dry, then M2, M3, then M1 again
    for _ in range(6):
        if time.time() > deadline or time.time() - t0 > per_puzzle_cap:
            break
        got = m1_sweep(dag, stats)
        if got == 0:
            break
    if time.time() <= deadline and time.time() - t0 <= per_puzzle_cap:
        m2_sweep(dag, stats, build_prod_index(dag))
    if time.time() <= deadline and time.time() - t0 <= per_puzzle_cap:
        m3_sweep(dag, stats)
        for _ in range(3):
            if m1_sweep(dag, stats) == 0:
                break
    candidates = []
    if dag.live_count() < base_live:
        for variant in (0, 1):
            prog = emit(dag, variant)
            if prog is not None:
                candidates.append(prog)
        cached = emit_cached(dag, len(program))
        if cached is not None:
            candidates.append(cached)
    # Pass R on the original timeline (register-live pool): independent
    # of the global DAG path and always emission-safe.
    if time.time() <= deadline:
        rprog, rstats = live_rederive(starting, targets, limit, program)
        stats["R"] = rstats["R"]
        if rprog is not None:
            candidates.append(rprog)
    best = None
    for prog in candidates:
        try:
            r = verify_program(starting, targets, limit, prog)
        except Invalid:
            continue
        if r["valid"] and len(prog) < len(program):
            if best is None or len(prog) < len(best):
                best = prog
    return best, stats, base_live


def main():
    t_start = time.time()
    deadline = t_start + 22 * 60
    puz = load_puzzles()
    inc = json.loads((LAB / "results" / "incumbent.json").read_text())
    per = inc["per_puzzle"]
    top25 = [pid for pid, _ in sorted(per.items(), key=lambda kv: (-kv[1], kv[0]))[:25]]
    rows = {pid: prog for pid, prog, _ in load_submission_csv(LAB / "results" / "submission_best.csv")}
    ckpt_path = LAB / "results" / "wst_recursion_checkpoint_20261223.json"
    ckpt = {}
    if ckpt_path.exists():
        ckpt = json.loads(ckpt_path.read_text())
    ledger = []
    total_gain = 0
    for pid in top25:
        if time.time() > deadline:
            print(f"DEADLINE before {pid}", flush=True)
            break
        if pid in ckpt.get("done", {}):
            continue
        s, t, lim = puz[pid]
        prog = rows[pid]
        # baseline self-check with the exact verifier
        r0 = verify_program(s, t, lim, prog)
        if not (r0["valid"] and r0["steps"] == per[pid]):
            print(f"BASELINE MISMATCH {pid}: valid={r0['valid']} steps={r0['steps']} "
                  f"incumbent.json={per[pid]} -- skipping", flush=True)
            continue
        newprog, stats, base_live = process_puzzle(pid, s, t, lim, prog, deadline, 75)
        entry = {"puzzle": pid, "old_len": len(prog), "new_len": len(prog),
                 "gain": 0, "techniques": stats}
        if newprog is not None:
            entry["new_len"] = len(newprog)
            entry["gain"] = len(prog) - len(newprog)
            entry["program"] = newprog
            total_gain += entry["gain"]
        ledger.append(entry)
        ckpt.setdefault("done", {})[pid] = entry
        ckpt["total_gain"] = sum(e["gain"] for e in ckpt["done"].values())
        ckpt_path.write_text(json.dumps(ckpt))
        print(f"{pid}: {entry['old_len']} -> {entry['new_len']} "
              f"(gain {entry['gain']}, {stats}) elapsed {time.time()-t_start:.0f}s",
              flush=True)
    print(f"TOTAL GAIN {ckpt.get('total_gain', 0)} over {len(ckpt.get('done', {}))} puzzles "
          f"in {time.time()-t_start:.0f}s", flush=True)


if __name__ == "__main__":
    main()
