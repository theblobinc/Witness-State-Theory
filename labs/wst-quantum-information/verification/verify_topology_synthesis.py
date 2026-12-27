"""Targeted gates for wsqit.topology_synthesis.

Cases: single-satellite profiles (+1, -1, +2, -3, 0) realize their
prescribed linking number against the reference component; the
two-satellite profile (1, -1) and the three-satellite profile
(2, 0, -3) realize the full target matrix, including the zero
satellite-satellite entries and the zero satellite's row; the
all-zero profile (0, 0) realizes the zero matrix; synthesis is
deterministic (two calls give identical records); vertex counts
match the construction (reference 4, a coil of t turns 4t + 2, a
zero satellite 4); and malformed profiles are rejected.
"""
from wsqit.polygonal_linking import polygonal_link
from wsqit.topology_synthesis import synthesize_linking_profile
from wsqit.wst_scalar import unpack


def matrix(rec):
    return [[unpack(v, "Z") for v in row] for row in rec["realized_matrix"]]


def target(profile):
    n = len(profile) + 1
    out = [[0] * n for _ in range(n)]
    for i, m in enumerate(profile, start=1):
        out[0][i] = out[i][0] = m
    return out


def components(rec):
    return tuple(tuple(tuple(unpack(c, "Z") for c in v) for v in comp)
                 for comp in rec["components"])


PROFILES = [(1,), (-1,), (2,), (-3,), (0,), (1, -1), (2, 0, -3), (0, 0)]

for prof in PROFILES:
    rec = synthesize_linking_profile(prof)
    assert rec["profile"] == "wsqit-topology-synthesis/v1"
    assert [unpack(v, "Z") for v in rec["target_profile"]] == list(prof)
    assert matrix(rec) == target(prof)
    assert unpack(rec["component_count"], "Z") == len(prof) + 1
    # Independent recomputation of every pair from the wire record.
    comps = components(rec)
    for i in range(len(comps)):
        for j in range(i + 1, len(comps)):
            lk = unpack(polygonal_link(comps[i], comps[j])["linking"], "Z")
            assert lk == target(prof)[i][j], (prof, i, j, lk)

# Determinism: the synthesis is a function, not a search.
assert synthesize_linking_profile((2, 0, -3)) == \
    synthesize_linking_profile((2, 0, -3))

# Vertex counts for (2, 0, -3): reference 4, coil of 2 turns 10,
# zero satellite 4, coil of 3 turns 14; total 32.
rec = synthesize_linking_profile((2, 0, -3))
assert [unpack(v, "Z") for v in rec["vertex_counts"]] == [4, 10, 4, 14]
assert unpack(rec["total_vertices"], "Z") == 32

# A single positive turn is the Hopf-type pair: linking +1, and the
# synthesized satellite has 6 vertices.
rec = synthesize_linking_profile((1,))
assert [unpack(v, "Z") for v in rec["vertex_counts"]] == [4, 6]
assert matrix(rec) == [[0, 1], [1, 0]]


def rejected(fn):
    try:
        fn()
    except ValueError:
        return
    raise AssertionError("expected rejection")


rejected(lambda: synthesize_linking_profile(()))
rejected(lambda: synthesize_linking_profile((1, 2, 3, 1)))
rejected(lambda: synthesize_linking_profile((4,)))
rejected(lambda: synthesize_linking_profile((-4,)))
rejected(lambda: synthesize_linking_profile((1.5,)))
rejected(lambda: synthesize_linking_profile([1, -1]))
rejected(lambda: synthesize_linking_profile((True,)))

print("PASS verify_topology_synthesis")
