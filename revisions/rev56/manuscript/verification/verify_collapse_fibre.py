"""Collapse fibre vs zero-type fibre: the two maps separated (Rev 36, F4).

Section 11.1.3, Definition 11.2 as revised: the collapse map kappa_p is
evaluation (a map on GERMS, partial at poles), while the zero-type map
ZT_p classifies germs.  The fibre kappa_p^{-1}(0) is a set of germs, not
a set of types; ZT_p partitions that fibre into type classes, and
distinct germs can share one class (x + x^2 and x + x^3 both have type
(1, 1) at 0).  The induced equivalence relations form a strict chain

    same germ  =>  same zero type  =>  same collapsed value,

and neither implication reverses.  Pole handling is declared: kappa_p
has no finite value at a pole (the Lean kernel's partial collapsed
value, None); the extended collapse sending every pole to infinity
still identifies distinct pole types, so the extension restores no
type information.

Scope fence: the exact polynomial/rational fragment over Q, as in
verify_zero_types.py.  Flat germs are definition-level labels in the
text and are not assigned types here.
"""
from fractions import Fraction as F
from itertools import product as iproduct
import copy

from verify_capstone import decode_q, encode_q
from verify_zero_types import zero_type, rational_zero_type, peval

INF = "inf"
CHECKS = 0


def check(cond):
    global CHECKS
    CHECKS += 1
    assert cond


def kappa(p, a=F(0)):
    """Finite collapsed value of a polynomial germ (its value at a)."""
    return peval(p, a)


def kappa_rational(num, den, a=F(0)):
    """Partial collapse of a rational germ: None at a pole, else value."""
    dv = peval(den, a)
    if dv == 0:
        return None
    return peval(num, a) / dv


def main():
    A = F(0)
    grid = []
    for cs in iproduct(range(-2, 3), repeat=4):
        p = tuple(F(c) for c in cs)
        if not p or all(c == 0 for c in p):
            continue
        grid.append(p)

    # 1. The fibre over 0 is a set of germs, partitioned by zero type.
    fibre = [p for p in grid if kappa(p, A) == 0]
    check(len(fibre) == 124)
    classes = {}
    for p in fibre:
        classes.setdefault(zero_type(p, A), []).append(p)
    check(len(classes) == 12)  # orders 1,2,3 x leading -2,-1,1,2
    seen = 0
    for t, members in classes.items():
        check(t[0] >= 1)
        for p in members:
            check(zero_type(p, A) == t and kappa(p, A) == 0)
            seen += 1
    check(seen == len(fibre))  # partition covers the fibre, disjointly

    # 2. Strict refinement chain on the whole grid:
    #    same zero type => same collapsed value; converses fail.
    for p in grid:
        for q in grid:
            if zero_type(p, A) == zero_type(q, A):
                check(kappa(p, A) == kappa(q, A))
    # kappa-equal but type-distinct: x vs x^2.
    x = (F(0), F(1))
    x2 = (F(0), F(0), F(1))
    check(kappa(x, A) == kappa(x2, A) == 0)
    check(zero_type(x, A) == (1, F(1)) and zero_type(x2, A) == (2, F(1)))
    # Type-equal but germ-distinct: x + x^2 vs x + x^3, both (1, 1).
    g1 = (F(0), F(1), F(1))
    g2 = (F(0), F(1), F(0), F(1))
    check(g1 != g2)
    check(zero_type(g1, A) == zero_type(g2, A) == (1, F(1)))
    check(kappa(g1, A) == kappa(g2, A) == 0)
    # Nonvanishing types record the value: type (0, c) determines kappa.
    for p in grid:
        t = zero_type(p, A)
        if t[0] == 0:
            check(kappa(p, A) == t[1])

    # 3. Pole handling: ZT is defined at poles; finite kappa is not.
    one = (F(1),)
    two = (F(2),)
    poles = [(one, x, (-1, F(1))), (two, x, (-1, F(2))), (one, x2, (-2, F(1)))]
    ext_values = set()
    for num, den, t_expected in poles:
        check(rational_zero_type(num, den, A) == t_expected)
        check(kappa_rational(num, den, A) is None)  # partial: no finite value
        ext_values.add("inf")  # extended collapse sends every pole to inf
    check(len(ext_values) == 1)  # extension identifies all three pole types
    check(len({t for _, _, t in poles}) == 3)  # ...which are pairwise distinct
    # A rational germ with nonnegative order has its finite kappa, and
    # its type's order-0 case again records the value.
    check(kappa_rational(x, one, A) == 0)
    check(rational_zero_type(x, one, A) == (1, F(1)))
    check(kappa_rational((F(3), F(1)), one, A) == 3)
    check(rational_zero_type((F(3), F(1)), one, A) == (0, F(3)))

    # 4. Records: relations between two germs, recomputed and checked.
    def make_record(p, q, relation):
        return {
            "format": "wst-collapse-fibre-v1",
            "f": [encode_q(c) for c in p],
            "g": [encode_q(c) for c in q],
            "relation": relation,
        }

    def relation_of(p, q):
        if p == q:
            return "same_germ"
        if zero_type(p, A) == zero_type(q, A):
            return "same_type_distinct_germ"
        if kappa(p, A) == kappa(q, A):
            return "same_value_distinct_type"
        return "distinct_value"

    def check_record(rec):
        try:
            if not isinstance(rec, dict) or rec.get("format") != "wst-collapse-fibre-v1":
                return False
            if set(rec) != {"format", "f", "g", "relation"}:
                return False
            p = tuple(decode_q(s) for s in rec["f"])
            q = tuple(decode_q(s) for s in rec["g"])
            if not p or not q:
                return False
            return rec["relation"] == relation_of(p, q)
        except Exception:
            return False

    honest = [
        make_record(x, x, "same_germ"),
        make_record(g1, g2, "same_type_distinct_germ"),
        make_record(x, x2, "same_value_distinct_type"),
        make_record(x, (F(1), F(1)), "distinct_value"),
    ]
    for rec in honest:
        check(check_record(rec))
    forged = []
    for rec in honest:
        for wrong in ("same_germ", "same_type_distinct_germ",
                      "same_value_distinct_type", "distinct_value"):
            if wrong != rec["relation"]:
                bad = copy.deepcopy(rec)
                bad["relation"] = wrong
                forged.append(bad)
    bad = copy.deepcopy(honest[1]); bad["extra"] = 1; forged.append(bad)
    bad = copy.deepcopy(honest[1]); bad["format"] = "wst-zero-type-v1"; forged.append(bad)
    bad = copy.deepcopy(honest[2]); bad["g"] = [encode_q(c) for c in g1]; forged.append(bad)
    for rec in forged:
        check(not check_record(rec))

    print(f"COLLAPSE_FIBRE_OK checks={CHECKS} records={len(honest)} forged_rejected={len(forged)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
