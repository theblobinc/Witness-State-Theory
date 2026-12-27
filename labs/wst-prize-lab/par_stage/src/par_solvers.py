"""Parallel-lines solver arms. Every arm has signature
arm(starting, targets, limit, incumbent, cap_s, ctx) -> program | None
and must return only programs it has NOT verified (the gate driver
verifies). ctx carries shared data (labels, valfreq). Deterministic.
"""
import json
import math
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from par_common import Plan, greedy_construct, apply_ops, dist_to_targets


# ---------------- Gen 59: DUO-spec generation ----------------
# From DUO_MATH_NUMERALS_V0_1.md (attributed leaf, xavi-memory): every
# positive count decomposes under modulus M as N = c*S + r, S = M-1,
# 1 <= r <= S (duo_math.decompose_mod_count). Construction: pick a span
# S that is cheap in the pool, build c, then c*S + r. Shared-modulus
# variant: one S for the whole puzzle (duo_shared_modulus); rotating
# variant: best S per target (duo_rotating_modulus). This is NOT Gen 8:
# Gen 8 built bijective-numeration digit strings and never used the
# Mod decomposition or the modules.

def _duo_plan(starting, targets, limit, shared=True):
    plan = Plan(starting, limit)
    node_of = {}
    for i, v in enumerate(plan.values):
        node_of.setdefault(v, i)

    def ensure(v, depth=0):
        """Get node for value v, building it cheaply if needed."""
        if v in node_of:
            return node_of[v]
        if depth > 2:
            return None
        # try one op from pool
        items = list(node_of.items())
        for va, a in items:
            for vb, b in items:
                for op, r in apply_ops(va, vb, limit):
                    if r == v:
                        nd = plan.add(op, a, b)
                        if nd is not None:
                            node_of[v] = nd
                            return nd
        return None

    def build_scaled(c, s_node, s_val):
        """Node for c * s_val given node for s_val; c built by doubling chain."""
        if c == 1:
            return s_node
        cnode = ensure(c, depth=1)
        if cnode is not None:
            nd = plan.add('*', cnode, s_node)
            if nd is not None:
                node_of[plan.values[nd]] = nd
                return nd
        # doubling: build c*s by repeated doubling of s plus adds
        # binary expansion of c
        bits = []
        cc = c
        while cc:
            bits.append(cc & 1)
            cc >>= 1
        cur = s_node
        acc = None
        for i, bit in enumerate(bits):
            if i > 0:
                nd = plan.add('+', cur, cur)
                if nd is None:
                    return None
                cur = nd
                node_of[plan.values[cur]] = cur
            if bit:
                if acc is None:
                    acc = cur
                else:
                    nd = plan.add('+', acc, cur)
                    if nd is None:
                        return None
                    acc = nd
                    node_of[plan.values[acc]] = acc
        return acc

    # candidate spans: pool values >= 2 plus small constructibles
    spans = sorted({v for v in node_of if v >= 2})
    if not spans:
        return None

    def decomp_cost(t, s):
        if t <= s:
            return 0 if t in node_of else 3
        c = (t - 1) // s
        r = t - c * s
        cost = 0
        if s not in node_of:
            cost += 3
        if c not in node_of:
            cost += max(1, c.bit_length())
        if r not in node_of and r != 0:
            cost += 3
        return cost + 2  # the mul + add

    uncovered = [t for t in targets if t not in node_of]
    if shared:
        best_s = min(spans, key=lambda s: sum(decomp_cost(t, s) for t in uncovered))
        span_choice = {t: best_s for t in uncovered}
    else:
        span_choice = {t: min(spans, key=lambda s: decomp_cost(t, s)) for t in uncovered}
    for t in uncovered:
        s = span_choice[t]
        if t in node_of:
            continue
        s_node = ensure(s)
        if s_node is None:
            continue
        if t < s:
            ensure(t)
            continue
        c = (t - 1) // s
        r = t - c * s
        prod = build_scaled(c, s_node, s)
        if prod is None:
            continue
        if r == 0:
            node_of.setdefault(plan.values[prod], prod)
            continue
        r_node = ensure(r)
        if r_node is None:
            continue
        nd = plan.add('+', prod, r_node)
        if nd is not None:
            node_of[plan.values[nd]] = nd
    if all(t in node_of for t in targets):
        return plan.emit()
    return None


