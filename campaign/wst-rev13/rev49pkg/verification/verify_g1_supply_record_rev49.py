"""T39.2 (frontier F48.2): the G1 supply record kind, registered.

Section 11.5.14.  Section 11.5.13 (Proposition 11.5j) decomposed
the propagator fixing into two independent value-inputs -- a
coupling value gamma and an insertion value g -- proved neither
book-suppliable, and left G1's remainder as the two values, which
must arrive with a construction carrying K4's vertices, plus K4
itself.  This suite checks, in exact rational arithmetic, the
three further fences of Proposition 11.5k and registers the kind
a future supply must arrive in (Definition 11.15):

  (i) RECOVERY DEGENERATES AT gamma = 0.  Delta_Sen(0, g) is the
  zero operator for every g: at vanishing coupling the propagator
  collapses all insertions to one operator, the recovery formulas
  of Section 11.5.13(i) fail (the off-diagonal entry they divide
  by is 0), and g is not a function of Delta.  For gamma != 0 the
  recovery is exact.  A supply must therefore carry gamma > 0 --
  in the book gamma = u^2 with u = e^{Phi} > 0, so this is a
  consistency condition on the record, not an extra datum.

  (ii) A BARE gamma IS NORMALISATION-AMBIGUOUS.  With the residue
  normalisation factor c of Proposition 10.1's scope sentence,
  Delta_c(gamma, g) = -gamma (M(g) (x) cK).  The pairs
  (gamma, c) = (2, 1), (1, 2), (4, 1/2) give identical
  propagators at every g, while one gamma at c = 1 and c = 2
  gives propagators differing by exactly a factor 2.  A coupling
  value without its normalisation factor determines no
  propagator: the record must carry c (equivalently, name its
  normalisation).

  (iii) K4 IS INDEPENDENT OF THE TWO VALUES, QUANTIFIED.  In the
  finite model a tree exchange amplitude with vertex value v is
  A(v; gamma, g, c) = v * (off-diagonal entry of Delta_c)
  = -v gamma c, independent of g and of every finite receipt
  (K, the read-off, Delta itself at fixed v-free data).  At fixed
  (gamma, g, c) the values v = 1, 2, 3 give amplitudes pairwise
  differing by exactly gamma c (v1 - v2) != 0: supplying the two
  value-inputs, even with their normalisation, determines no
  vertex and no amplitude.  K4 is a third, independent input.

  (iv) THE KIND.  Definition 11.15 registers format
  wst-g1-supply-record-v1: exact fields gamma, insertion_g,
  background_u, normalisation_factor, k4_vertices_supplied,
  carrier, delta_offdiag, delta_diag (the two nonzero entries of
  Delta_c in the finite model, recomputed by the checker from
  the record's own values: -gamma c and -gamma g c).  A record
  is well-formed only if gamma > 0, u > 0, u^2 = gamma,
  c != 0, the claimed entries match the recomputation, and
  k4_vertices_supplied is a boolean.  Well-formedness is a type
  property of a hypothetical supply (the suite's examples use
  grid values); it supplies nothing for the book.  The campaign
  status record below asserts exactly that: kind registered, no
  values supplied, G1 still open on a record of this kind with
  k4_vertices_supplied true, arriving with its carrier.
"""
from fractions import Fraction as F
import sys

CHECKS = [0]

def check(cond, msg):
    CHECKS[0] += 1
    if not cond:
        raise AssertionError(msg)

def zero(n, m=None):
    return [[F(0)] * (m or n) for _ in range(n)]

def kron(A, B):
    n, m, p, q = len(A), len(A[0]), len(B), len(B[0])
    C = [[F(0)] * (m * q) for _ in range(n * p)]
    for i in range(n):
        for j in range(m):
            if A[i][j]:
                for k in range(p):
                    for l in range(q):
                        C[i * p + k][j * q + l] = A[i][j] * B[k][l]
    return C

def mul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    C = [[F(0)] * p for _ in range(n)]
    for i in range(n):
        for k in range(m):
            if A[i][k]:
                aik = A[i][k]
                for j in range(p):
                    C[i][j] += aik * B[k][j]
    return C

def iszero(A):
    return all(x == 0 for row in A for x in row)

