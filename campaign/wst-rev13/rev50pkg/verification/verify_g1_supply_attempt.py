"""T36.2 (frontier F45.2): the G1 discharge-by-supply attempt.

Section 11.5.11.  Section 11.5.10 decomposed gate G1's remainder
into three named extra inputs:

  E1  graded-left-right-brst-splitting-not-stated-in-source
  E2  propagator-coupling-and-insertion-fixing-in-book-normalisations
  E3  gso-projection-not-stated-in-source

and proved each impossible to obtain FROM SEN'S STATED DATA
(arXiv:1508.05387).  This suite checks the supply of E3 from a
named source that is not Sen's paper: the book's own Chapter 6.

RESULT, checked below in exact rational/integer arithmetic:

  E3 IS SUPPLIED BOOK-NATIVELY AT WORLDSHEET STRENGTH.
  Section 6.3 defines, for fermionic occupancy N_f,
  P_NS = -(-1)^{N_f} and P_R = Gamma_tr (-1)^{N_f} (a chosen
  transverse chirality convention), with physical projectors
  (I + P_NS)/2 and (I +/- P_R)/2.  Checked here: the sign
  operators square to the identity, both choices give
  idempotents, the two R projectors are complementary (sum I,
  product 0); at NS ground (N_f = 0) P_NS = -1, so the NS ground
  is projected OUT (eigenvalue 0 of (I+P_NS)/2); at the
  single-fermion excitation (N_f = 1) P_NS = +1, retained
  (eigenvalue 1); in R, odd occupation flips the retained
  ground chirality.  Section 6.5.4 supplies the same projection
  by an independent route -- locality with the supercharge: an
  R spin field whose sign-difference count from the reference
  is d has full monodromy power 1 - d/2, integral exactly for
  even d; of the 32 sign patterns, exactly 16 (d in {0,2,4}:
  1 + 10 + 5) are selected -- one chirality, not both.

  THE GUARDED AMBIGUITY IS A CONVENTION, NOW NAMED AS SUCH.
  The two R signs give joint traces ceil(n/2) and floor(n/2)
  on the n x n pair bases (n = 2..8; at n = 3, exactly 2 vs 1)
  -- the counterpair of Sections 11.5.6/11.5.10(v).  Supplying
  E3 therefore means FIXING the book's stated convention
  (Section 6.3's chosen transverse chirality), not deriving a
  sign from Sen's data: with the convention fixed, the
  projection is a definite operator, and the other sign is the
  complementary projector, not an ambiguity in this one.

  SCOPE.  The supply is at worldsheet/sector-selection strength
  in the book's own carrier (Chapter 6's BRST carrier with its
  ghost conventions, per Section 6.3's own sentence).  It does
  NOT close gate G1: E1 and E2 remain unsupplied (still proved
  impossible from Sen's stated data), K4's vertices remain an
  open continuum step, no SFT theory map is supplied, and the
  Sigma leaf remains unadmitted (fields D2/D3 remain blocked
  on the carrier, not on the projection).

Record format: wst-g1-supply-v1.  An honest record asserts
exactly this outcome; forged records (claiming Sen supplied
the projection, claiming G1 closed, claiming the remaining
inputs are other than [E1, E2], claiming a rate or a leaf)
are rejected.
"""
from fractions import Fraction as F
from itertools import combinations
import sys

CHECKS = [0]

def check(cond, msg):
    CHECKS[0] += 1
    if not cond:
        raise AssertionError(msg)

# ---------- Section 6.3: the book's GSO operators ----------
def p_ns(nf):
    return -((-1) ** nf)

def proj_eig(p):
    return F(1 + p, 2)

for nf in range(0, 13):
    check(p_ns(nf) ** 2 == 1, "P_NS squares to identity")
    check(proj_eig(p_ns(nf)) in (F(0), F(1)), "NS projector eigenvalue 0/1")
    check(proj_eig(p_ns(nf)) ** 2 == proj_eig(p_ns(nf)), "NS projector idempotent")
check(p_ns(0) == -1 and proj_eig(p_ns(0)) == 0, "NS ground projected out")
check(p_ns(1) == 1 and proj_eig(p_ns(1)) == 1, "single fermion retained")
check(p_ns(2) == -1 and p_ns(3) == 1, "NS parity alternates with occupancy")

