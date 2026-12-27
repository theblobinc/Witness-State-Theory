#!/usr/bin/env python3
"""Groebner-basis inconsistency filter (Tier 3, candidate — discounted form).

A FILTER, not a revolution (programme file, Tier 3): given a polynomial
system over Q or F_p, compute a Groebner basis; if 1 is in the basis the
system has NO solution over any extension of the coefficient field —
that is a Class F inconsistency receipt. If 1 is not in the basis the
filter reports NO_CONTRADICTION_FOUND only: it never claims a solution
exists, never claims consistency over the rationals/reals (a system can
be consistent over the algebraic closure yet have no rational point),
and never labels computational evidence as proof of anything beyond
the exact basis computation performed.

Discipline:
- Exact arithmetic only: sympy over QQ or GF(p) with an explicit monomial
  order (default lex; grevlex offered). No floating point anywhere.
- Resource caps are part of the contract: variable count, polynomial
  count, and total term count are bounded; exceeding any cap returns
  UNKNOWN_OVER_CAP, never a silent truncation or a partial verdict.
- p must be prime for the F_p lane (checked by trial division at these
  sizes); a composite modulus is rejected as INVALID_FIELD, not coerced.

Statuses: INCONSISTENT_CLASS_F (1 in basis) / NO_CONTRADICTION_FOUND /
UNKNOWN_OVER_CAP / INVALID_FIELD / INVALID_INPUT.

Usage: groebner_filter.py --self-test
Exit: 0 pass, 1 fail.
MIT, (c) Us.
"""
import sys

import sympy
from sympy import QQ, GF, Poly, groebner, symbols

MAX_VARS = 8
MAX_POLYS = 12
MAX_TERMS = 200


def _is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1 if i == 2 else 2
    return True


def check_system(poly_strs, var_names, prime=None, order="lex"):
    """Run the filter on a system given as strings in `var_names`.

    prime=None -> coefficients over QQ; prime=p -> coefficients over
    GF(p). Returns a record dict; see module docstring for statuses.
    """
    if len(var_names) > MAX_VARS or len(poly_strs) > MAX_POLYS:
        return {"status": "UNKNOWN_OVER_CAP",
                "note": "variable/polynomial count over cap"}
    if prime is not None and not _is_prime(prime):
        return {"status": "INVALID_FIELD", "prime": prime,
                "note": "modulus must be prime for the F_p lane"}
    domain = QQ if prime is None else GF(prime)
    vs = symbols(var_names)
    vs = (vs,) if not isinstance(vs, tuple) else vs
    try:
        polys = [Poly(sympy.sympify(s), *vs, domain=domain)
                 for s in poly_strs]
    except Exception as exc:  # parse/domain failure is data, not a crash
        return {"status": "INVALID_INPUT", "error": str(exc)[:200]}
    if sum(len(p.terms()) for p in polys) > MAX_TERMS:
        return {"status": "UNKNOWN_OVER_CAP",
                "note": "total term count over cap"}
    basis = groebner(polys, *vs, order=order, domain=domain)
    inconsistent = any(p.is_one for p in basis.polys)
    return {"status": "INCONSISTENT_CLASS_F" if inconsistent
            else "NO_CONTRADICTION_FOUND",
            "field": "QQ" if prime is None else f"GF({prime})",
            "order": order, "basis_size": len(basis.polys),
            "note": "1 in the Groebner basis: no solution over any "
                    "extension field" if inconsistent else
                    "filter only: absence of 1 in the basis is NOT a "
                    "consistency or existence claim"}


def self_test():
    # inconsistent over Q: x+y=1, x+y=2 -> 1 in basis
    r = check_system(["x+y-1", "x+y-2"], ["x", "y"])
    assert r["status"] == "INCONSISTENT_CLASS_F" and r["field"] == "QQ", r
    # inconsistent over Q: x^2+1=0 together with x=... no; use x, x-1
    r = check_system(["x", "x-1"], ["x"])
    assert r["status"] == "INCONSISTENT_CLASS_F", r
    # consistent system: filter must NOT claim more than no-contradiction
    r = check_system(["x+y-1", "x-y-0"], ["x", "y"])
    assert r["status"] == "NO_CONTRADICTION_FOUND", r
    # x^2+1 over Q: no rational root, yet 1 not in basis — the exact
    # reason NO_CONTRADICTION_FOUND is not an existence claim.
    r = check_system(["x**2+1"], ["x"])
    assert r["status"] == "NO_CONTRADICTION_FOUND", r
    # field sensitivity: x^2+1 over GF(2) is (x+1)^2, still no 1 in basis;
    # the system x=1, x=0 mod 2 IS inconsistent.
    r = check_system(["x-1", "x"], ["x"], prime=2)
    assert r["status"] == "INCONSISTENT_CLASS_F" and r["field"] == "GF(2)", r
    r = check_system(["x**2+1"], ["x"], prime=2)
    assert r["status"] == "NO_CONTRADICTION_FOUND", r
    # a system inconsistent mod p but consistent over Q: x=2, 2x=... use
    # 2*x-2 and x-... simpler: {2, x} over Q has 1 in basis too; use
    # {x-3, 3} style is constant. Instead: p dividing a coefficient:
    # {2*x-1} over Q fine; over GF(2) it is {1} -> inconsistent. This is
    # the F_p lane catching what Q cannot see as stated.
    r = check_system(["2*x-1"], ["x"], prime=2)
    assert r["status"] == "INCONSISTENT_CLASS_F", r
    r = check_system(["2*x-1"], ["x"])
    assert r["status"] == "NO_CONTRADICTION_FOUND", r
    # invalid field and caps are named statuses, never coerced
    assert check_system(["x"], ["x"], prime=4)["status"] == "INVALID_FIELD"
    assert check_system(["x"], [f"v{i}" for i in range(9)])["status"] == \
        "UNKNOWN_OVER_CAP"
    assert check_system(["x+"], ["x"])["status"] == "INVALID_INPUT"
    # grevlex order accepted, same verdict on the inconsistent demo
    r = check_system(["x+y-1", "x+y-2"], ["x", "y"], order="grlex")
    assert r["status"] == "INCONSISTENT_CLASS_F", r
    print("self-test PASS: 1-in-basis detected over QQ and GF(2) "
          "(incl. the 2x-1 mod-2 case invisible over QQ as stated); "
          "consistent and rationally-rootless systems report "
          "NO_CONTRADICTION_FOUND only; composite modulus INVALID_FIELD; "
          "caps UNKNOWN_OVER_CAP")
    return 0


if __name__ == "__main__":
    if "--self-test" in sys.argv:
        sys.exit(self_test())
    print("usage: groebner_filter.py --self-test")
    sys.exit(3)