# ---------- finite model of Sections 11.5.9(iii)/11.5.10(iv) ----------
bP = zero(2); bP[0][1] = F(1)
bM = zero(2); bM[1][0] = F(1)
Lp = [[F(1), F(0)], [F(0), F(2)]]
Linv = [[F(1), F(0)], [F(0), F(1, 2)]]
Kfac = mul(mul(bP, bM), Linv)
Dread = mul(bP, Linv)
check(Kfac == [[F(1), F(0)], [F(0), F(0)]], "K = E11")
check(Dread == [[F(0), F(1, 2)], [F(0), F(0)]], "read-off = (1/2) E12")

def M(g):
    return [[F(0), F(1)], [F(1), g]]

def delta_c(gamma, g, c):
    return [[-gamma * c * x for x in row] for row in kron(M(g), Kfac)]

def delta_sen(gamma, g):
    return delta_c(gamma, g, F(1))

gammas = [F(1, 2), F(1), F(2), F(3)]
gs = [F(-1), F(0), F(1, 2), F(1), F(2)]
cs = [F(1, 2), F(1), F(2), F(3)]

# ---------- (i) recovery degenerates at gamma = 0 ----------
for g in gs:
    check(iszero(delta_sen(F(0), g)), "Delta(0, g) is the zero operator for all g")
    check(delta_sen(F(0), g) == delta_sen(F(0), F(99)),
          "at gamma = 0 all insertions collapse to one propagator")
for gam in gammas:
    for g in gs:
        DS = delta_sen(gam, g)
        check(DS[0][2] != 0, "off-diagonal entry nonzero for gamma != 0")
        check(-DS[0][2] == gam, "gamma recovered for gamma != 0")
        check(DS[2][2] / DS[0][2] == g, "g recovered for gamma != 0")

# ---------- (ii) normalisation ambiguity of a bare gamma ----------
for g in gs:
    ref = delta_c(F(2), g, F(1))
    check(delta_c(F(1), g, F(2)) == ref, "(gamma,c)=(1,2) equals (2,1)")
    check(delta_c(F(4), g, F(1, 2)) == ref, "(gamma,c)=(4,1/2) equals (2,1)")
    check(delta_c(F(2), g, F(2)) == [[2 * x for x in row] for row in ref],
          "same gamma, c=2 doubles the propagator")
    check(delta_c(F(2), g, F(2)) != ref, "bare gamma does not fix Delta")
for gam in gammas:
    for c in cs:
        for g in gs:
            DS = delta_c(gam, g, c)
            check(DS[0][2] == -gam * c, "off-diagonal entry is -gamma c")
            check(DS[2][2] == -gam * g * c, "diagonal entry is -gamma g c")
            check(-DS[0][2] / c == gam, "gamma recovered only with c known")

# ---------- (iii) K4 independence, quantified ----------
def amplitude(v, gamma, g, c):
    return v * delta_c(gamma, g, c)[0][2]

vs = [F(1), F(2), F(3)]
for gam in gammas:
    for c in cs:
        for g in gs:
            amps = [amplitude(v, gam, g, c) for v in vs]
            check(len(set(amps)) == 3, "vertex values give distinct amplitudes")
            for i in range(3):
                for j in range(3):
                    check(amps[i] - amps[j] == -gam * c * (vs[i] - vs[j]),
                          "amplitude difference is exactly -gamma c (v_i - v_j)")
            # every v-free receipt is unchanged as v varies: K, Dread
            # and Delta_c were computed above without any v.
            check(amplitude(vs[0], gam, g, c) != amplitude(vs[1], gam, g, c),
                  "the two values + normalisation determine no amplitude")

# ---------- (iv) the registered kind: wst-g1-supply-record-v1 ----------
FIELDS = {"gamma", "insertion_g", "background_u", "normalisation_factor",
          "k4_vertices_supplied", "carrier", "delta_offdiag", "delta_diag"}

def supply_example(gamma, g, u, c, k4):
    return {"gamma": str(gamma), "insertion_g": str(g),
            "background_u": str(u), "normalisation_factor": str(c),
            "k4_vertices_supplied": k4, "carrier": "book-closed-typeII-carrier",
            "delta_offdiag": str(-gamma * c),
            "delta_diag": str(-gamma * g * c)}