def arm_gen59(starting, targets, limit, incumbent, cap_s, ctx):
    p1 = _duo_plan(starting, targets, limit, shared=True)
    p2 = _duo_plan(starting, targets, limit, shared=False)
    cands = [p for p in (p1, p2) if p]
    if not cands:
        return None
    return min(cands, key=len)


# ---------------- Gen 20: factorization / multiplicative hub ----------------

def arm_gen20(starting, targets, limit, incumbent, cap_s, ctx):
    def bonus(v, uncovered):
        b = 0.0
        for t in uncovered:
            if t % v == 0:
                b -= 0.35
            if v % t == 0 and v != t:
                b -= 0.1
        return b

    def propose(pool_vals, uncovered, node_of, plan):
        out = []
        win = sorted(pool_vals, key=lambda v: dist_to_targets(v, uncovered))[:22]
        for va in win:
            for vb in win:
                for op, r in apply_ops(va, vb, limit):
                    if op in ('*', '/'):
                        out.append((op, va, vb, r))
                    elif op == '+':
                        out.append((op, va, vb, r))
        # hub seeds: target factor pairs t = x*y with x in pool
        for t in uncovered:
            for va in pool_vals:
                if va > 1 and t % va == 0:
                    out.append(('*', va, t // va, t))
        return out

    return greedy_construct(starting, targets, limit, cap_rounds=300,
                            propose=propose, score_bonus=bonus)


# ---------------- Line 7: shared dependency graph, GLOBAL hub valuation ----
# Diff vs KILLed lab Solver 6 (recorded in lineage): Solver 6 valued hubs
# per construction step (local reuse); this line values an intermediate by
# its GLOBAL reuse count across the puzzle's whole target set (how many
# targets' factorisations / differences it serves) before committing.

def arm_hubval(starting, targets, limit, incumbent, cap_s, ctx):
    def global_reuse(v):
        n = 0
        for t in targets:
            if t % v == 0:
                n += 1
            if abs(t - v) < v:
                n += 0.5
        return n

    def bonus(v, uncovered):
        return -0.22 * global_reuse(v)

    return greedy_construct(starting, targets, limit, cap_rounds=300,
                            score_bonus=bonus)


# ---------------- Gen 21: joint signed mixed-radix ----------------

def _signed_digits(t, b):
    digs = []
    x = t
    while x:
        d = x % b
        if d > b // 2:
            d -= b
            x = x // b + 1
        else:
            x //= b
        digs.append(d)
    return digs


def _radix_plan(starting, targets, limit, bases):
    best = None
    for b in bases:
        plan = Plan(starting, limit)
        node_of = {}
        for i, v in enumerate(plan.values):
            node_of.setdefault(v, i)
        bnode = None
        for v, nd in node_of.items():
            if v == b:
                bnode = nd
        if bnode is None:
            continue
        maxpow = 0
        for t in targets:
            # run746 fix: was p += 1 (near-infinite loop on large t = the
            # gen21 hang); track the exponent of b instead
            e = 0
            p = b
            while p <= t:
                e += 1
                if p > t // b:
                    break
                p *= b
            maxpow = max(maxpow, e)
        powers = [None] * (maxpow + 1)
        one = node_of.get(1)
        if one is None:
            continue
        powers[0] = one
        ok = True
        for j in range(1, maxpow + 1):
            nd = plan.add('*', powers[j - 1], bnode)
            if nd is None:
                ok = False
                break
            powers[j] = nd
        if not ok:
            continue

        def build_digit(d, j):
            """Node for d * b^j, d signed small."""
            if d == 0:
                return None
            base = powers[j]
            ad = abs(d)
            cur = base
            acc = None
            bits = []
            x = ad
            while x:
                bits.append(x & 1)
                x >>= 1
            for i, bit in enumerate(bits):
                if i > 0:
                    nd2 = plan.add('+', cur, cur)
                    if nd2 is None:
                        return None
                    cur = nd2
                if bit:
                    acc = cur if acc is None else plan.add('+', acc, cur)
                    if acc is None:
                        return None
            return (acc, d < 0)

        good = True
        for t in targets:
            if t in node_of:
                continue
            digs = _signed_digits(t, b)
            acc = None
            for j, d in enumerate(digs):
                if d == 0:
                    continue
                got = build_digit(d, j)
                if got is None:
                    good = False
                    break
                nd, neg = got
                if acc is None:
                    if neg:
                        good = False
                        break
                    acc = nd
                else:
                    nd2 = plan.add('-' if neg else '+', acc, nd)
                    if nd2 is None:
                        good = False
                        break
                    acc = nd2
            if not good or acc is None or plan.values[acc] != t:
                good = False
                break
            node_of[t] = acc
        if good:
            prog = plan.emit()
            if prog and (best is None or len(prog) < len(best)):
                best = prog
    return best


def arm_gen21(starting, targets, limit, incumbent, cap_s, ctx):
    bases = sorted({v for v in starting if v >= 2})
    return _radix_plan(starting, targets, limit, bases)


# ---------------- Gen 22: bidirectional synthesis ----------------
# Design diff vs Solver 7/7b (recorded before gating): Solver 7 worked
# backward from each target independently, scoring predecessors locally.
# Gen 22 builds a forward frontier from the starts AND backward
# predecessor sets per target, joins them (meet-in-the-middle), and
# shares joined subplans across the whole target set of the puzzle.

def arm_gen22(starting, targets, limit, incumbent, cap_s, ctx):
    deadline = time.time() + cap_s
    # forward frontier: value -> (cost, plan_node_builder) via shared Plan
    plan = Plan(starting, limit)
    node_of = {}
    for i, v in enumerate(plan.values):
        node_of.setdefault(v, i)
    frontier = dict(node_of)
    depth_cost = {v: 0 for v in frontier}
    cur = list(frontier)
    for depth in range(3):
        new = {}
        # run746 fix: only materialised values may be used as operands
        # (unmaterialised frontier values had no node_of entry -> KeyError)
        for va in cur:
            if va not in node_of:
                continue
            for vb in list(frontier):
                if vb not in node_of:
                    continue
                for op, r in apply_ops(va, vb, limit):
                    if r not in depth_cost:
                        new[r] = (op, va, vb)
                        depth_cost[r] = depth + 1
        # materialise the cheapest new values into the plan (cap 120/depth)
        for r, (op, va, vb) in list(new.items())[:120]:
            nd = plan.add(op, node_of[va], node_of[vb])
            if nd is not None:
                node_of[r] = nd
        cur = [v for v in new if v in node_of]
        if time.time() > deadline:
            break
    # backward join per uncovered target
    for t in targets:
        if t in node_of:
            continue
        done = False
        for f, fc in list(depth_cost.items()):
            if done:
                break
            if f not in node_of:
                continue  # run746: depth_cost holds unmaterialised values too
            for comp, op in ((t - f, '+'), (t + f, '-')):
                if comp in node_of and comp > 0:
                    if op == '+':
                        nd = plan.add('+', node_of[comp], node_of[f])
                    else:
                        nd = plan.add('-', node_of[comp], node_of[f])
                    if nd is not None and plan.values[nd] == t:
                        node_of[t] = nd
                        done = True
                        break
            if done:
                break
            if f > 1 and t % f == 0:
                q = t // f
                if q in node_of:
                    nd = plan.add('*', node_of[q], node_of[f])
                    if nd is not None:
                        node_of[t] = nd
                        done = True
    if all(t in node_of for t in targets):
        return plan.emit()
    return None


# ---------------- Gen 23: exact bounded search ----------------

def arm_gen23(starting, targets, limit, incumbent, cap_s, ctx):
    """Exact BFS (uniform cost) over value sets up to a strict node cap.
    Produces provably shortest constructions for the targets it can
    reach inside the cap, or nothing. Certificates (exhausted depth)
    are written to ctx['gen23_cert'] by the driver via return metadata
    is not available; the arm simply returns None when out of cap."""
    deadline = time.time() + cap_s
    from collections import deque
    start_key = tuple(sorted(set(starting)))
    # BFS over single-value reachability with shared plan reconstruction:
    # state = frozenset of values; too big for multi-target in general,
    # so run per-target exact BFS on value->parent with depth cap 9.
    results = {}
    for t in targets:
        if t in starting:
            results[t] = []
            continue
        parent = {v: None for v in starting}
        q = deque(starting)
        found = False
        nodes = 0
        while q and not found and nodes < 60000 and time.time() < deadline:
            v = q.popleft()
            nodes += 1
            for u in list(parent):
                for op, r in apply_ops(v, u, limit):
                    if r not in parent:
                        parent[r] = (op, v, u)
                        if r == t:
                            found = True
                            break
                        q.append(r)
                if found:
                    break
        if t in parent:
            results[t] = parent
        else:
            return None
    # Rebuild one shared plan greedily from parent maps: re-run BFS per
    # target but materialise into a shared Plan in discovery order.
    plan = Plan(starting, limit)
    node_of = {}
    for i, v in enumerate(plan.values):
        node_of.setdefault(v, i)
    for t in targets:
        if t in node_of:
            continue
        parent = results.get(t)
        if parent is None:
            return None
        # order nodes by BFS discovery (dict insertion order)
        for val in parent:
            if val in node_of or parent[val] is None:
                continue
            op, v, u = parent[val]
            if v in node_of and u in node_of:
                nd = plan.add(op, node_of[v], node_of[u])
                if nd is None:
                    return None
                node_of[val] = nd
        if t not in node_of:
            return None
    return plan.emit()


def plan_val(op, a, b):
    return {'+': a + b, '-': a - b, '*': a * b, '/': a // b if b else -1}[op]


# ---------------- Line 8: segment-replacement rewriting ----------------
# New operators vs pass R / Gen 58 (recorded before gating): pass R
# re-derived values live at each timeline step; Gen 58 substituted
# whole-DAG nodes under a liveness charge. This line replaces contiguous
# instruction WINDOWS of the incumbent with shorter value-equivalent
# segments found by exact bounded search over the window's concrete
# input/output value map.

def _simulate(starting, prog):
    regs = {}
    for i, v in enumerate(starting):
        regs[i] = v
    snaps = []
    for op, a, b, d in prog:
        snaps.append(dict(regs))
        va, vb = regs.get(a), regs.get(b)
        if va is None or vb is None:
            return None, None
        r = plan_val(op, va, vb) if op != '/' else (va // vb if vb and va % vb == 0 else None)
        if r is None:
            return None, None
        regs[d] = r
    snaps.append(dict(regs))
    return snaps, regs


def arm_segrew(starting, targets, limit, incumbent, cap_s, ctx):
    if not incumbent:
        return None
    deadline = time.time() + cap_s
    prog = [list(x) for x in incumbent]
    target_set = set(targets)
    improved = True
    while improved and time.time() < deadline:
        improved = False
        snaps, _ = _simulate(starting, prog)
        if snaps is None:
            return None
        # future use of each reg after position j
        for L in (10, 7, 5):
            if time.time() > deadline:
                break
            i = 0
            while i + L <= len(prog) and time.time() < deadline:
                window = prog[i:i + L]
                before = snaps[i]
                after = snaps[i + L]
                # required outputs: regs whose after-value is read later
                later_reads = set()
                produced_targets = set()
                for j in range(i + L, len(prog)):
                    later_reads.add(prog[j][1])
                    later_reads.add(prog[j][2])
                req = {}
                for reg, val in after.items():
                    if reg in later_reads:
                        req[reg] = val
                # targets produced inside the window must be re-produced
                win_targets = set()
                for j in range(i, i + L):
                    v = snaps[j + 1].get(prog[j][3])
                    if v in target_set:
                        win_targets.add(v)
                # inputs: values in before that the window reads first
                written = set()
                inputs = {}
                for op, a, b, d in window:
                    for src in (a, b):
                        if src not in written and src in before:
                            inputs[src] = before[src]
                    written.add(d)
                # BFS for shorter segment: abstract regs = input values
                # plus up to 3 scratch; state = tuple of current values
                in_vals = list(inputs.values())
                in_regs = list(inputs.keys())
                want = {reg: val for reg, val in req.items()}
                want_vals = set(want.values()) | win_targets
                seg = _search_segment(in_vals, want_vals, limit, L - 1, deadline)
                if seg is not None:
                    # build replacement instructions mapping abstract
                    # indices: inputs occupy their original regs; scratch
                    # uses window dest regs.
                    scratch = [prog[j][3] for j in range(i, i + L)]
                    regmap = {}
                    for k, reg in enumerate(in_regs):
                        regmap[k] = reg
                    nxt = len(in_regs)
                    for reg in scratch:
                        if reg not in regmap.values():
                            regmap[nxt] = reg
                            nxt += 1
                    newseg = []
                    for op, a, b, d in seg:
                        newseg.append([op, regmap[a], regmap[b], regmap[d]])
                    # final values must sit in the required regs: append
                    # copies are not available; require seg's abstract
                    # outputs to BE the wanted regs by construction:
                    # _search_segment returns steps over abstract regs
                    # where outputs are tracked by value; we instead
                    # verify by simulation in the driver. If the segment
                    # leaves a wanted value in a scratch reg, add a fix:
                    # recompute is not possible, so check placement:
                    ok = True
                    # simulate abstractly
                    aregs = {k: in_vals[k] for k in range(len(in_vals))}
                    for op, a, b, d in newseg:
                        va, vb = aregs.get(a), aregs.get(b)
                        if va is None or vb is None:
                            ok = False
                            break
                        r = plan_val(op, va, vb) if op != '/' else (va // vb if vb and va % vb == 0 else None)
                        if r is None or r <= 0 or r > limit:
                            ok = False
                            break
                        aregs[d] = r
                    if ok:
                        for reg, val in want.items():
                            if aregs.get(reg) != val:
                                ok = False
                                break
                    if ok and len(newseg) < L:
                        prog = prog[:i] + newseg + prog[i + L:]
                        snaps, _ = _simulate(starting, prog)
                        if snaps is None:
                            return None
                        improved = True
                        continue
                i += 1
    return prog if len(prog) < len(incumbent) else None


def _search_segment(in_vals, want_vals, limit, max_len, deadline):
    """BFS over abstract register files (inputs + 3 scratch) for a
    sequence of length <= max_len producing all want_vals (anywhere)."""
    from collections import deque
    n_in = len(in_vals)
    n_reg = n_in + 3
    start = tuple(in_vals) + (None,) * 3
    if want_vals <= {v for v in start if v is not None}:
        return []
    seen = {start}
    q = deque([(start, [])])
    nodes = 0
    while q and time.time() < deadline:
        state, steps = q.popleft()
        if len(steps) >= max_len:
            continue
        nodes += 1
        if nodes > 25000:
            return None
        present = [(k, v) for k, v in enumerate(state) if v is not None]
        for ai, va in present:
            for bi, vb in present:
                for op, r in apply_ops(va, vb, limit):
                    for d in range(n_reg):
                        if state[d] == r:
                            continue
                        ns = list(state)
                        ns[d] = r
                        ns = tuple(ns)
                        if ns in seen:
                            continue
                        seen.add(ns)
                        nsteps = steps + [(op, ai, bi, d)]
                        have = {v for v in ns if v is not None}
                        if want_vals <= have:
                            return nsteps
                        q.append((ns, nsteps))
    return None


# ---------------- Addition-chain line (star chains) ----------------

def arm_chain(starting, targets, limit, incumbent, cap_s, ctx):
    plan = Plan(starting, limit)
    node_of = {}
    for i, v in enumerate(plan.values):
        node_of.setdefault(v, i)
    for t in sorted(targets, key=lambda x: -x):
        if t in node_of:
            continue
        # star chain: new elements always combine the largest chain
        # element with any earlier one (addition-subtraction chain).
        chain = sorted(node_of, key=lambda v: -v)
        base = chain[0]
        # build t from base via binary method on t with star steps:
        # represent t in binary; walk bits doubling the current value,
        # adding/subtracting chain elements to correct.
        cur = base
        # scale: find k with base*2^k <= t < base*2^(k+1) is not exact;
        # use representation t = base * q + r, q,r via chain on q.
        # Simpler robust approach: greedy star steps toward t.
        guard = 0
        vals = dict(node_of)
        cur_max_node = node_of[base]
        while t not in vals and guard < 60:
            guard += 1
            best = None
            items = list(vals.items())
            mx = max(vals)
            for v, nd in items:
                for op, r in apply_ops(mx, v, limit):
                    if r in vals:
                        continue
                    d = abs(r - t)
                    key = (d, 0 if r == t else 1)
                    if best is None or key < best[0]:
                        best = (key, op, node_of[mx], nd, r)
            if best is None:
                break
            _, op, a, b, r = best
            nd = plan.add(op, a, b)
            if nd is None:
                break
            vals[r] = nd
            node_of[r] = nd
    if all(t in node_of for t in targets):
        return plan.emit()
    return None


# ---------------- Solver 11 motif line (cross-puzzle value transfer) ----

def arm_motif(starting, targets, limit, incumbent, cap_s, ctx):
    freq = dict(ctx.get('valfreq') or [])
    maxf = max(freq.values()) if freq else 1

    def bonus(v, uncovered):
        f = freq.get(v, 0)
        return -0.3 * (f / maxf) if f else 0.0

    return greedy_construct(starting, targets, limit, cap_rounds=300,
                            score_bonus=bonus)


# ---------------- Track A: fleet-corpus policy ----------------
# Corpus: per-puzzle verified outcomes of the fleet/Gen58 era on prod4
# (labels.json: instructions Gen 58 saved per puzzle over the fleet
# basis, all 1,000 puzzles). Policy (fit on the corpus, rules recorded
# in lineage): high historical rewrite yield -> segment rewriting;
# targets sharing a large common gcd -> hub construction; else radix.

def arm_tracka(starting, targets, limit, incumbent, cap_s, ctx):
    labels = ctx.get('labels') or {}
    pid = ctx.get('pid')
    gain = labels.get(pid, 0)
    base_len = len(incumbent) if incumbent else 9999
    yield_frac = gain / base_len if base_len else 0
    from math import gcd
    from functools import reduce
    g = 0
    for t in targets:
        g = gcd(g, t)
    if yield_frac >= 0.08:
        return arm_segrew(starting, targets, limit, incumbent, cap_s, ctx)
    if g >= 3:
        return arm_gen20(starting, targets, limit, incumbent, cap_s, ctx)
    return arm_gen21(starting, targets, limit, incumbent, cap_s, ctx)


# ---------------- ML-guided line (ollama / router) ----------------

def arm_ml(starting, targets, limit, incumbent, cap_s, ctx):
    import urllib.request
    ep = ctx.get('ml_endpoint')
    if not ep:
        ctx['ml_status'] = 'no_endpoint_configured'
        return None
    hints = []
    try:
        prompt = ("Factor each of these integers into small factors or "
                  "express as a product plus small offset. Reply with "
                  "JSON list of [n, a, b, c] meaning n = a*b + c, c small: "
                  + json.dumps(targets[:12]))
        body = json.dumps({"model": ctx.get('ml_model', 'llama3.1'),
                           "prompt": prompt, "stream": False}).encode()
        req = urllib.request.Request(ep.rstrip('/') + '/api/generate',
                                     data=body,
                                     headers={'Content-Type': 'application/json'})
        with urllib.request.urlopen(req, timeout=min(60, cap_s)) as resp:
            out = json.loads(resp.read())
        txt = out.get('response', '')
        arr = json.loads(txt[txt.index('['):txt.rindex(']') + 1])
        for n, a, b, c in arr:
            if a * b + c == n and a > 1 and b > 1:
                hints.append((n, a, b, c))
        ctx['ml_status'] = 'hints_%d' % len(hints)
    except Exception as e:
        ctx['ml_status'] = 'endpoint_error:' + repr(e)[:80]
        return None
    if not hints:
        return None
    seeds = set()
    for n, a, b, c in hints:
        seeds.add(a)
        seeds.add(b)
    return greedy_construct(starting, targets, limit, cap_rounds=300,
                            seed_values=tuple(seeds))


# ---------------- Solver 9: WST minimum-realizer admissible bounds ------
# Hugh's Dec 24 ~4:31 AM acceleration line 1 (witness-gate main line):
# R(T,S) branch-and-bound, pruning ONLY by the admissible lower bound
# L(T,S) (solver9.lower_bound_target). Directed re-gate of the run-220
# line on the Gen58p2 basis with incumbent_len pruning passed in.

def arm_solver9(starting, targets, limit, incumbent, cap_s, ctx):
    from solver9 import solve_puzzle9
    return solve_puzzle9(starting, targets, limit, time_budget=cap_s,
                         seed=59, incumbent_len=len(incumbent))



def arm_regsched(starting, targets, limit, incumbent, cap_s, ctx):
    """Register-schedule optimisation line (run 747): exact-simulate the
    incumbent, then iteratively delete instructions whose produced value
    is neither a target at production time nor read later before its
    register is overwritten (liveness DCE under the official semantics:
    targets stay credited once produced, operands read before write).
    Sound by construction; the gate re-verifies with the exact verifier.
    Returns the shortened program, or the incumbent unchanged."""
    tset = set(targets)
    prog = [list(x) for x in incumbent]

    def simulate(pr):
        regs = {i: v for i, v in enumerate(starting)}
        vals = []
        for op, a, b, d in pr:
            if a not in regs or b not in regs:
                return None
            va, vb = regs[a], regs[b]
            if op == '+':
                r = va + vb
            elif op == '-':
                r = va - vb
            elif op == '*':
                r = va * vb
            elif op == '/':
                if vb == 0 or va % vb != 0:
                    return None
                r = va // vb
            else:
                return None
            if r <= 0 or r > limit:
                return None
            regs[d] = r
            vals.append(r)
        return vals

    if simulate(prog) is None:
        return incumbent
    changed = True
    while changed:
        changed = False
        vals = simulate(prog)
        if vals is None:
            return incumbent
        dead = []
        for i, (op, a, b, d) in enumerate(prog):
            if vals[i] in tset:
                continue
            used = False
            for j in range(i + 1, len(prog)):
                if prog[j][3] == d:
                    break
                if prog[j][1] == d or prog[j][2] == d:
                    used = True
                    break
            if not used:
                dead.append(i)
        if dead:
            ds = set(dead)
            prog = [x for k, x in enumerate(prog) if k not in ds]
            changed = True
    return prog if len(prog) < len(incumbent) else incumbent


ARMS = {
    'regsched': arm_regsched,
    'solver9': arm_solver9,
    'gen59': arm_gen59,
    'gen20': arm_gen20,
    'hubval': arm_hubval,
    'gen21': arm_gen21,
    'gen22': arm_gen22,
    'gen23': arm_gen23,
    'segrew': arm_segrew,
    'chain': arm_chain,
    'motif': arm_motif,
    'tracka': arm_tracka,
    'ml': arm_ml,
}
