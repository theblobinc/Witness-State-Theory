"""Exact meet-in-the-middle census of rational Fermat fourfold characters.

A sorted six-word has a unique split into its first and last three residues.
For every unit u, the residue-sum profiles of these triples must add to 3m.
Enumerating all sorted triples and joining complementary profiles therefore
enumerates every Hodge multiset exactly once, with no heuristic pruning.
This is a finite classical arithmetic certificate, not a geometric proof
or integral saturation test.
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement
import argparse
import json
import hashlib
from pathlib import Path

from fermat_rational_descent import balanced, classification, full, multiplicity, units
from fermat_stable_rescue import orbit, rescue, chain_rescue
from verify_fermat_stable_rescue import verify


def words(m):
    if m < 3:
        raise ValueError("degree must be at least 3")
    # The tests for u and m-u are equivalent for a six-word with no zeros.
    U = tuple(u for u in units(m) if 2 * u < m)
    residues = {x: tuple(u*x % m for u in U) for x in range(1, m)}
    groups = defaultdict(list)
    for a, b, c in combinations_with_replacement(range(1, m), 3):
        profile = tuple(x+y+z for x, y, z in zip(residues[a], residues[b], residues[c]))
        groups[profile].append((a, b, c))
    for profile, left in groups.items():
        right = groups.get(tuple(3*m - x for x in profile), ())
        for a in left:
            for b in right:
                if a[-1] <= b[0]:
                    yield a+b


def census(m, max_lift=3):
    U = units(m)
    counts = Counter()
    unresolved = Counter()
    multiset_count = 0
    for a in words(m):
        assert balanced(a, m, U)
        multiset_count += 1
        kind = classification(a, m, U)[0]
        n = multiplicity(a)
        counts[kind] += n
        if kind == "unresolved":
            unresolved[orbit(a, m)] += n
    # Independently expand each Galois orbit and compute its exact labelled size.
    for a, n in unresolved.items():
        conjugates = {tuple(sorted(u*x % m for x in a)) for u in U}
        assert a == min(conjugates)
        assert n == sum(multiplicity(b) for b in conjugates), ("orbit coverage", m, a)
    rows = [
        {"representative": a, "labelled_count": n,
         "rescue": rescue(a, m, max_lift) or chain_rescue(a, m)}
        for a, n in sorted(unresolved.items())
    ]
    return {"degree": m, "hodge": sum(counts.values()),
            "multisets": multiset_count, "baseline": dict(counts), "orbits": rows,
            "residual": sum(row["labelled_count"] for row in rows if row["rescue"] is None)}


def verify_against_direct(m):
    expected = full(m)
    direct = {r["character"] for r in expected["types"]}
    generated = list(words(m))
    assert len(generated) == len(set(generated)), ("duplicate", m)
    assert set(generated) == direct, ("census mismatch", m)
    actual = census(m)
    assert actual["baseline"] == expected["counts"]
    assert actual["hodge"] == expected["total"]
    return {"degree": m, "multisets": len(direct), "hodge": actual["hodge"]}


def run(start, end, max_lift):
    return {"schema": "wst-hodge-profile-census/v1",
            "max_lift": max_lift,
            "degrees": [census(m, max_lift) for m in range(start, end+1)]}


def compare_prior(result, prior_path):
    raw = Path(prior_path).read_bytes()
    prior = json.loads(raw)
    by_degree = {row["degree"]: row for row in result["degrees"]}
    for row in prior["degrees"]:
        current = by_degree[row["degree"]]
        assert row == {k: v for k, v in current.items() if k != "multisets"}
    return {"degree_records": len(prior["degrees"]), "sha256": hashlib.sha256(raw).hexdigest()}


def main():
    import sys
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--start", type=int, default=61)
    p.add_argument("--end", type=int, default=80)
    p.add_argument("--max-lift", type=int, default=3)
    p.add_argument("--direct-check", nargs="*", type=int, default=[])
    p.add_argument("--compare-prior", help="committed legacy stable-rescue JSON (range must be included)")
    args = p.parse_args()
    if args.start < 3 or args.end < args.start or args.max_lift < 1:
        p.error("require 3 <= start <= end and max-lift >= 1")
    controls = [verify_against_direct(m) for m in args.direct_check]
    result = run(args.start, args.end, args.max_lift)
    # The independent literal verifier consumes JSON arrays.
    normalized = json.loads(json.dumps(result))
    result["verification"] = verify(normalized)
    result["direct_controls"] = controls
    if args.compare_prior:
        result["prior_comparison"] = compare_prior(normalized, args.compare_prior)
    json.dump(result, sys.stdout, sort_keys=True, separators=(",", ":"))
    print()


if __name__ == "__main__":
    main()
