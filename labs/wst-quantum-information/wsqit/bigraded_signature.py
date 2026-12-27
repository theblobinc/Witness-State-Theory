"""Bigraded homological witness signatures (Khovanov-style).

The witness is the bigraded object itself: the homology of the cube of
resolutions of an explicit diagram (the same diagram records as
wsqit.jones_polynomial), computed exactly over Q.  Each state of the
cube contributes a tensor power of V = Q[1] + Q[X] (1 in quantum degree
+1, X in quantum degree -1); the differential is the signed sum of the
saddle maps, multiplication m for a merge saddle and comultiplication
Delta for a split saddle.  Homological degree i is the number of
1-resolutions; quantum degree j is i plus the label degree of the basis
element, so every saddle map preserves j and raises i by one.

The graded Euler characteristic sum (-1)^i q^j rank Kh^{i,j} is the
collapsed observable: a single Laurent polynomial obtained by
forgetting the bigraded witness.  The two are carried as separate
typed parts of the record -- the bigraded rank table is the witness,
the Euler terms are its collapse -- and are never identified with one
another.  Writhe normalization shifts (i, j) by the diagram's crossing
sign counts; the unnormalized and normalized tables are likewise kept
distinct.

Resolution convention: per crossing, the 0-resolution is the smoothing
carrying the A exponent in the Kauffman bracket of
wsqit.jones_polynomial (pairing index 0 for a positive crossing,
pairing index 1 for a negative one); the 1-resolution is the other
smoothing.  With this convention the chain-level graded Euler
characteristic is a state sum over the same loop counts the bracket
uses, which the verification suite checks independently.
"""
from fractions import Fraction

from .jones_polynomial import _PAIRINGS, _diagram
from .wst_scalar import pack

MAX_CROSSINGS = 10


def _loops(conn, smooth):
    """Loops of one state as sorted lists of ports (union-find over
    the arc connections and the state's smoothing pairings)."""
    parent = list(range(max(conn) + 1)) if conn else [0]

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    def union(a, b):
        ra, rb = find(a), find(b)
        if ra != rb:
            parent[ra] = rb

    for a, b in conn.items():
        union(a, b)
    for a, b in smooth.items():
        union(a, b)
    groups = {}
    for p in conn:
        groups.setdefault(find(p), []).append(p)
    return sorted((sorted(g) for g in groups.values()),
                  key=lambda g: g[0])


def _states(components, signs):
    """All cube states: (u tuple, loops, basis) with basis a list of
    (label tuple, j) where a label is 0 for 1 and 1 for X."""
    conn = _diagram(components, signs)
    n = len(signs)
    if n > MAX_CROSSINGS:
        raise ValueError("bounded crossing count required")
    out = []
    for state in range(1 << n):
        smooth = {}
        u = []
        for c in range(n):
            bit = (state >> c) & 1
            u.append(bit if signs[c] > 0 else 1 - bit)
            for a, b in _PAIRINGS[bit]:
                smooth[4 * c + a] = 4 * c + b
                smooth[4 * c + b] = 4 * c + a
        loops = _loops(conn, smooth)
        if not loops:
            # a crossing-free diagram: one loop per component
            loops = [[-k - 1] for k in range(len(components))]
        basis = []
        big_l = len(loops)
        for mask in range(1 << big_l):
            labels = tuple((mask >> k) & 1 for k in range(big_l))
            v = sum(1 if lab == 0 else -1 for lab in labels)
            basis.append((labels, sum(u) + v))
        out.append((tuple(u), loops, basis))
    return out


def _saddle(before, after, c):
    """The saddle map at crossing c between two adjacent states, as a
    dict {(in labels): {out labels: Fraction coeff}} over the affected
    loops; unaffected loops are handled by the caller as identity."""
    ports = [4 * c + k for k in range(4)]
    b_loops, a_loops = before, after

    def loop_idx(loops, port):
        for i, g in enumerate(loops):
            if port in g:
                return i
        raise ArithmeticError("port not in any loop")

    b_aff = sorted({loop_idx(b_loops, p) for p in ports})
    a_aff = sorted({loop_idx(a_loops, p) for p in ports})
    if len(b_aff) == 2 and len(a_aff) == 1:
        # merge: m on the two affected factors, in loop order
        table = {}
        for x in (0, 1):
            for y in (0, 1):
                if x == 1 and y == 1:
                    continue  # m(X, X) = 0
                table[(x, y)] = {(x | y,): Fraction(1)}
        return b_aff, a_aff, table
    if len(b_aff) == 1 and len(a_aff) == 2:
        # split: Delta(1) = 1|X + X|1, Delta(X) = X|X
        table = {(0,): {(0, 1): Fraction(1), (1, 0): Fraction(1)},
                 (1,): {(1, 1): Fraction(1)}}
        return b_aff, a_aff, table
    raise ArithmeticError("saddle is neither merge nor split")


