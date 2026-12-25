"""T(dyn).1 (Rev 45): sector separation, Section 1.2.5.1.

Finite model of the two sectors named in Section 1.2.5.1.  The typed
carrier is the finite zero-type fragment of Section 11.1.3 at a point:
finite types (order, leading coefficient) with order >= 1 and nonzero
rational leading coefficient, plus the identically-zero type IDZ.
Every element of the carrier is a vanishing germ, so the scalar
projection D_X sends every typed element to the scalar 0, and the
declared canonical section E_X sends 0 to the canonical type (1, 1).

Checks:
(i) D_X o E_X = id on the scalar carrier, while E_X o D_X is NOT the
    identity on the typed carrier (it collapses every type to the
    canonical one); the fibre of D_X over 0 is the whole carrier.
(ii) Compatibility Transport: the transported scalar product
    E o (scalar mul) o (D x D) is constant on fibres (it returns the
    canonical type for every pair), and its trace contains a decode
    step by construction.
(iii) Native Witness Evolution: the native product (orders add,
    leading coefficients multiply, IDZ absorbing) is defined by a
    typed rule whose evaluation trace contains NO decode step; it is
    fibre-sensitive (lifts (1,1) and (2,1) of the same scalar, times
    (1,1), give (2,1) and (3,1)), refines its scalar shadow
    (D(native product) = product of the D's), is associative and
    commutative on the grid, and differs from the transported product
    as a typed map.
(iv) Sector classification by definition form, and record discipline:
    the honest record claims the separation as DEFINITIONAL ONLY --
    no dynamics, no time evolution, no measurement content, and no
    transfer of Proposition 1.3 to native operations.

Definitional only: no physical dynamics is claimed or supplied.
"""
import copy
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


IDZ = "IDZ"
CANON = (1, F(1))  # canonical zero type chosen by the section E_X


def D(t):
    """Scalar projection: every vanishing germ projects to scalar 0."""
    return F(0)


def E(x):
    """Declared canonical section of D over the vanishing scalar."""
    assert x == 0
    return CANON


# typed carrier grid
TYPES = [(o, c) for o in (1, 2, 3) for c in (F(-2), F(-1), F(1), F(2), F(3))]
CARRIER = TYPES + [IDZ]

# ---------------------------------------------------------------- (i)
check(D(E(F(0))) == F(0), "D o E = id on the scalar carrier")
for t in CARRIER:
    check(D(t) == F(0), "every typed element projects to the scalar 0")
    check(E(D(t)) == CANON, "E o D collapses every type to the canonical one")
check(sum(1 for t in CARRIER if E(D(t)) != t) == len(CARRIER) - 1,
      "E o D differs from id on every non-canonical type")
check(len(CARRIER) == 16, "fibre over 0 is the whole 16-element carrier")

# ------------------------------------------------- (ii) transport sector
def transported_mul(a, b, trace=None):
    if trace is not None:
        trace.append("decode")
    out = E(D(a) * D(b))
    if trace is not None:
        trace.append("encode")
    return out


for a in CARRIER:
    for b in CARRIER:
        check(transported_mul(a, b) == CANON,
              "transported product is constant on fibres (canonical type)")
tr = []
transported_mul((2, F(1)), (3, F(-2)), trace=tr)
check("decode" in tr, "transported evaluation trace contains a decode step")

# ---------------------------------------------------- (iii) native sector
def native_mul(a, b, trace=None):
    if trace is not None:
        trace.append("native-rule")
    if a == IDZ or b == IDZ:
        return IDZ
    return (a[0] + b[0], a[1] * b[1])


for a in CARRIER:
    for b in CARRIER:
        check(D(native_mul(a, b)) == D(a) * D(b),
              "native product refines its scalar shadow")
        check(native_mul(a, b) == native_mul(b, a), "native product commutative")
        for c in CARRIER:
            check(native_mul(native_mul(a, b), c) == native_mul(a, native_mul(b, c)),
                  "native product associative")
