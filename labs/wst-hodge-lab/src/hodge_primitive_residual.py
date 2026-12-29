#!/usr/bin/env python3
"""Exact positive primitive Hodge residual; coordinates are assumed certified."""
import json
import argparse
from pathlib import Path
import sympy as s


def matrix(rows):
    if any(isinstance(x, (float, bool)) for row in rows for x in row):
        raise ValueError("exact rational input required")
    return s.Matrix([[s.Rational(x) for x in row] for row in rows])


def analyze(spec):
    """Input Q is the signed HR form on a verified rational primitive Hodge basis."""
    Q = matrix(spec["signed_pairing"])
    n = Q.rows
    if n == 0 or Q.cols != n or Q != Q.T:
        raise ValueError("nonempty symmetric square pairing required")
    if any(Q[:i,:i].det() <= 0 for i in range(1,n+1)):
        raise ValueError("signed primitive pairing must be positive definite")
    vectors = spec["known_cycle_vectors"]
    B = matrix(vectors).T if vectors else s.zeros(n,0)
    if B.rows != n:
        raise ValueError("bad cycle vector dimension")
    inds = B.rref()[1]
    A = B[:,list(inds)]
    target = matrix([spec["target"]]).T
    if target.rows != n:
        raise ValueError("bad target vector dimension")
    G = A.T*Q*A
    coeff = G.inv()*A.T*Q*target if A.cols else s.zeros(0,1)
    residual = target-A*coeff
    f = residual.T*Q
    norm = (f*residual)[0]
    assert A.T*Q*residual == s.zeros(A.cols,1)
    assert (f*target)[0] == norm
    return {"basis_indices":list(inds), "known_rank":A.cols, "ambient_dimension":n,
            "coefficients":[str(x) for x in coeff],
            "residual":[str(x) for x in residual], "separating_functional":[str(x) for x in f],
            "residual_norm":str(norm), "target_in_known_span":residual==s.zeros(n,1),
            "full_span_of_supplied_basis":A.cols==n,
            "interpretation":"coordinates and geometric cycle realization are input assumptions; nonzero residual is not a counterexample to HC"}


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("input",type=Path)
    p.add_argument("--json-out",type=Path)
    a=p.parse_args()
    r=json.dumps(analyze(json.loads(a.input.read_text())),indent=2)+"\n"
    if a.json_out: a.json_out.write_text(r)
    else: print(r,end="")
