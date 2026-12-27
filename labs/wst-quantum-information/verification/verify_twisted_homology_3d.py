"""Targeted gates for wsqit.twisted_homology_3d.

Cases: filled tetrahedron (3-ball), quotient cube (3-torus), boundary of
the 4-simplex (3-sphere), rank-2 coboundary transports on the tetrahedron,
nonflat detection, and rejection of singular transports, missing coverage,
bad whiskers, and a solid boundary that is not a cycle.
"""
import itertools
import sympy as sp
from wsqit.twisted_homology_3d import twisted_3d
from wsqit.wst_scalar import unpack


def betti(rec):
    return [unpack(g["betti"], "Z") for g in rec["twisted"]["groups"]]


V = ("a", "b", "c", "d")
E = (("ab", "a", "b"), ("ac", "a", "c"), ("ad", "a", "d"),
     ("bc", "b", "c"), ("bd", "b", "d"), ("cd", "c", "d"))
F = (("abc", "a", (("ab", 1), ("bc", 1), ("ac", -1))),
     ("abd", "a", (("ab", 1), ("bd", 1), ("ad", -1))),
     ("acd", "a", (("ac", 1), ("cd", 1), ("ad", -1))),
     ("bcd", "b", (("bc", 1), ("cd", 1), ("bd", -1))))
TET = (("tet", "a", (("abc", 1, ()), ("abd", -1, ()), ("acd", 1, ()),
                     ("bcd", -1, (("ab", 1),)))),)
ONE = tuple((e[0], ((1,),)) for e in E)

rec = twisted_3d(V, E, F, TET, ONE)
assert rec["status"] == "flat" and betti(rec) == [1, 0, 0, 0], betti(rec)

# 3-torus: one quotient cube, loop edges, each face twice with opposite signs.
V3 = ("v",)
E3 = (("x", "v", "v"), ("y", "v", "v"), ("z", "v", "v"))
def comm(p, q):
    return ((p, 1), (q, 1), (p, -1), (q, -1))
F3 = (("fxy", "v", comm("x", "y")), ("fyz", "v", comm("y", "z")),
      ("fzx", "v", comm("z", "x")))
S3 = (("cube", "v", (("fxy", 1, ()), ("fxy", -1, ()), ("fyz", 1, ()),
                     ("fyz", -1, ()), ("fzx", 1, ()), ("fzx", -1, ()))),)
ONE3 = tuple((e[0], ((1,),)) for e in E3)
rec = twisted_3d(V3, E3, F3, S3, ONE3)
assert rec["status"] == "flat" and betti(rec) == [1, 3, 3, 1], betti(rec)

# 3-sphere: boundary of the 4-simplex on K5.
verts = tuple(range(5))
ename = {(a, b): f"e{a}{b}" for a, b in itertools.combinations(verts, 2)}
E5 = tuple((ename[(a, b)], a, b) for a, b in itertools.combinations(verts, 2))
def estep(a, b):
    return (ename[(min(a, b), max(a, b))], 1 if a < b else -1)
F5 = tuple((f"f{x}{y}{z}", x, (estep(x, y), estep(y, z), estep(z, x)))
           for x, y, z in itertools.combinations(verts, 3))
S5 = []
for solid in itertools.combinations(verts, 4):
    bnd = []
    for i, omit in enumerate(solid):
        face = tuple(v for v in solid if v != omit)
        whisk = () if solid[0] == face[0] else (estep(solid[0], face[0]),)
        bnd.append((f"f{face[0]}{face[1]}{face[2]}", (-1) ** i, whisk))
    S5.append((f"s{''.join(map(str, solid))}", solid[0], tuple(bnd)))
ONE5 = tuple((e[0], ((1,),)) for e in E5)
rec = twisted_3d(verts, E5, F5, tuple(S5), ONE5)
assert rec["status"] == "flat" and betti(rec) == [1, 0, 0, 1], betti(rec)

# Rank-2 coboundary transports on the tetrahedron: T_e = P_head P_tail^-1.
P = {"a": sp.eye(2), "b": sp.Matrix([[1, 1], [0, 1]]),
     "c": sp.Matrix([[1, 0], [1, 1]]), "d": sp.Matrix([[2, 0], [0, 1]])}
TR2 = tuple((name, tuple(tuple(x for x in row)
                         for row in (P[h] * P[t].inv()).tolist()))
            for name, t, h in E)
rec = twisted_3d(V, E, F, TET, TR2, rank=2)
assert rec["status"] == "flat" and betti(rec) == [2, 0, 0, 0], betti(rec)

# Nonflat: one square face, parallel edges, holonomy 2 != 1.
rec = twisted_3d(("p", "q"), (("e1", "p", "q"), ("e2", "p", "q")),
                 (("sq", "p", (("e1", 1), ("e2", -1))),), (),
                 (("e1", ((2,),)), ("e2", ((1,),))))
assert rec["status"] == "nonflat" and rec["twisted"] is None

def rejected(fn, kinds=(ValueError,)):
    try:
        fn()
    except kinds:
        return
    raise AssertionError("expected rejection")

# Singular transport.
rejected(lambda: twisted_3d(V, E, F, TET,
                            tuple((e[0], ((0,),)) for e in E)))
# Missing edge coverage.
rejected(lambda: twisted_3d(V, E, F, TET, ONE[:-1]))
# Whisker ending at the wrong vertex.
bad = (("tet", "a", (("abc", 1, ()), ("abd", -1, ()), ("acd", 1, ()),
                     ("bcd", -1, (("ac", 1),)))),)
rejected(lambda: twisted_3d(V, E, F, bad, ONE))
# Solid boundary that is not a cycle: chain condition must fail.
open_tet = (("tet", "a", (("abc", 1, ()), ("abd", -1, ()), ("acd", 1, ()))),)
rejected(lambda: twisted_3d(V, E, F, open_tet, ONE), kinds=(ArithmeticError,))

print("PASS verify_twisted_homology_3d")