def _complex(components, signs):
    """Chain groups and differentials over Q.

    Returns (groups, diffs): groups[i] is a list of (state index,
    labels, j); diffs[i] is a matrix as a list of dicts
    {row: Fraction} per column, from degree i to degree i + 1."""
    states = _states(components, signs)
    n = len(signs)
    by_u = {}
    for idx, (u, loops, basis) in enumerate(states):
        by_u[u] = idx
    max_i = n
    groups = [[] for _ in range(max_i + 1)]
    index = {}
    for idx, (u, loops, basis) in enumerate(states):
        i = sum(u)
        for labels, j in basis:
            index[(idx, labels)] = (i, len(groups[i]), j)
            groups[i].append((idx, labels, j))
    diffs = []
    for i in range(max_i):
        cols = []
        for (idx, labels, j) in groups[i]:
            u, loops, _ = states[idx]
            col = {}
            for c in range(n):
                if u[c] != 0:
                    continue
                u2 = list(u)
                u2[c] = 1
                idx2 = by_u[tuple(u2)]
                loops2 = states[idx2][1]
                sign = Fraction(-1 if sum(u[:c]) % 2 else 1)
                b_aff, a_aff, table = _saddle(loops, loops2, c)
                in_key = tuple(labels[k] for k in b_aff)
                if in_key not in table:
                    continue
                rest_b = [k for k in range(len(loops)) if k not in b_aff]
                rest_a = [k for k in range(len(loops2)) if k not in a_aff]
                # unaffected loops are identified by their port sets
                b_map = {tuple(loops[k]): labels[k] for k in rest_b}
                if set(b_map) != {tuple(loops2[k]) for k in rest_a}:
                    raise ArithmeticError("unaffected loops changed")
                for out_key, coeff in table[in_key].items():
                    new_labels = [None] * len(loops2)
                    for k in rest_a:
                        new_labels[k] = b_map[tuple(loops2[k])]
                    for t, k in enumerate(a_aff):
                        new_labels[k] = out_key[t]
                    row = index[(idx2, tuple(new_labels))][1]
                    col[row] = col.get(row, Fraction(0)) + sign * coeff
            cols.append({r: v for r, v in col.items() if v})
        diffs.append(cols)
    return groups, diffs, states


def _rank(matrix_cols, n_rows):
    """Rank over Q of a matrix given by columns of {row: Fraction}."""
    rows = {}
    rank = 0
    for col in matrix_cols:
        v = dict(col)
        while v:
            piv = min(v)
            if piv not in rows:
                rows[piv] = v
                rank += 1
                break
            lead = rows[piv]
            factor = v[piv] / lead[piv]
            for r, val in lead.items():
                nv = v.get(r, Fraction(0)) - factor * val
                if nv:
                    v[r] = nv
                elif r in v:
                    del v[r]
    return rank


def _homology_ranks(components, signs):
    """{(i, j): rank} of the homology over Q, plus the chain ranks."""
    groups, diffs, states = _complex(components, signs)
    n = len(signs)
    chain = {}
    for i, g in enumerate(groups):
        for (_, _, j) in g:
            chain[(i, j)] = chain.get((i, j), 0) + 1
    # ranks of differentials restricted per j (d preserves j)
    homology = {}
    for i in range(n + 1):
        js = sorted({j for (_, _, j) in groups[i]})
        for j in js:
            dim_c = chain.get((i, j), 0)
            # d_i restricted to grade j: columns of groups[i] at grade j
            rank_out = 0
            if i < n:
                cols = []
                rows_j = {r for r, (_, _, jj) in enumerate(groups[i + 1])
                          if jj == j}
                remap = {r: t for t, r in enumerate(sorted(rows_j))}
                for cidx, (_, _, jj) in enumerate(groups[i]):
                    if jj != j:
                        continue
                    cols.append({remap[r]: v for r, v in
                                 diffs[i][cidx].items() if r in remap})
                rank_out = _rank(cols, len(rows_j))
            rank_in = 0
            if i > 0:
                cols = []
                rows_here = {r for r, (_, _, jj) in enumerate(groups[i])
                             if jj == j}
                remap = {r: t for t, r in enumerate(sorted(rows_here))}
                for cidx, (_, _, jj) in enumerate(groups[i - 1]):
                    if jj != j:
                        continue
                    cols.append({remap[r]: v for r, v in
                                 diffs[i - 1][cidx].items() if r in remap})
                rank_in = _rank(cols, len(rows_here))
            h = dim_c - rank_out - rank_in
            if h:
                homology[(i, j)] = h
    return homology, chain, groups, diffs


def _euler(ranks):
    """Graded Euler characteristic {j: coefficient} of a rank table."""
    out = {}
    for (i, j), r in ranks.items():
        out[j] = out.get(j, 0) + (-1 if i % 2 else 1) * r
    return {j: c for j, c in out.items() if c}


def bigraded_signature(components, signs):
    """The bigraded witness record for one explicit diagram: the
    homology rank table (the witness), its writhe-normalized form, and
    the graded Euler characteristic (the collapsed observable), kept
    as distinct typed parts."""
    homology, chain, _, _ = _homology_ranks(components, signs)
    n_plus = sum(1 for s in signs if s > 0)
    n_minus = sum(1 for s in signs if s < 0)
    normalized = {}
    for (i, j), r in homology.items():
        key = (i - n_minus, j + n_plus - 2 * n_minus)
        normalized[key] = normalized.get(key, 0) + r

    def table_wire(table):
        return [{"i": pack("Z", i), "j": pack("Z", j),
                 "rank": pack("Z", r)}
                for (i, j), r in sorted(table.items())]

    def euler_wire(table):
        return [{"j": pack("Z", j), "coeff": pack("Z", c)}
                for j, c in sorted(_euler(table).items())]

    return {"profile": "wsqit-bigraded-signature/v1",
            "crossing_count": pack("Z", len(signs)),
            "component_count": pack("Z", len(components)),
            "writhe": pack("Z", sum(signs)),
            "total_rank": pack("Z", sum(homology.values())),
            "homology": table_wire(homology),
            "normalized_homology": table_wire(normalized),
            "euler_terms": euler_wire(homology),
            "normalized_euler_terms": euler_wire(normalized)}


def _differentials(components, signs):
    """Exposed for the verification suite: (groups, diffs)."""
    groups, diffs, _ = _complex(components, signs)
    return groups, diffs
