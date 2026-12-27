#!/usr/bin/env python3
"""Typed quotient / orbit-stabilizer pre-filter — WST Expansion Programme,
Tier 2 (cross-lab #3, ONE workstream consolidating the Collatz
quotient-cone item).

Purpose: cheaply PROPOSE equivalences between typed objects before an
exact (expensive) check runs —

- Prize register reassignment: objects equivalent under a permutation
  group action (register relabelling) share one orbit; only the orbit
  canonical representative needs the exact solver check.
- Projection isomorphism checks: typed terms equivalent under the
  declared rewrite rules (congruence closure) are proposed isomorphic;
  the exact group computation still decides.

Discipline (programme-wide, unchanged):
- The pre-filter PROPOSES; exact verification DECIDES. No status here is
  a result. `EQUIVALENT_PROPOSED` requires the caller's exact checker
  before any record use.
- `DISTINCT_WITHIN_BOUND` is issued only when the orbit / closure was
  computed COMPLETELY within the stated caps. On truncation the status
  is `UNKNOWN_TRUNCATED`, never distinct — a capped search proves
  nothing about non-equivalence.
- Type tags are part of identity: objects of different types are never
  merged by a rewrite or a group action (typed quotient, not bare
  quotient). A rule or generator that would cross types is rejected.

Engine note: the design mirrors egglog (corpus/ext-tools/egglog, MIT)
equality saturation — rules as data, saturate to a bounded fixpoint.
The egglog Rust binary / Python package is not built on this host, so
the core here is a dependency-free Python congruence-closure engine
(union-find + parent congruence), and `emit_egglog()` renders the same
rule set as an egglog program for node-side execution where egglog IS
built. Semantics are kept to the intersection both engines decide
identically: union of typed nodes under ground rules + congruence.

MIT, completely free (Hugh's standing rule for Us's work).
"""
import hashlib
import json
import sys
from itertools import permutations as _perms  # noqa: F401  (kept for callers)

SCHEMA_VERSION = 1
DEFAULT_MAX_ORBIT = 100_000
DEFAULT_MAX_ROUNDS = 64


# ---------------------------------------------------------------- terms
# A typed term is a tuple: (head:str, type_tag:str, arg, arg, ...) where
# each arg is a typed term or a typed atom ("@atom", type_tag, value).

def atom(type_tag, value):
    return ("@atom", type_tag, value)


def is_atom(t):
    return isinstance(t, tuple) and len(t) == 3 and t[0] == "@atom"


def type_of(t):
    if is_atom(t):
        return t[1]
    return t[1]


def canon(t):
    if is_atom(t):
        return f"a<{t[1]}>:{json.dumps(t[2], sort_keys=True)}"
    return f"{t[0]}<{t[1]}>(" + ",".join(canon(a) for a in t[2:]) + ")"


def term_hash(t):
    return hashlib.sha256(canon(t).encode()).hexdigest()


# ------------------------------------------------------- congruence core
class UnionFind:
    def __init__(self):
        self.parent = {}

    def find(self, x):
        p = self.parent.setdefault(x, x)
        if p != x:
            self.parent[x] = p = self.find(p)
        return p

    def union(self, a, b):
        ra, rb = self.find(a), self.find(b)
        if ra != rb:
            self.parent[rb] = ra
        return self.find(a)


