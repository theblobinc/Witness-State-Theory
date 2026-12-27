"""Minimum Lie witnesses on finite source sets (directive track,
objectives A-D measured SEPARATELY). Projection: componentwise mod 2
(Pi_2) of integer sl2 coefficient data. Exact fibre enumeration; the
minimum fixed-length supplementary bit cost of a fibre is
ceil(log2(max fibre cardinality)) and a matching construction is
exhibited in each case (the enumerated fibre index itself, encoded in
that many bits, is a sufficient witness; the fibre count is the lower
bound by pigeonhole). Finite sets only: no bound is asserted for
unbounded coefficients."""
import sys, json, math, itertools
sys.path.insert(0, "src")
from collections import Counter

def bits(n):
    return math.ceil(math.log2(n)) if n > 1 else 0

out = {}
# Objective A: full source recovery. Source set: coefficient triples
# in the box [-2,2]^3 under Pi_2.
box = list(itertools.product(range(-2, 3), repeat=3))
cntA = Counter(tuple(v % 2 for v in t) for t in box)
maxA = max(cntA.values())
out["A_full_source"] = {"source_size": len(box), "max_fibre": maxA,
                        "min_bits_fixed_length": bits(maxA),
                        "construction": "fibre index in the enumerated "
                        "fibre (<=27 entries, 5 bits) recovers the triple"}
# Objective B: Jacobi verdict. Source set {standard, modified} tables;
# their mod-2 reductions coincide (step 4/6 result), source Jacobi
# residuals differ (0 vs 4H). Fibre over the projected verdict data
# has cardinality 2.
out["B_jacobi_verdict"] = {"source_size": 2, "max_fibre": 2,
    "min_bits_fixed_length": bits(2),
    "construction": "1 bit: whether the integer Jacobi residual is "
    "zero (equivalently the sign choice in [H,E] = +2E vs -2E)"}
# Objective C: vanishing classification of a single coefficient.
# Source coefficients {-2, 0, 2} all project to 0 mod 2 but carry
# distinct classifications (characteristic annihilation for +-2,
# exact additive identity for 0; sign further separates -2 from 2).
cntC = Counter(v % 2 for v in (-2, 0, 2))
maxC = max(cntC.values())
out["C_vanishing_classification"] = {"source_size": 3, "max_fibre": maxC,
    "min_bits_fixed_length": bits(maxC),
    "construction": "2 bits: the DUO Mod 3-style class index of the "
    "coefficient in {-2,0,2} (distinguishes exact zero from "
    "characteristic annihilation and records sign)"}
# Objective D: full derivation. Source derivations: the ordered Jacobi
# term triples of the standard and modified tables at (H,E,F). Both
# project mod 2 to the all-zero term triple (every term is an even
# multiple of H), so the projected-derivation fibre has cardinality 2.
out["D_full_derivation"] = {"source_size": 2, "max_fibre": 2,
    "min_bits_fixed_length": bits(2),
    "construction": "1 bit selecting the source table reconstructs "
    "the full ordered term triple; coefficient witnesses alone (obj. "
    "A/C) do NOT reconstruct the derivation"}
out["note"] = ("Objectives A-D have different minima on these finite "
               "sets (5, 1, 2, 1 bits): witness cost is objective-"
               "relative, not a property of the projection alone.")
print(json.dumps(out))
