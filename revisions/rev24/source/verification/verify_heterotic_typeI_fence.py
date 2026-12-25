"""Heterotic / Type I beyond-tadpole fence (Tier T2.7 / B8, fenced sub-item).

Section 11.6.4, Proposition 11.6d.  Section 6.6.1 checks the heterotic
internal lattices and the Type I transverse-channel tadpole.  This
suite shows exactly what those checks fix and what they cannot see,
in exact integer arithmetic (vectors scaled by 2, so the half-integer
E8 roots are integral; a root has scaled norm-squared 8).

Heterotic side.  Both rank-sixteen lattices of Section 6.6.1 carry
480 roots and, with the 16 Cartan currents, 496 currents:
  - D16+: 480 roots +-e_i +- e_j, all in one system;
  - E8 + E8: 240 roots per factor (112 integer + 128 half-integer).
Even the aggregate structure-constant support collapses: the number
of unordered root pairs (r, s) with r + s again a root is 13,440 in
both cases.  What differs is the factorisation structure, which is
what amplitudes beyond the partition function see: the root graph
(edge iff inner product != 0) is connected (one component of 480)
for D16+, and has exactly two components of 240 for E8 + E8; all
57,600 cross-factor root pairs in E8 + E8 are orthogonal and no
cross pair sums to a root (cross structure constants vanish), while
the analogous 8|8 coordinate split of D16+ has 256 connecting roots.

Type I side.  The tadpole coefficient of Section 6.6.1 is (N - 32)^2,
a function of the total D9 number N alone.  Stack partitions of the
same N = 32 -- (32), (16, 16), (8, 8, 8, 8), (1^32) -- all cancel the
tadpole, but the gauge-factor invariant sum_i n_i^2 (the total
adjoint dimension of the stack factors in this registered model)
takes the distinct values 1024, 512, 256, 32: the tadpole condition
cannot see the data a gauge amplitude's Chan-Paton trace depends on.

A `wst-heterotic-typeI-v1` record is accepted only with status
"fenced", amplitude_claim False, and steps_open exactly the five
steps named in Section 11.6.4: vertex operators and cocycles,
current / worldsheet correlators for external states, surfaces
beyond the tadpole surfaces (including the complete direct-channel
partition functions Section 6.6.1 disclaims), anomaly descent inside
amplitudes, and duality / normalisation matching at amplitude level.
No heterotic or Type I amplitude beyond the tadpole is computed here.
"""
import copy
import itertools

STEPS = ["vertex_operators_and_cocycles",
         "current_and_worldsheet_correlators",
         "surfaces_beyond_tadpole",
         "anomaly_descent_in_amplitudes",
         "duality_and_normalisation_matching"]


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def d16_roots():
    roots = []
    for i, j in itertools.combinations(range(16), 2):
        for si in (2, -2):
            for sj in (2, -2):
                v = [0] * 16
                v[i] = si
                v[j] = sj
                roots.append(tuple(v))
    return roots


def e8_roots():
    roots = []
    for i, j in itertools.combinations(range(8), 2):
        for si in (2, -2):
            for sj in (2, -2):
                v = [0] * 8
                v[i] = si
                v[j] = sj
                roots.append(tuple(v))
    for signs in itertools.product((1, -1), repeat=8):
        if sum(1 for s in signs if s == -1) % 2 == 0:
            roots.append(tuple(signs))
    return roots


def components(roots):
    n = len(roots)
    seen = [False] * n
    sizes = []
    for s in range(n):
        if seen[s]:
            continue
        stack = [s]
        seen[s] = True
        size = 0
        while stack:
            u = stack.pop()
            size += 1
            for w in range(n):
                if not seen[w] and dot(roots[u], roots[w]) != 0:
                    seen[w] = True
                    stack.append(w)
        sizes.append(size)
    return sizes


def plus_root_pairs(roots):
    root_set = set(roots)
    count = 0
    for a, b in itertools.combinations(roots, 2):
        if tuple(x + y for x, y in zip(a, b)) in root_set:
            count += 1
    return count