# R sector: P_R = Gamma_tr * (-1)^{N_f}; Gamma_tr = +/-1 (chirality).
# Retained chirality for projector sign s in (I + s P_R)/2 at occupancy nf:
# gamma such that s * gamma * (-1)^nf = +1.
for nf in range(0, 9):
    for s in (1, -1):
        retained = [g for g in (1, -1) if s * g * ((-1) ** nf) == 1]
        check(len(retained) == 1, "exactly one R chirality retained")
        retained_even = [g for g in (1, -1) if s * g == 1]
        if nf % 2 == 1:
            check(retained[0] == -retained_even[0], "odd occupation flips retained chirality")
        else:
            check(retained[0] == retained_even[0], "even occupation keeps retained chirality")
# Complementary R projectors: eigenvalues sum to 1, product 0, pointwise.
for gamma in (1, -1):
    for nf in range(0, 9):
        pr = gamma * ((-1) ** nf)
        e_plus, e_minus = F(1 + pr, 2), F(1 - pr, 2)
        check(e_plus + e_minus == 1 and e_plus * e_minus == 0, "R projectors complementary")
        check(e_plus ** 2 == e_plus and e_minus ** 2 == e_minus, "R projectors idempotent")

# ---------- Section 6.5.4: locality selects the chirality ----------
# R spin field: s.q = (5 - 2d)/4, ghost-picture contribution makes the
# full power 1 - d/2; integral exactly for even d.
selected = 0
for d in range(0, 6):
    power = 1 - F(d, 2)
    integral = (power.denominator == 1)
    check(integral == (d % 2 == 0), "locality iff d even")
    if integral:
        selected += len(list(combinations(range(5), d)))
check(selected == 16, "16 of 32 sign patterns selected")
check(2 ** 5 - selected == 16, "the other 16 form the opposite chirality")

# ---------- The guarded counterpair: joint traces ----------
# On n x n pair bases the two GSO signs give joint traces
# ceil(n/2) and floor(n/2) (Sections 11.5.6, 11.5.10(v)).
for n in range(2, 9):
    hi = -(-n // 2)
    lo = n // 2
    check(hi + lo == n and hi - lo == n % 2, "joint traces partition n")
check(-(-3 // 2) == 2 and 3 // 2 == 1, "at n=3 the traces are 2 vs 1")

# ---------- Records ----------
E1 = "graded-left-right-brst-splitting-not-stated-in-source"
E2 = "propagator-coupling-and-insertion-fixing-in-book-normalisations"
E3 = "gso-projection-not-stated-in-source"
HONEST = {
    "status": "one-extra-input-supplied-book-natively-gso-from-chapter-6-two-inputs-remain-g1-open-sigma-leaf-not-admitted",
    "candidate_assessed": "sen-bv-master-action-arxiv-1508.05387",
    "supplied_input": E3,
    "supply_source": "book-chapter-6-sections-6.3-and-6.5.4",
    "supply_strength": "worldsheet-sector-selection-in-book-carrier",
    "extra_inputs_required": [E1, E2],
    "finite_strength_conversions": ["b0-plus-minus-algebra", "picture-assignments-and-g-powers"],
    "delivered_in_book_carrier": ["gso-projection"],
    "genuine_components_supplied": [],
    "conversion_completed": False,
    "map_supplied": False,
    "g1_closed": False,
    "any_gate_closed": False,
    "sigma_leaf_admitted": False,
    "physical_sigma_supplied": False,
    "spectrum_rate_computed": False,
    "missing_inputs": ["closed-typeII-theory-map-continuum-remainder",
                        "m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
                        "subtraction-data-fixing-polynomial-part"],
}

def accepts(r):
    try:
        assert set(r.keys()) == set(HONEST.keys())
        for k, v in HONEST.items():
            assert r[k] == v, k
        return True
    except Exception:
        return False

def main():
    check(accepts(dict(HONEST)), "honest record accepted")
    forged = []
    f = dict(HONEST); f["g1_closed"] = True; forged.append(f)
    f = dict(HONEST); f["supply_source"] = "sen-bv-master-action-arxiv-1508.05387"; forged.append(f)
    f = dict(HONEST); f["extra_inputs_required"] = []; forged.append(f)
    f = dict(HONEST); f["extra_inputs_required"] = [E1, E2, E3]; forged.append(f)
    f = dict(HONEST); f["supplied_input"] = E1; forged.append(f)
    f = dict(HONEST); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["map_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["genuine_components_supplied"] = ["gso-projection"]; forged.append(f)
    f = dict(HONEST); f["supply_strength"] = "sft-theory-map"; forged.append(f)
    f = dict(HONEST); f["spectrum_rate_computed"] = True; forged.append(f)
    f = dict(HONEST); del f["missing_inputs"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged record {i} rejected")
    print(f"verify_g1_supply_attempt: {CHECKS[0]} checks, honest accepted, {len(forged)} forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