class QuotientFilter:
    """Congruence closure over typed ground terms + ground rewrite rules.

    rules: list of (lhs_term, rhs_term); both must share a type tag or
    the rule is rejected at load (typed quotient discipline).
    """

    def __init__(self, rules=(), max_rounds=DEFAULT_MAX_ROUNDS):
        self.uf = UnionFind()
        self.nodes = {}          # node id -> term
        self.term_to_id = {}
        self.rules = []
        self.max_rounds = max_rounds
        self.truncated = False
        for lhs, rhs in rules:
            if type_of(lhs) != type_of(rhs):
                raise ValueError(
                    f"rule crosses types: {type_of(lhs)} vs {type_of(rhs)}")
            self.rules.append((lhs, rhs))

    def intern(self, t):
        if t in self.term_to_id:
            return self.term_to_id[t]
        if not is_atom(t):
            for a in t[2:]:
                self.intern(a)
        nid = len(self.nodes)
        self.nodes[nid] = t
        self.term_to_id[t] = nid
        self.uf.find(nid)
        return nid

    def _congruence_pass(self):
        """Union compound nodes whose head/type match and whose arg
        classes all match. Returns True if any union happened."""
        changed = False
        sig = {}
        for nid, t in self.nodes.items():
            if is_atom(t):
                continue
            key = (t[0], t[1], tuple(self.uf.find(self.term_to_id[a])
                                     for a in t[2:]))
            if key in sig:
                if self.uf.find(sig[key]) != self.uf.find(nid):
                    self.uf.union(sig[key], nid)
                    changed = True
            else:
                sig[key] = nid
        return changed

    def saturate(self, terms):
        ids = [self.intern(t) for t in terms]
        for lhs, rhs in self.rules:
            self.uf.union(self.intern(lhs), self.intern(rhs))
        for _ in range(self.max_rounds):
            if not self._congruence_pass():
                break
        else:
            self.truncated = True
        return ids

    def propose(self, a, b):
        """Pre-filter verdict for two terms under rules + congruence."""
        if type_of(a) != type_of(b):
            return {"status": "DISTINCT_TYPE", "a": term_hash(a),
                    "b": term_hash(b)}
        ia, ib = self.saturate([a, b])
        if self.uf.find(ia) == self.uf.find(ib):
            return {"status": "EQUIVALENT_PROPOSED", "decided_by": "exact_check_owed",
                    "a": term_hash(a), "b": term_hash(b)}
        if self.truncated:
            return {"status": "UNKNOWN_TRUNCATED", "a": term_hash(a),
                    "b": term_hash(b)}
        return {"status": "DISTINCT_WITHIN_BOUND",
                "bound": f"congruence closure, rules={len(self.rules)}",
                "a": term_hash(a), "b": term_hash(b)}


# ------------------------------------------------------------ orbit part
def apply_perm(obj, perm):
    """perm: dict old->new applied to atom values inside a typed term."""
    if is_atom(obj):
        return ("@atom", obj[1], perm.get(obj[2], obj[2]))
    return (obj[0], obj[1]) + tuple(apply_perm(a, perm) for a in obj[2:])


def orbit(obj, generators, max_orbit=DEFAULT_MAX_ORBIT):
    """Full orbit of a typed term under a permutation group generated by
    `generators` (each a dict on atom values). BFS over group action.
    Returns (canonical_term, orbit_size, complete_flag). The canonical
    representative is the least canon() string in the orbit — only
    meaningful when complete_flag is True."""
    seen = {obj}
    frontier = [obj]
    complete = True
    while frontier:
        nxt = []
        for cur in frontier:
            for g in generators:
                img = apply_perm(cur, g)
                if img not in seen:
                    if len(seen) >= max_orbit:
                        complete = False
                        frontier = []
                        break
                    seen.add(img)
                    nxt.append(img)
            if not complete:
                break
        frontier = nxt
    canonical = min(seen, key=canon)
    return canonical, len(seen), complete


def orbit_propose(a, b, generators, max_orbit=DEFAULT_MAX_ORBIT):
    """Orbit pre-filter: same canonical rep + complete orbits on both
    sides => EQUIVALENT_PROPOSED (exact check still decides)."""
    if type_of(a) != type_of(b):
        return {"status": "DISTINCT_TYPE"}
    ca, sa, ok_a = orbit(a, generators, max_orbit)
    cb, sb, ok_b = orbit(b, generators, max_orbit)
    if not (ok_a and ok_b):
        return {"status": "UNKNOWN_TRUNCATED",
                "orbit_sizes_seen": [sa, sb]}
    if ca == cb:
        return {"status": "EQUIVALENT_PROPOSED", "orbit_size": sa,
                "canonical": canon(ca), "decided_by": "exact_check_owed"}
    return {"status": "DISTINCT_WITHIN_BOUND", "orbit_sizes": [sa, sb],
            "bound": f"full orbits enumerated, cap={max_orbit}"}