check(native_mul((1, F(1)), (1, F(1))) == (2, F(1)), "native: (1,1)*(1,1) = (2,1)")
check(native_mul((2, F(1)), (1, F(1))) == (3, F(1)), "native: (2,1)*(1,1) = (3,1)")
check(native_mul((1, F(1)), (1, F(1))) != native_mul((2, F(1)), (1, F(1))),
      "native product is fibre-sensitive: same scalar lifts, different outputs")
check(native_mul((1, F(2)), (2, F(3))) == (3, F(6)), "native: (1,2)*(2,3) = (3,6)")
check(native_mul(IDZ, (1, F(1))) == IDZ, "IDZ absorbing for the native product")
ntr = []
native_mul((2, F(1)), (3, F(-2)), trace=ntr)
check("decode" not in ntr and ntr == ["native-rule"],
      "native evaluation trace contains no decode step")
check(any(native_mul(a, b) != transported_mul(a, b) for a in CARRIER for b in CARRIER),
      "native and transported products differ as typed maps")

# native composition along an expression tree, no decode intermediates
def eval_native(tree, trace):
    if not (isinstance(tree, tuple) and len(tree) == 3 and tree[0] == "mul"):
        return tree
    _, left, right = tree
    return native_mul(eval_native(left, trace), eval_native(right, trace), trace=trace)


etr = []
val = eval_native(("mul", ("mul", (1, F(2)), (2, F(3))), (1, F(-1))), etr)
check(val == (4, F(-6)), "native expression tree: ((1,2)*(2,3))*(1,-1) = (4,-6)")
check("decode" not in etr, "native expression evaluation never decodes")

# ------------------------------------------------------- (iv) classification
def classify(form):
    return {"factors_through_decode": "compatibility-transport",
            "typed_rule_no_decode": "native-witness-evolution"}[form]


check(classify("factors_through_decode") == "compatibility-transport",
      "transport defined by factorisation through D_X")
check(classify("typed_rule_no_decode") == "native-witness-evolution",
      "native defined by a typed rule with no decode factorisation")

HONEST = {
    "format": "wst-sector-separation-v1",
    "status": "sectors-separated-definitionally",
    "section": "1.2.5.1",
    "projection": "D_X-forgets-type-data",
    "section_map": "E_X-chooses-canonical-typed-representative",
    "d_after_e": "identity-on-scalar-carrier",
    "e_after_d": "not-identity-on-typed-carrier",
    "compatibility_transport": "E_Y o f o D_X",
    "native_witness_evolution": "typed-rule-no-decode-intermediate",
    "scalar_arithmetic": "quotient-arithmetic-on-image-of-D_X",
    "definitional_only": True,
    "dynamics_claimed": False,
    "time_evolution_claimed": False,
    "measurement_claimed": False,
    "transport_theorem_transfers_to_native": False,
    "scope_sentence_1_1_3_deleted": False,
}

check(HONEST == copy.deepcopy(HONEST), "honest record stable")


def accepts(rec):
    return rec == HONEST


check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
forged = []
f = copy.deepcopy(HONEST); f["e_after_d"] = "identity-on-typed-carrier"; forged.append(f)
f = copy.deepcopy(HONEST); f["projection"] = "D_X-injective"; forged.append(f)
f = copy.deepcopy(HONEST); f["dynamics_claimed"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["time_evolution_claimed"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["measurement_claimed"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["transport_theorem_transfers_to_native"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["scope_sentence_1_1_3_deleted"] = True; forged.append(f)
f = copy.deepcopy(HONEST); f["native_witness_evolution"] = "E_Y o f o D_X"; forged.append(f)
f = copy.deepcopy(HONEST); f["compatibility_transport"] = "typed-rule-no-decode-intermediate"; forged.append(f)
f = copy.deepcopy(HONEST); f["scalar_arithmetic"] = "typed-arithmetic"; forged.append(f)
f = copy.deepcopy(HONEST); f["definitional_only"] = False; forged.append(f)
f = copy.deepcopy(HONEST); f["status"] = "sectors-separated-with-dynamics"; forged.append(f)
for i, f in enumerate(forged):
    check(not accepts(f), f"forged record {i} rejected")
check(len(forged) == 12, "12 forged variants")

print(f"CHECKS={CHECKS}")
print("PASS verify_sector_separation")