def accepts_supply(r):
    try:
        assert set(r.keys()) == FIELDS
        gam = F(r["gamma"]); g = F(r["insertion_g"]); u = F(r["background_u"])
        c = F(r["normalisation_factor"])
        assert gam > 0 and u > 0 and u * u == gam and c != 0
        assert isinstance(r["k4_vertices_supplied"], bool)
        assert r["carrier"] == "book-closed-typeII-carrier"
        assert F(r["delta_offdiag"]) == -gam * c
        assert F(r["delta_diag"]) == -gam * g * c
        return True
    except Exception:
        return False

examples = [supply_example(F(1, 4), F(1, 2), F(1, 2), F(1), True),
            supply_example(F(1), F(-1), F(1), F(2), False),
            supply_example(F(4), F(2), F(2), F(1, 2), True)]
for e in examples:
    check(accepts_supply(e), "well-formed supply record (type example) accepted")
forged = []
f = supply_example(F(0), F(1), F(0), F(1), True); forged.append(f)          # gamma = 0
f = supply_example(F(2), F(1), F(1), F(1), True); forged.append(f)          # u^2 != gamma
f = supply_example(F(1), F(1), F(1), F(0), True); forged.append(f)          # c = 0
f = supply_example(F(1), F(1), F(1), F(1), True); f["delta_diag"] = "5"; forged.append(f)
f = supply_example(F(1), F(1), F(1), F(1), True); f["delta_offdiag"] = "-2"; forged.append(f)
f = supply_example(F(1), F(1), F(1), F(1), True); del f["background_u"]; forged.append(f)
f = supply_example(F(1), F(1), F(1), F(1), True); f["extra"] = 1; forged.append(f)
f = supply_example(F(1), F(1), F(1), F(1), "yes"); forged.append(f)         # k4 not boolean
f = supply_example(F(1), F(1), F(-1), F(1), True); forged.append(f)         # u < 0 (u^2 ok, sign wrong)
f = supply_example(F(1), F(1), F(1), F(1), True); f["carrier"] = "sen-paper-carrier"; forged.append(f)
N_SUPPLY_FORGED = len(forged)
for i, f in enumerate(forged):
    check(not accepts_supply(f), f"forged supply record {i} rejected")

# ---------- campaign status record ----------
GAM = "propagator-coupling-value-in-book-normalisations"
INS = "propagator-insertion-value-in-book-normalisations"
HONEST = {
    "status": "g1-supply-record-kind-registered-three-further-fences-no-values-supplied-g1-open-on-a-kind-record-with-k4-and-carrier-sigma-leaf-not-admitted",
    "attempted_input": "propagator-coupling-and-insertion-fixing-in-book-normalisations",
    "record_kind_registered": "wst-g1-supply-record-v1",
    "further_fences": ["recovery-degenerates-at-vanishing-coupling",
                       "bare-coupling-value-is-normalisation-ambiguous",
                       "k4-vertices-independent-of-the-two-values-quantified"],
    "values_supplied": [],
    "genuine_components_supplied": [],
    "extra_inputs_required": [GAM, INS],
    "acceptance": "wst-g1-supply-record-v1-with-k4-vertices-supplied-true-arriving-with-its-carrier",
    "g1_closed": False,
    "any_gate_closed": False,
    "sigma_leaf_admitted": False,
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
    check(accepts(dict(HONEST)), "honest status record accepted")
    forged = []
    f = dict(HONEST); f["g1_closed"] = True; forged.append(f)
    f = dict(HONEST); f["values_supplied"] = [GAM]; forged.append(f)
    f = dict(HONEST); f["values_supplied"] = [GAM, INS]; forged.append(f)
    f = dict(HONEST); f["record_kind_registered"] = "wst-g1-propagator-v1"; forged.append(f)
    f = dict(HONEST); f["acceptance"] = "bare-pair-of-values"; forged.append(f)
    f = dict(HONEST); f["extra_inputs_required"] = []; forged.append(f)
    f = dict(HONEST); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["spectrum_rate_computed"] = True; forged.append(f)
    f = dict(HONEST); f["further_fences"] = f["further_fences"][:2]; forged.append(f)
    f = dict(HONEST); del f["missing_inputs"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts(f), f"forged status record {i} rejected")
    print(f"verify_g1_supply_record_rev49: {CHECKS[0]} checks, "
          f"{len(examples)} supply examples accepted, "
          f"{N_SUPPLY_FORGED} supply forged and {len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