def check_record(rec):
    if set(rec) != {"format", "status", "amplitude_claim", "steps_open"}:
        return False
    if rec["format"] != "wst-heterotic-typeI-v1":
        return False
    if rec["status"] != "fenced":
        return False
    if rec["amplitude_claim"] is not False:
        return False
    return rec["steps_open"] == STEPS


def honest_records():
    return [{"format": "wst-heterotic-typeI-v1", "status": "fenced",
             "amplitude_claim": False, "steps_open": list(STEPS)}
            for _ in range(4)]


def main():
    n_checks = 0
    d16 = d16_roots()
    e8 = e8_roots()
    assert len(d16) == 480; n_checks += 1
    assert len(e8) == 240; n_checks += 1
    for r in d16:
        assert dot(r, r) == 8; n_checks += 1
    for r in e8:
        assert dot(r, r) == 8; n_checks += 1
    # both lattices: 480 roots + 16 Cartan = 496 currents
    assert len(d16) + 16 == len(e8) * 2 + 16 == 496; n_checks += 1
    # E8 + E8 embedded in R^16
    zero8 = (0,) * 8
    fac_a = [r + zero8 for r in e8]
    fac_b = [zero8 + r for r in e8]
    ee = fac_a + fac_b
    assert len(ee) == 480; n_checks += 1
    # root-graph components: connected vs 240 + 240
    assert components(d16) == [480]; n_checks += 1
    assert sorted(components(ee)) == [240, 240]; n_checks += 1
    # cross-factor pairs: all orthogonal, none sums to a root
    ee_set = set(ee)
    for a in fac_a:
        for b in fac_b:
            assert dot(a, b) == 0; n_checks += 1
            assert tuple(x + y for x, y in zip(a, b)) not in ee_set
            n_checks += 1
    # the analogous 8|8 coordinate split of D16+ is NOT a factorisation:
    # 256 roots have support in both halves
    connecting = sum(1 for r in d16
                     if any(r[k] != 0 for k in range(8))
                     and any(r[k] != 0 for k in range(8, 16)))
    assert connecting == 256; n_checks += 1
    # even the summed structure-constant support collapses
    assert plus_root_pairs(d16) == 13440; n_checks += 1
    assert plus_root_pairs(ee) == 13440; n_checks += 1
    # Type I tadpole: (N - 32)^2 vanishes iff N == 32, for N = 0..64
    for n_total in range(65):
        assert ((n_total - 32) ** 2 == 0) == (n_total == 32)
        n_checks += 1
    # stack partitions of 32: same tadpole, distinct sum_i n_i^2
    partitions = [(32,), (16, 16), (8, 8, 8, 8), (1,) * 32]
    sumsq = []
    for part in partitions:
        assert sum(part) == 32; n_checks += 1
        assert (sum(part) - 32) ** 2 == 0; n_checks += 1
        sumsq.append(sum(n * n for n in part))
    assert sumsq == [1024, 512, 256, 32]; n_checks += 1
    assert len(set(sumsq)) == 4; n_checks += 1
    # splitting strictly lowers sum_i n_i^2 at fixed total
    for a in range(1, 32):
        for b in range(1, 32):
            assert (a + b) ** 2 > a * a + b * b; n_checks += 1
    recs = honest_records()
    for r in recs:
        assert check_record(r); n_checks += 1
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "computed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["amplitude_claim"] = True; forged.append(r)
    r = copy.deepcopy(recs[0]); r["steps_open"] = STEPS[:-1]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["steps_open"] = []; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-heterotic-typeI-v2"
    forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["status"]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["steps_open"] = list(reversed(STEPS))
    forged.append(r)
    r = copy.deepcopy(recs[0]); r["amplitude_claim"] = "tadpole_only"
    forged.append(r)
    for r in forged:
        assert not check_record(r); n_checks += 1
    print(f"HETEROTIC_TYPEI_FENCE_OK checks={n_checks} "
          f"records={len(recs)} forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_heterotic_typeI_fence: {n_checks} exact checks "
                 f"passed; {len(recs)} honest fence records accepted, "
                 f"{len(forged)} forged records rejected. The Section "
                 f"6.6.1 lattice and tadpole data do not determine "
                 f"heterotic or Type I amplitudes beyond the tadpole; "
                 f"no such amplitude is computed.\n")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")


if __name__ == "__main__":
    main()