def stabilizer_size(obj, generators, group_order):
    """|Stab| = |G| / |Orbit| (orbit-stabilizer theorem) — exact only
    when the orbit is complete and group_order is the true |G|."""
    _, size, complete = orbit(obj, generators)
    if not complete:
        return {"status": "UNKNOWN_TRUNCATED"}
    if group_order % size != 0:
        return {"status": "FAULT_INCONSISTENT",
                "note": "orbit size does not divide claimed group order"}
    return {"status": "OK", "stabilizer_size": group_order // size,
            "orbit_size": size}


# ------------------------------------------------------------- egglog out
def emit_egglog(rules):
    """Render ground rules as an egglog program (node-side engine).
    Ground-only subset: exactly the semantics QuotientFilter decides."""
    lines = ["; wst quotient pre-filter — generated, ground rules only"]
    for lhs, rhs in rules:
        lines.append(f"(union {canon(lhs)} {canon(rhs)})")
    lines.append("(run 1)")
    return "\n".join(lines) + "\n"


# --------------------------------------------------------------- selftest
def selftest():
    ok = []
    # Congruence: f(a) ~ f(b) once a ~ b by rule; types never cross.
    a, b = atom("Reg", "a"), atom("Reg", "b")
    f = lambda x: ("assign", "Reg", x, atom("Val", 1))  # noqa: E731
    qf = QuotientFilter(rules=[(a, b)])
    r = qf.propose(f(a), f(b))
    ok.append(("congruence proposes equivalent", r["status"] == "EQUIVALENT_PROPOSED"))
    r2 = QuotientFilter().propose(f(a), f(b))
    ok.append(("no rule => distinct within bound", r2["status"] == "DISTINCT_WITHIN_BOUND"))
    r3 = qf.propose(f(a), ("assign", "Other", a, atom("Val", 1)))
    ok.append(("type mismatch never merged", r3["status"] == "DISTINCT_TYPE"))
    try:
        QuotientFilter(rules=[(a, atom("Other", "a"))])
        ok.append(("cross-type rule rejected", False))
    except ValueError:
        ok.append(("cross-type rule rejected", True))
    # Orbit: S3 on registers {a,b,c}; swap a<->b and b<->c generate S3.
    swap_ab = {"a": "b", "b": "a"}
    swap_bc = {"b": "c", "c": "b"}
    gens = [swap_ab, swap_bc]
    obj = ("pair", "Reg", atom("Reg", "a"), atom("Reg", "c"))
    obj2 = ("pair", "Reg", atom("Reg", "c"), atom("Reg", "a"))
    r4 = orbit_propose(obj, obj2, gens)
    ok.append(("orbit proposes equivalent (Prize relabel)",
               r4["status"] == "EQUIVALENT_PROPOSED" and r4["orbit_size"] == 6))
    fixed = ("pair", "Reg", atom("Reg", "a"), atom("Reg", "a"))
    r5 = orbit_propose(obj, fixed, gens)
    ok.append(("different orbit => distinct within bound",
               r5["status"] == "DISTINCT_WITHIN_BOUND"))
    st = stabilizer_size(fixed, gens, group_order=6)
    ok.append(("orbit-stabilizer: |Stab(a,a)| = 2",
               st.get("stabilizer_size") == 2))
    r6 = orbit_propose(obj, obj2, gens, max_orbit=2)
    ok.append(("truncated orbit => UNKNOWN, never distinct",
               r6["status"] == "UNKNOWN_TRUNCATED"))
    eg = emit_egglog([(a, b)])
    ok.append(("egglog emission carries the rule", "(union" in eg and "(run 1)" in eg))
    failed = [n for n, v in ok if not v]
    for n, v in ok:
        print(("PASS " if v else "FAIL ") + n)
    print("SELFTEST", "PASS" if not failed else f"FAIL {failed}")
    return 0 if not failed else 1


if __name__ == "__main__":
    sys.exit(selftest() if "--selftest" in sys.argv else print(__doc__))
