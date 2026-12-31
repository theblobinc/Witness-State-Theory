#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Serialize the folded 9x9 scroll matrix factorization to a durable witness file.

Written Dec 30, 2026 (Muse serialization lane) to close the scroll
matrix-factorization serialization gap: scroll_monad.audit() computes the
folded pair (A, B) with return_matrices=True and then discards the matrices
(audit(), lines 698-699: folded.pop("A"), folded.pop("B")), and
scroll_monad.determinant_certificate never computes det A or det B as
polynomials (it evaluates at one rational point and argues from homogeneity
and irreducibility).  This module changes no existing file: it imports the
existing construction read-only, calls
folded_matrix_factorization(..., return_matrices=True), and writes the
actual polynomial matrices A and B, the quartic F, and the supertrace
polynomial P to a JSON witness file with exact rational coefficients
(each coefficient a "numerator/denominator" string, each monomial a
6-exponent list).  The companion module scroll_mf_verify.py replays every
claimed identity from the serialized file alone, with independent
arithmetic, including the polynomial determinants.

Usage: python3 scroll_mf_serialize.py <output_json_path>
"""
import hashlib
import json
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from scroll_monad import (  # noqa: E402  (read-only use of the existing construction)
    folded_matrix_factorization,
    mf_supertrace_polynomial,
    scroll_resolution,
)
from scroll_quartic_certificate import scroll_quartic  # noqa: E402


def serialize_poly(poly) -> list:
    """One polynomial (dict {exp_tuple: Fraction}) as [[exp, "num/den"], ...]."""
    return [[list(e), "%d/%d" % (c.numerator, c.denominator)]
            for e, c in sorted(poly.items())]


def serialize_matrix(M) -> list:
    return [[serialize_poly(entry) for entry in row] for row in M]


def main() -> int:
    out_path = Path(sys.argv[1])
    res = scroll_resolution()
    F, pairs = scroll_quartic()
    fold = folded_matrix_factorization(res, F, pairs, return_matrices=True)
    if not fold.get("solvable"):
        print("CONSTRUCTION NOT SOLVABLE:", fold.get("reason"))
        return 1
    if not fold.get("mf_identities_verified_exactly"):
        print("CONSTRUCTION DID NOT VERIFY A*B = B*A = F*I_9 INTERNALLY")
        return 1
    A, B = fold["A"], fold["B"]
    strace = mf_supertrace_polynomial(A, B)
    P = strace.pop("polynomial")
    witness = {
        "schema": "scroll-mf-matrices-serialized/v1",
        "seed": 555,
        "produced_by": ("labs/wst-hodge-lab/src/scroll_mf_serialize.py "
                        "(Muse serialization lane, Dec 30, 2026)"),
        "construction": ("scroll_monad.scroll_resolution() + "
                         "scroll_quartic_certificate.scroll_quartic() + "
                         "scroll_monad.folded_matrix_factorization"
                         "(return_matrices=True); matrices extracted before "
                         "the audit() discard at scroll_monad.py lines 698-699"),
        "variables": ["x0", "x1", "x2", "x3", "x4", "x5"],
        "coefficient_format": "numerator/denominator string per monomial",
        "F": serialize_poly(F),
        "A": serialize_matrix(A),
        "B": serialize_matrix(B),
        "supertrace_P": serialize_poly(P),
        "supertrace_summary": {
            "polynomial_terms": strace["polynomial_terms"],
            "degrees_present": strace["degrees_present"],
            "homogeneous_degree_6": strace["homogeneous_degree_6"],
        },
        "construction_metadata": {
            "mf_size": fold["mf_size"],
            "unknowns": fold["unknowns"],
            "equations": fold["equations"],
            "odd_part": fold["odd_part"],
            "even_part": fold["even_part"],
            "mf_identities_verified_exactly_by_construction":
                fold["mf_identities_verified_exactly"],
        },
    }
    data = json.dumps(witness, indent=1).encode()
    out_path.write_bytes(data)
    print("WITNESS WRITTEN %s bytes=%d sha256=%s"
          % (out_path, len(data), hashlib.sha256(data).hexdigest()))
    print("A nonzero entries=%d B nonzero entries=%d F terms=%d P terms=%d"
          % (sum(1 for r in A for e in r if e),
             sum(1 for r in B for e in r if e), len(F), len(P)))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
