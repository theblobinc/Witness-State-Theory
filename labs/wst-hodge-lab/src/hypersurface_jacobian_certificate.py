#!/usr/bin/env python3
"""Exact rational hypersurface / coordinate middle-plane certificate."""
import argparse
import itertools
import json
from pathlib import Path

import sympy as s


def polynomial(n, terms):
    if type(n) is not int or n < 3:
        raise ValueError("need at least three variables")
    x = s.symbols(f"x0:{n}")
    f = s.S.Zero
    for term in terms:
        e = term["exponents"]
        if len(e) != n or any(type(a) is not int or a < 0 for a in e):
            raise ValueError("bad exponent vector")
        c = term["coefficient"]
        if not isinstance(c, (str, int)) or isinstance(c, bool):
            raise ValueError("coefficients must be exact integers or rational strings")
        f += s.Rational(c) * s.prod(v**a for v, a in zip(x, e))
    p = s.Poly(f, *x, domain=s.QQ)
    degrees = {sum(e) for e, _ in p.terms()}
    if p.is_zero or len(degrees) != 1 or min(degrees) < 1:
        raise ValueError("nonzero homogeneous positive-degree form required")
    return x, p.as_expr(), degrees.pop()


def compositions(d, n):
    if n == 1:
        yield (d,)
    else:
        for i in range(d + 1):
            for tail in compositions(d-i, n-1):
                yield (i,) + tail


def leading(g):
    return [tuple(p.LM(order=g.order).exponents) for p in g.polys]


def smooth_from_leading(lm, n):
    return (0,) * n in lm or all(
        any(e[i] > 0 and sum(e) == e[i] for e in lm)
        for i in range(n))


def hilbert(n, d):
    h = [1]
    for _ in range(n):
        v = [0] * (len(h) + d - 2)
        for i, a in enumerate(h):
            for j in range(d-1):
                v[i+j] += a
        h = v
    return h


def analyze(spec, verify_limit=100000):
    x, f, d = polynomial(spec["variables"], spec["terms"])
    n = len(x)
    N = n-2
    g = s.groebner([s.diff(f,v) for v in x], *x, domain=s.QQ, order="grevlex")
    lm = leading(g)
    smooth = smooth_from_leading(lm, n)
    out = {"dimension": N, "degree": d, "polynomial": str(f),
           "smooth_over_C": smooth, "jacobian_basis": [str(p.as_expr()) for p in g.polys],
           "leading_exponents": lm}
    if not smooth:
        return out
    h = hilbert(n,d) if d > 1 else []
    out["jacobian_hilbert"] = h
    out["primitive_middle_hodge"] = {
        f"{N-q},{q}": h[(q+1)*d-n] if 0 <= (q+1)*d-n < len(h) else 0
        for q in range(N+1)}
    # Independent finite check of standard monomials when the search is small.
    from math import comb
    count = comb(len(h)-1+n, n) if h else 0
    if count <= verify_limit:
        observed = [sum(not any(all(a>=b for a,b in zip(e,l)) for l in lm)
                        for e in compositions(i,n)) for i in range(len(h))]
        if observed != h:
            raise ArithmeticError("Hilbert function mismatch")
        out["standard_monomial_check"] = "passed"
    else:
        out["standard_monomial_check"] = "skipped (bound exceeded)"
    if "plane_indices" not in spec:
        return out
    keep = spec["plane_indices"]
    if N % 2 or d < 2 or len(keep) != N//2+1 or len(set(keep)) != len(keep) or any(type(i) is not int or not 0<=i<n for i in keep):
        raise ValueError("plane must be a coordinate P^(N/2), N even and d>=2")
    omit = [i for i in range(n) if i not in keep]
    if f.subs({x[i]:0 for i in omit}) != 0:
        raise ValueError("plane is not contained")
    # Assign each monomial to its first omitted factor; exact F=sum L_i Q_i.
    qs = [s.S.Zero for i in omit]
    for e,c in s.Poly(f,*x).terms():
        j = next(j for j,i in enumerate(omit) if e[i])
        qs[j] += c*s.prod(v**(a-int(i==omit[j])) for i,(v,a) in enumerate(zip(x,e)))
    if s.expand(f-sum(x[i]*q for i,q in zip(omit,qs))) != 0:
        raise ArithmeticError("decomposition mismatch")
    H = list(itertools.chain.from_iterable((x[i],q) for i,q in zip(omit,qs)))
    P = s.Matrix(H).jacobian(x).det()
    red = lambda a: g.reduce(s.expand(a))[1]
    P = red(P)
    k=N//2
    self_intersection = sum(comb(k+1,i)*(-d)**(k-i) for i in range(k+1))
    primitive_square = s.Rational(self_intersection)-s.Rational(1,d)
    if (P == 0) != (primitive_square == 0):
        raise ArithmeticError("cycle residue and intersection disagree")
    plane = {"equations": [str(x[i]) for i in omit], "dimension": k,
             "field": "Q", "Q": [str(q) for q in qs], "residue_remainder": str(P),
             "self_intersection": self_intersection, "primitive_square": str(primitive_square),
             "deformations": []}
    for direction in spec.get("directions", []):
        _, G, gd = polynomial(n, direction["terms"])
        if gd != d:
            raise ValueError("direction degree differs")
        rem = red(G*P)
        fixed = G.subs({x[i]:0 for i in omit}) == 0
        if fixed and rem != 0:
            raise ArithmeticError("plane-preserving tangent does not annihilate residue")
        plane["deformations"].append({"name": direction["name"], "G": str(G),
            "fixed_plane": fixed, "ivhs_remainder": str(rem), "infinitesimal_hodge": rem==0})
    out["plane"] = plane
    return out


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("input", type=Path)
    p.add_argument("--json-out", type=Path)
    args=p.parse_args()
    report=analyze(json.loads(args.input.read_text()))
    result=json.dumps(report, indent=2)+"\n"
    if args.json_out:
        args.json_out.write_text(result)
    else:
        print(result,end="")


if __name__ == "__main__":
    main()
