#!/usr/bin/env python3
"""Exact Stickelberger certificates and composite profile remainders.

The prime/power-of-two direction constructs the integer certificates used
by ``FermatStickelbergerAllDim.lean``.  For composite degrees the same
exact linear algebra exposes the signed-profile remainder after all
complementary pairs have been removed.

Everything is over Q/Z.  There are no floating-point searches, dyadic
boxes, or approximate kernel vectors: points are exact integer profiles
and a proposed profile path is checked by equality, not by a residual
tolerance.

Scope: this is the combinatorial Fermat-character layer.  It does not
formalize Shioda--Katsura cycle realization or prove the Hodge
conjecture for composite degrees.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations_with_replacement
from math import gcd, lcm
import argparse
import json
from pathlib import Path


def units(m):
    return [t for t in range(1, m) if gcd(t, m) == 1]


def full_matrix(m):
    """Rows t in (Z/m)^x, columns b=1,...,m-1: 2*((t*b) mod m)-m."""
    return [[2 * ((t * b) % m) - m for b in range(1, m)] for t in units(m)]


def odd_matrix(m):
    """Centered equations on x_a=c_a-c_{m-a}, 1<=a<m/2.

    Only one unit from each pair {t,m-t} is needed; the omitted equation
    is its negative. The middle residue for even m contributes zero.
    """
    half = [t for t in units(m) if 2 * t < m]
    return [[2 * ((t * a) % m) - m for a in range(1, (m - 1) // 2 + 1)]
            for t in half]


def rref(rows, ncols=None):
    """Exact reduced row echelon form over Q; returns (rows, pivot_cols)."""
    a = [[Q(x) for x in row] for row in rows]
    if ncols is None:
        ncols = len(a[0]) if a else 0
    pivots = []
    r = 0
    for c in range(ncols):
        p = next((i for i in range(r, len(a)) if a[i][c]), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        piv = a[r][c]
        a[r] = [x / piv for x in a[r]]
        for i in range(len(a)):
            if i != r and a[i][c]:
                factor = a[i][c]
                a[i] = [x - factor * y for x, y in zip(a[i], a[r])]
        pivots.append(c)
        r += 1
        if r == len(a):
            break
    return a[:r], pivots


def rank(rows, ncols=None):
    if ncols is None:
        ncols = len(rows[0]) if rows else 0
    return len(rref(rows, ncols)[1]) if rows else 0


def nullspace(rows, ncols):
    """An exact rational nullspace basis, as column-coordinate lists."""
    rr, pivots = rref(rows, ncols)
    pivot_set = set(pivots)
    out = []
    for free in range(ncols):
        if free in pivot_set:
            continue
        v = [Q(0)] * ncols
        v[free] = Q(1)
        for row, p in zip(rr, pivots):
            v[p] = -row[free]
        out.append(v)
    return out


def solve(columns_eq_rows, rhs):
    """Solve A x = rhs over Q, or return None when inconsistent."""
    nrows = len(columns_eq_rows)
    ncols = len(columns_eq_rows[0]) if nrows else 0
    aug = [list(map(Q, row)) + [Q(rhs[i])] for i, row in enumerate(columns_eq_rows)]
    rr, pivots = rref(aug, ncols + 1)
    if pivots and pivots[-1] == ncols:
        return None
    x = [Q(0)] * ncols
    for row, p in zip(rr, pivots):
        if p < ncols:
            x[p] = row[ncols]
    # Verify; free variables are set to zero.
    for i, row in enumerate(columns_eq_rows):
        if sum(Q(row[j]) * x[j] for j in range(ncols)) != Q(rhs[i]):
            return None
    return x


def solve_row_combination(matrix, target):
    """Find rational x with x^T matrix = target, or None."""
    if not matrix:
        return [] if all(Q(x) == 0 for x in target) else None
    transpose = list(zip(*matrix))
    return solve([list(row) for row in transpose], list(target))


def primitive_integer_vector(v):
    den = 1
    for x in v:
        den = lcm(den, Q(x).denominator)
    ints = [int(Q(x) * den) for x in v]
    g = 0
    for x in ints:
        g = gcd(g, abs(x))
    if g > 1:
        ints = [x // g for x in ints]
    return ints


def construct_certificate(m):
    """Construct and exactly verify the Lean `checkCert` data, if possible."""
    if m < 3:
        raise ValueError("m must be at least 3")
    ts = units(m)
    g = full_matrix(m)
    h = (m - 1) // 2
    rational_rows = []
    for a in range(1, h + 1):
        target = [0] * (m - 1)
        target[a - 1] = 1
        target[m - a - 1] = -1
        x = solve_row_combination(g, target)
        if x is None:
            return None
        rational_rows.append(x)
    den = 1
    for row in rational_rows:
        for x in row:
            den = lcm(den, x.denominator)
    lam = [[int(den * x) for x in row] for row in rational_rows]
    cert = {"m": m, "units": ts, "D": den, "lambda": lam}
    assert verify_certificate(cert)
    return cert


def verify_certificate(cert):
    m, ts, den, lam = cert["m"], cert["units"], cert["D"], cert["lambda"]
    if den <= 0 or ts != units(m) or len(lam) != (m - 1) // 2:
        return False
    g = full_matrix(m)
    for a, row in enumerate(lam, start=1):
        if len(row) != len(ts):
            return False
        for b in range(1, m):
            lhs = sum(row[i] * g[i][b - 1] for i in range(len(ts)))
            rhs = den if b == a else -den if b == m - a else 0
            if lhs != rhs:
                return False
    return True


def emit_lean_certificate(cert):
    m = cert["m"]
    ts = "[" + ", ".join(str(x) for x in cert["units"]) + "]"
    rows = ", ".join("[" + ", ".join(str(x) for x in row) + "]"
                      for row in cert["lambda"])
    return (f"theorem cert_{m} : checkCert {m} {ts} {cert['D']}\n"
            f"    [{rows}] = true := by\n"
            "  decide\n\n"
            f"theorem fermat_{m}_allDim (γ : List ℕ) :\n"
            f"    IsHodgeChar {m} γ ↔ ∃ ps : List ℕ, "
            f"(∀ a ∈ ps, 0 < a ∧ 2 * a ≤ {m}) ∧ γ.Perm (pairJoin {m} ps) :=\n"
            f"  hodgeChar_iff_pairJoin_of_cert (by norm_num) cert_{m} γ\n")


def signed_profile(m, word):
    n = (m - 1) // 2
    out = [0] * n
    for a in word:
        if not 0 < a < m:
            raise ValueError("word entries must lie in 1..m-1")
        if 2 * a < m:
            out[a - 1] += 1
        elif 2 * a > m:
            out[m - a - 1] -= 1
    return tuple(out)


def is_hodge_word(m, word):
    return (len(word) >= 2 and len(word) % 2 == 0 and
            all(0 < a < m for a in word) and
            sum(word) % m == 0 and
            all(sum((t * a) % m for a in word) * 2 == len(word) * m
                for t in units(m)))


def counts_of_word(m, word):
    counts = [0] * (m - 1)
    for a in word:
        counts[a - 1] += 1
    return counts


def word_of_counts(m, counts):
    out = []
    for a, c in enumerate(counts, start=1):
        if c < 0:
            raise ValueError("counts must be nonnegative")
        out.extend([a] * int(c))
    return out


def signature_word_profiles(m, word_length):
    """Signed profiles of Hodge words of one even length.

    A word is represented by a half tuple s plus complements of another
    half tuple r.  It is Hodge exactly when s and r have the same
    weight key over one unit from each opposite pair.  Differences
    against the first representative in each key class span the same
    signed-profile space as all words of this length.
    """
    if word_length < 2 or word_length % 2:
        raise ValueError("word_length must be even and at least 2")
    half_units = [t for t in units(m) if 2 * t < m]
    representatives = {}
    out = {}
    for half in combinations_with_replacement(range(1, m), word_length // 2):
        key = tuple(sum((t * a) % m for a in half) for t in half_units)
        rep = representatives.setdefault(key, half)
        if rep == half:
            continue
        word = tuple(half) + tuple(m - a for a in rep)
        assert is_hodge_word(m, list(word))
        profile = signed_profile(m, word)
        if any(profile):
            out.setdefault(profile, list(word))
    return out


def select_profile_basis(m, max_word_length=8):
    """Select generators by increasing length, preserving innovations.

    A candidate is kept if it grows the rational rank (Gate 1) or is
    rationally dependent but enlarges the generated Z-lattice
    (Gate 2, Hermite-basis membership).  Kept items record which gate
    accepted them in ``accepted_as``; ``cumulative_rank`` remains the
    rational rank, ``cumulative_selected`` counts all kept items.
    """
    by_length = {}
    selected = []
    selected_profiles = []
    current_rank = 0
    for length in range(4, max_word_length + 1, 2):
        profiles = signature_word_profiles(m, length)
        by_length[length] = {"profile_count": len(profiles)}
        for profile in sorted(profiles):
            kind, keep = _acceptance(selected_profiles, profile,
                                      (m - 1) // 2, current_rank)
            if keep:
                selected_profiles.append(list(profile))
                selected.append({"profile": list(profile),
                                 "word": profiles[profile],
                                 "word_length": length,
                                 "accepted_as": kind})
                if kind == "rational":
                    current_rank += 1
        by_length[length]["cumulative_rank"] = current_rank
        by_length[length]["cumulative_selected"] = len(selected)
    return selected, by_length


def act_on_profile(m, unit, profile):
    out = [0] * len(profile)
    for i, c in enumerate(profile, start=1):
        if not c:
            continue
        a = (unit * i) % m
        if 2 * a < m:
            out[a - 1] += c
        elif 2 * a > m:
            out[m - a - 1] -= c
    return tuple(out)


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def mobius(n):
    if n == 1:
        return 1
    factors = 0
    x = n
    p = 2
    while p * p <= x:
        if x % p == 0:
            factors += 1
            x //= p
            if x % p == 0:
                return 0
        p += 1 if p == 2 else 2
    if x > 1:
        factors += 1
    return -1 if factors % 2 else 1


def conductor_remainder(m):
    """Conductor dimensions of ker(B) modulo length-4 (surface) profiles."""
    n = (m - 1) // 2
    us = units(m)
    kernel = [primitive_integer_vector(v) for v in nullspace(odd_matrix(m), n)]
    surface = list(signature_word_profiles(m, 4))
    surface_rank = rank([list(v) for v in surface], n) if surface else 0
    cumulative = {}
    for f in divisors(m):
        group = [u for u in us if u % f == 1 % f]
        invariants = []
        for v in kernel:
            total = [0] * n
            for u in group:
                acted = act_on_profile(m, u, v)
                total = [x + y for x, y in zip(total, acted)]
            if any(total):
                invariants.append(total)
        rows = [list(v) for v in surface] + invariants
        cumulative[f] = (rank(rows, n) if rows else 0) - surface_rank
    exact = {}
    for f in divisors(m):
        value = sum(mobius(f // e) * cumulative[e] for e in divisors(f))
        if value:
            exact[str(f)] = int(value)
    return exact


def _det_bareiss(matrix):
    """Exact integer determinant (Bareiss); matrix must be square."""
    n = len(matrix)
    a = [row[:] for row in matrix]
    sign = 1
    prev = 1
    for k in range(n - 1):
        if a[k][k] == 0:
            p = next((i for i in range(k + 1, n) if a[i][k]), None)
            if p is None:
                return 0
            a[k], a[p] = a[p], a[k]
            sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                a[i][j] = (a[i][j] * a[k][k] - a[i][k] * a[k][j]) // prev
            a[i][k] = 0
        prev = a[k][k]
    return sign * a[n - 1][n - 1] if n else 1


def _xgcd(a, b):
    """(g, s, t) with s*a + t*b = g = gcd(a, b) >= 0."""
    if b == 0:
        return (abs(a), 1 if a >= 0 else -1, 0)
    g, s1, t1 = _xgcd(b, a % b)
    return (g, t1, s1 - (a // b) * t1)


def hermite_basis(profiles):
    """Row-style Hermite normal form basis of the generated Z-lattice.

    Column-by-column unimodular gcd elimination over the whole
    generating matrix, then reduction of entries above each pivot
    into [0, pivot).  This is the Gate-2 data structure: rationally
    dependent generators that enlarge the integral lattice change
    this basis even though they add no rank (e.g. (1,1) after
    (2,0),(0,2)).
    """
    a = [list(map(int, p)) for p in profiles if any(p)]
    if not a:
        return []
    n = len(a[0])
    r = 0
    for col in range(n):
        if r >= len(a):
            break
        # Move a row with a nonzero entry in this column into place.
        piv = next((i for i in range(r, len(a)) if a[i][col]), None)
        if piv is None:
            continue
        a[r], a[piv] = a[piv], a[r]
        # Gcd-eliminate every other row's entry in this column.
        for i in range(r + 1, len(a)):
            if a[i][col] == 0:
                continue
            g, s, t = _xgcd(a[r][col], a[i][col])
            row_r, row_i = a[r], a[i]
            a[r] = [s * x + t * y for x, y in zip(row_r, row_i)]
            a[i] = [(row_i[col] // g) * x - (row_r[col] // g) * y
                    for x, y in zip(row_r, row_i)]
        if a[r][col] < 0:
            a[r] = [-x for x in a[r]]
        r += 1
    a = [row for row in a if any(row)]
    # Reduce entries above each pivot into [0, pivot).
    pivots = [next(i for i, x in enumerate(row) if x) for row in a]
    for k in range(len(a) - 1, -1, -1):
        col = pivots[k]
        for i in range(k):
            if a[i][col]:
                f = a[i][col] // a[k][col]
                a[i] = [x - f * y for x, y in zip(a[i], a[k])]
    return a


def in_generated_lattice(profiles, target, basis=None):
    """True iff target lies in the Z-lattice generated by profiles.

    Uses the Hermite basis of the *whole* generating set, so
    rationally dependent generators are never silently discarded
    (the corrected Gate-2 membership test).
    """
    v = list(map(int, target))
    if not any(v):
        return True
    if basis is None:
        basis = hermite_basis(profiles)
    for b in basis:
        piv = next(i for i, x in enumerate(b) if x)
        if v[piv] % b[piv]:
            return False
        f = v[piv] // b[piv]
        v = [x - f * y for x, y in zip(v, b)]
    return not any(v)


def _acceptance(selected_profiles, profile, ncols, current_rank=None):
    """Gate-1/Gate-2 acceptance of one candidate against a selected set.

    Returns ("rational", True) if rank grows, ("integral", True) if
    the candidate is rationally dependent but enlarges the generated
    Z-lattice, else (None, False).  Corrected Gate 2: a rationally
    dependent candidate is kept whenever it is outside the lattice
    generated so far (Hermite-basis membership over the whole set).
    """
    profile = list(profile)
    if not any(profile):
        return None, False
    if current_rank is None:
        current_rank = rank(selected_profiles, ncols)
    cand = [list(p) for p in selected_profiles] + [profile]
    if rank(cand, ncols) > current_rank:
        return "rational", True
    if not in_generated_lattice(selected_profiles, profile):
        return "integral", True
    return None, False


def lattice_index_in_saturation(profiles):
    """Index of the generated lattice in its saturation, via minor gcd.

    For a rank-d sublattice of Z^n, the gcd of its d x d minors equals
    the index in the saturation (Pluecker coordinates of a saturated
    lattice are coprime).  Returns None when profiles is empty.
    """
    rows = [list(p) for p in profiles]
    if not rows:
        return None
    from itertools import combinations
    d = rank(rows, len(rows[0]))
    if d == 0:
        return None
    # gcd over ALL d x d minors (all row and column subsets) of a
    # generating matrix: adding a Z-combination row does not change
    # the ideal generated by the minors, so this is the index for any
    # generating set, redundant or not.
    g = 0
    for rws in combinations(range(len(rows)), d):
        for cols in combinations(range(len(rows[0])), d):
            minor = _det_bareiss([[rows[r][c] for c in cols] for r in rws])
            g = gcd(g, minor)
            if g == 1:
                return 1
    return g


def word_of_signed_profile(m, profile):
    """Lift a signed profile to the canonical word (may be odd length)."""
    out = []
    for idx, v in enumerate(profile, start=1):
        if v > 0:
            out.extend([idx] * v)
        elif v < 0:
            out.extend([m - idx] * (-v))
    return sorted(out)


def distribution_words(m):
    """Hodge words from the distribution identity, for odd p with m=pq.

    For every unit t and 1<=a<q the exact identity
    sum_{j=0}^{p-1} g_m(t, a+jq) = g_m(t, p*a) holds, so for odd p the
    word [a, a+q, ..., a+(p-1)q, m-p*a] (even length p+1) is Hodge.
    Conductor label is q.  Verified exhaustively in the test suite.
    """
    out = []
    for p in divisors(m):
        if p < 3 or p % 2 == 0 or p == m:
            continue
        q = m // p
        if q < 2:
            continue
        for a in range(1, q):
            word = [a + j * q for j in range(p)] + [m - p * a]
            assert is_hodge_word(m, word), (m, p, q, a, word)
            out.append({"p": p, "q": q, "a": a, "conductor": q,
                        "word": word, "word_length": len(word),
                        "profile": list(signed_profile(m, word))})
    return out


def select_distribution_basis(m):
    """Greedy Gate-1/Gate-2 generating set of distribution_words.

    Same preservation rule as select_profile_basis: rank growth or
    integral lattice enlargement.  The result is a generating set of
    the distribution lattice (usually, but not by construction always,
    rationally independent); use distribution_rank for its rank.
    """
    selected = []
    selected_profiles = []
    current_rank = 0
    for item in distribution_words(m):
        kind, keep = _acceptance(selected_profiles, item["profile"],
                                  (m - 1) // 2, current_rank)
        if keep:
            item = dict(item, accepted_as=kind)
            selected.append(item)
            selected_profiles.append(item["profile"])
            if kind == "rational":
                current_rank += 1
    return selected


def distribution_rank(m, basis=None):
    if basis is None:
        basis = select_distribution_basis(m)
    if not basis:
        return 0
    return rank([item["profile"] for item in basis], (m - 1) // 2)


def integral_coefficients(basis_profiles, profile):
    """Coefficients of profile over an independent basis, or None.

    Returns (coeffs, all_integral).  This tests membership in the
    lattice generated by this independent basis only; for membership
    in the lattice of an arbitrary (possibly redundant) generating
    set use in_generated_lattice, which is the corrected Gate-2 test.
    """
    items = [{"profile": list(p)} for p in basis_profiles]
    coeffs = _solve_profile(items, list(profile))
    if coeffs is None:
        return None, False
    return coeffs, all(c.denominator == 1 for c in coeffs)


def distribution_saturation_certificate(m):
    """Exact per-degree saturation certificate for the distribution lattice.

    Computes the distribution generating set, its rank and index in
    saturation, and -- when the rational basis profiles sum to an
    even vector whose half is a Hodge word outside the lattice --
    that missing saturation class, verifying that adjoining it
    saturates (index 1).  This is an exact finite certificate for
    the given degree; the general coprime-pq index theorem (index 2
    via the CRT half-integer coset, index 1 for the prime-square
    family) is recorded as a proved-by-ChatGPT derivation in the lab
    docs and is verified here degree by degree, not yet a general
    Lean theorem.
    """
    kernel_dim = len(nullspace(odd_matrix(m), (m - 1) // 2))
    basis = select_distribution_basis(m)
    profiles = [item["profile"] for item in basis]
    r = rank(profiles, (m - 1) // 2) if profiles else 0
    spans = r == kernel_dim
    index = lattice_index_in_saturation(profiles) if spans and profiles else None
    missing_word = None
    missing_profile = None
    index_after = None
    rational_profiles = [item["profile"] for item in basis
                         if item.get("accepted_as") == "rational"]
    if spans and rational_profiles:
        total = [sum(p[i] for p in rational_profiles)
                 for i in range((m - 1) // 2)]
        if all(v % 2 == 0 for v in total):
            half = [v // 2 for v in total]
            word = word_of_signed_profile(m, half)
            if (any(half) and is_hodge_word(m, word)
                    and not in_generated_lattice(profiles, half)):
                missing_word = word
                missing_profile = half
                index_after = lattice_index_in_saturation(profiles + [half])
    return {
        "degree": m,
        "odd_kernel_dimension": kernel_dim,
        "distribution_rank": r,
        "distribution_selected_count": len(basis),
        "spans_odd_kernel_over_Q": spans,
        "lattice_index_in_saturation": index,
        "saturated": index == 1,
        "missing_saturation_word": missing_word,
        "missing_saturation_profile": missing_profile,
        "index_after_adjoining_missing": index_after,
    }


def _is_composite(m):
    return any(m % d == 0 for d in range(2, int(m ** 0.5) + 1))


def audit_degree(m, max_word_length=8):
    if m < 3:
        raise ValueError("m must be at least 3")
    full = full_matrix(m)
    full_rank = rank(full, m - 1)
    full_kernel = (m - 1) - full_rank
    symmetric_dim = (m - 1) // 2 + (1 if m % 2 == 0 else 0)
    cert = construct_certificate(m)
    kernel = nullspace(odd_matrix(m), (m - 1) // 2)
    basis, by_length = select_profile_basis(m, max_word_length)
    first_full = next((length for length, row in by_length.items()
                       if row["cumulative_rank"] == len(kernel)), None)
    odd_rows = len(units(m)) // 2
    odd_columns = (m - 1) // 2
    dist_cert = distribution_saturation_certificate(m)
    dist_basis = select_distribution_basis(m)
    dist_rank = dist_cert["distribution_rank"]
    dist_index = dist_cert["lattice_index_in_saturation"]
    return {
        "degree": m,
        "composite": _is_composite(m),
        "odd_matrix_rows_phi_over_2": odd_rows,
        "odd_matrix_columns": odd_columns,
        "row_count_forces_nonzero_odd_kernel": odd_rows < odd_columns,
        "pair_certificate_exists": cert is not None,
        "certificate_D": cert["D"] if cert else None,
        "full_rank": full_rank,
        "full_kernel_dimension": full_kernel,
        "symmetric_pair_dimension": symmetric_dim,
        "full_dimension_defect": full_kernel - symmetric_dim,
        "odd_kernel_dimension": len(kernel),
        "generated_profile_rank_by_word_length": {
            str(k): v["cumulative_rank"] for k, v in by_length.items()},
        "first_word_length_spanning_odd_kernel_over_Q": first_full,
        "surface_remainder_conductors": conductor_remainder(m),
        "selected_profile_basis": basis,
        "distribution_basis": dist_basis,
        "distribution_rank": dist_rank,
        "distribution_selected_count": len(dist_basis),
        "distribution_spans_odd_kernel_over_Q": dist_rank == len(kernel),
        "distribution_lattice_index_in_saturation": dist_index,
        "distribution_lattice_saturated": dist_index == 1,
        "distribution_saturation_certificate": dist_cert,
    }


def _solve_profile(items, profile):
    if not any(profile):
        return [Q(0)] * len(items)
    if not items:
        return None
    columns = [[item["profile"][r] for item in items]
               for r in range(len(profile))]
    return solve(columns, profile)


def _innovation_tiers(m, basis, by_length, profile):
    """Exact quotient-residual gate by cumulative generator word length.

    The innovation at a tier is the target profile modulo the span
    already generated.  It is zero exactly when the displayed profile
    is in that span; otherwise the gate opens the next length tier.
    This is a definition used by this gate, not a claim about a neural
    architecture supplied by the associate.
    """
    kernel_dim = len(nullspace(odd_matrix(m), (m - 1) // 2))
    tiers = []
    for length in sorted(by_length):
        subset = [item for item in basis if item["word_length"] <= length]
        coeffs = _solve_profile(subset, profile)
        tiers.append({
            "max_generator_word_length": length,
            "generated_rank": by_length[length]["cumulative_rank"],
            "odd_kernel_quotient_dimension":
                kernel_dim - by_length[length]["cumulative_rank"],
            "innovation_zero_for_this_profile": coeffs is not None,
            "integral_innovation_zero_for_this_profile":
                coeffs is not None and in_generated_lattice(
                    [item["profile"] for item in subset], profile),
        })
    return tiers


def decompose_signed_profile(m, word, max_word_length=8):
    """Exact scaled profile path for one finite Hodge word.

    The returned identity is in the signed-profile group:
    denominator * profile(word) is the sum of the listed oriented
    generator profiles.  This is a finite candidate path, not by itself
    a geometric algebraic-cycle decomposition.
    """
    if not is_hodge_word(m, word):
        raise ValueError("word is not a Hodge word for this degree")
    counts = counts_of_word(m, word)
    pair_counts = [0] * (m - 1)
    for a in range(1, (m - 1) // 2 + 1):
        k = min(counts[a - 1], counts[m - a - 1])
        pair_counts[a - 1] = pair_counts[m - a - 1] = k
    if m % 2 == 0:
        pair_counts[m // 2 - 1] = 2 * (counts[m // 2 - 1] // 2)
    remainder = [x - y for x, y in zip(counts, pair_counts)]
    profile = list(signed_profile(m, word))
    sign_chamber = "".join("+" if x > 0 else "-" if x < 0 else "0"
                           for x in profile)
    basis, by_length = select_profile_basis(m, max_word_length)
    tiers = _innovation_tiers(m, basis, by_length, profile)
    gate_tier = next((t["max_generator_word_length"] for t in tiers
                      if t["innovation_zero_for_this_profile"]), None)
    if not any(profile):
        return {"degree": m, "word": list(word), "status": "pair_only",
                "pair_word": word_of_counts(m, pair_counts),
                "remainder_word": word_of_counts(m, remainder),
                "signed_profile": profile, "sign_chamber": sign_chamber,
                "innovation_tiers": tiers,
                "innovation_gate_first_zero_tier": gate_tier,
                "denominator": 1, "steps": []}
    if not basis:
        return {"degree": m, "word": list(word),
                "status": "not_spanned_by_generated_profiles",
                "pair_word": word_of_counts(m, pair_counts),
                "remainder_word": word_of_counts(m, remainder),
                "signed_profile": profile, "sign_chamber": sign_chamber,
                "innovation_tiers": tiers,
                "innovation_gate_first_zero_tier": gate_tier}
    coeffs = _solve_profile(basis, profile)
    if coeffs is None:
        return {"degree": m, "word": list(word),
                "status": "not_spanned_by_generated_profiles",
                "pair_word": word_of_counts(m, pair_counts),
                "remainder_word": word_of_counts(m, remainder),
                "signed_profile": profile, "sign_chamber": sign_chamber,
                "innovation_tiers": tiers,
                "innovation_gate_first_zero_tier": gate_tier,
                "generated_by_length": by_length}
    denominator = 1
    for q in coeffs:
        denominator = lcm(denominator, q.denominator)
    steps = []
    remaining = [denominator * x for x in profile]
    for item, q in zip(basis, coeffs):
        k = int(denominator * q)
        if not k:
            continue
        oriented = item["word"] if k > 0 else [m - a for a in item["word"]]
        oriented_profile = signed_profile(m, oriented)
        for _ in range(abs(k)):
            remaining = [x - y for x, y in zip(remaining, oriented_profile)]
        steps.append({"generator_word": oriented,
                      "generator_profile": list(oriented_profile),
                      "multiplicity": abs(k),
                      "remaining_profile_after": remaining.copy()})
    assert not any(remaining)
    return {"degree": m, "word": list(word),
            "status": "scaled_signed_profile_path_found",
            "pair_word": word_of_counts(m, pair_counts),
            "remainder_word": word_of_counts(m, remainder),
            "signed_profile": profile, "sign_chamber": sign_chamber,
            "innovation_tiers": tiers,
            "innovation_gate_first_zero_tier": gate_tier,
            "denominator": denominator, "steps": steps,
            "interpretation": (
                "exact path in the signed-profile group after clearing "
                "the displayed denominator; geometric realization of the "
                "generator words and transfer to the original dimension "
                "are separate obligations")}


def run_audit(min_degree, max_degree, max_word_length):
    rows = [audit_degree(m, max_word_length)
            for m in range(min_degree, max_degree + 1)]
    return {"schema": "wst-fermat-stickelberger-certificates/v1",
            "max_word_length": max_word_length,
            "degrees": rows,
            "scope": ("Exact rational combinatorics of Fermat Hodge "
                      "characters. Pair certificates are all-dimension "
                      "at the character level; composite profile spans "
                      "are candidate-generation evidence, not a Hodge "
                      "conjecture proof.")}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--min-degree", type=int, default=3)
    p.add_argument("--max-degree", type=int, default=43)
    p.add_argument("--max-word-length", type=int, default=8)
    p.add_argument("--emit-lean-certificate", type=int, metavar="M")
    p.add_argument("--decompose", nargs="+", type=int,
                   metavar="N", help="degree followed by word entries")
    p.add_argument("--json-out", type=Path)
    a = p.parse_args()
    if a.emit_lean_certificate is not None:
        cert = construct_certificate(a.emit_lean_certificate)
        if cert is None:
            raise SystemExit("no pair certificate exists for this degree")
        print(emit_lean_certificate(cert), end="")
        return
    if a.decompose:
        if len(a.decompose) < 3:
            p.error("--decompose needs a degree and a word")
        result = decompose_signed_profile(
            a.decompose[0], a.decompose[1:], a.max_word_length)
    else:
        result = run_audit(a.min_degree, a.max_degree, a.max_word_length)
    text = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if a.json_out:
        a.json_out.write_text(text)
    else:
        print(text, end="")


if __name__ == "__main__":
    main()


