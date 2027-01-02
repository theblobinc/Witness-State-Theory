"""T41.6 (Rev 51): the (R1) denotation-link route and the (R3)
interaction route for the Section 1.8.6 branch-phase primitive,
fifth pass.  Section 1.8.10.  Hypothesis strength ONLY.
Code-layer plain-0 exemption: this suite uses plain Python 0 in
code, per the layer-tagged notation rule adopted at the Rev 51
opening (code is an oracle, not prose); the manuscript section
it checks carries no zero digit in its body.

(i) A DENOTATION LINK DELIVERS DATA OR A COUPLING.  Grant the
missing input of Section 1.8.9 in its strongest form: a link
whose delivered verdict names the matching.  If the verdict is
finite data delivered to a checker, three situations share the
record data: honest identity (denotation identity, verdict
identity), honest swap (denotation swap, verdict swap), and
mislinked swap (denotation swap, verdict identity).  Every rule
from delivered verdicts to matchings -- all four are enumerated
-- errs in at least one situation: the rule that trusts the
verdict is correct on both honest situations and errs on the
mislinked one, and the correctness of the delivered verdict is
itself decidable from no data, so a data-delivering link is a
trusted leaf, not a checker semantics.  If the link delivers
no data but an ongoing physical coupling, the coupling is an
interaction, under (ii) and (iii).

(ii) THE QUADRATIC DICHOTOMY BEYOND UNITARITY.  Section 1.8.9
proved the dichotomy for unitary maps.  For ANY linear map on
the two-branch carrier (rows arbitrary Gaussian rationals, no
norm condition) and for any outcome weight given by a Hermitian
quadratic form (the Kraus / measurement case), the weight is
exactly its amplitude-weight base plus the single cross term
carrying the product of the two branch entries (resp. the
off-diagonal form entry); it varies across the phase grid iff
that product is nonvanishing, and under a real form conjugate
phases agree at every outcome weight.

(iii) THE DICHOTOMY BEYOND TWO BRANCHES.  On a three-branch
carrier, for rows of arbitrary linear maps and for the unitary
plane-rotation / permutation rows, an output weight varies
with the second branch's phase iff the row mixes that branch
with at least one other branch, and every part of the
variation is the cross term between the second branch's
amplitude and the combined amplitude of the other branches in
the row -- the pair cross term, or the same cross term against
a reference branch.  The exact degenerate subcase is checked
too: if the combined other-branch amplitude cancels exactly,
the weight reads nothing despite every entry being present.
Enlarging the carrier therefore supplies no phase
identification except by such mixing, through an amplitude
cross term, whose data are the amplitudes.

(iv) TEXT DISCIPLINE: Section 1.8.10 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit in the section body
(DUO display), scope sentence of Section 1.1.3 verbatim.

(v) RECORD DISCIPLINE for "wst-measurement-link-rev51-v1".

No measurement derivation or empirical content is claimed.
"""
import copy
import pathlib
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def gmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def gconj(a):
    return (a[0], -a[1])


def gabs2(a):
    return a[0] ** 2 + a[1] ** 2


def grealprod(a, b):
    return a[0] * b[0] + a[1] * b[1]


GO = (F(1), F(0))
GZ = (F(0), F(0))
GI = (F(0), F(1))
GRID = [GO, GI, (F(-1), F(0)), (F(3, 5), F(4, 5)), (F(3, 5), F(-4, 5)),
        (F(5, 13), F(12, 13)), (F(-5, 13), F(12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")

Z = (F(3, 5), F(4, 5))


def composite(z1, z2, matching):
    return gmul(z1, z2) if matching == "identity" else gmul(z1, gconj(z2))


# --------------------------------------- (i) link delivers data or a coupling
# Situations sharing ALL record data; the link's delivered
# verdict is the only varying delivered datum.
SITUATIONS = [("identity", "identity"),   # honest identity
              ("swap", "swap"),           # honest swap
              ("swap", "identity")]       # mislinked swap
VERDICTS = ["identity", "swap"]


def all_rules():
    # every function from delivered verdicts to matchings
    rules = []
    for f_id in VERDICTS:
        for f_sw in VERDICTS:
            table = {"identity": f_id, "swap": f_sw}
            rules.append(lambda v, t=table: t[v])
    return rules


rules = all_rules()
check(len(rules) == 4, "all verdict rules enumerated")
for rule in rules:
    errs = 0
    for denotation, verdict in SITUATIONS:
        if composite(Z, Z, rule(verdict)) != composite(Z, Z, denotation):
            errs += 1
    check(errs >= 1, "every data rule errs in at least one situation")
trust = {"identity": "identity", "swap": "swap"}
check(composite(Z, Z, trust["identity"]) == composite(Z, Z, "identity"),
      "trusting rule correct on the honest identity situation")
check(composite(Z, Z, trust["swap"]) == composite(Z, Z, "swap"),
      "trusting rule correct on the honest swap situation")
check(composite(Z, Z, trust["identity"]) != composite(Z, Z, "swap"),
      "trusting rule errs on the mislinked situation")
check(composite(Z, Z, "identity") == (F(-7, 25), F(24, 25)),
      "identity composite exact")
check(composite(Z, Z, "swap") == GO, "swap composite exact")
# the ambiguity is generic on the phase grid, not one example
ndiff = 0
for a in GRID:
    for b in GRID:
        if composite(a, b, "identity") != composite(a, b, "swap"):
            ndiff += 1
check(ndiff >= 25, "matching ambiguity generic on the grid")

# --------------------------------------- (ii) quadratic dichotomy, general linear
ALPHA = (F(3, 5), F(0))                   # |alpha|^2 = 9/25
BMAG = F(4, 5)                            # |beta|  = 4/5
ROWS = [GO, GI, GZ, (F(2), F(0)), (F(1), F(1)), (F(3, 5), F(4, 5)),
        (F(-2), F(1)), (F(5, 13), F(-12, 13))]
pairs = [(a, b) for a in ROWS for b in ROWS]
mix_seen = 0
nonmix_seen = 0
for (a, b) in pairs:
    base = gabs2(a) * gabs2(ALPHA) + gabs2(b) * BMAG ** 2
    vals = {}
    for zeta in GRID:
        beta = (BMAG * zeta[0], BMAG * zeta[1])
        out = (a[0] * ALPHA[0] - a[1] * ALPHA[1] + b[0] * beta[0] - b[1] * beta[1],
               a[0] * ALPHA[1] + a[1] * ALPHA[0] + b[0] * beta[1] + b[1] * beta[0])
        w = gabs2(out)
        cross = 2 * grealprod(gmul(a, ALPHA), gmul(b, beta))
        check(w == base + cross,
              "general linear row: weight = base + cross term, exactly")
        vals[zeta] = w
    varies = len(set(vals.values())) > 1
    mixes = (a != GZ) and (b != GZ)
    check(varies == mixes,
          "general linear row: weight reads the phase iff the row mixes")
    if varies:
        mix_seen += 1
    else:
        nonmix_seen += 1
check(mix_seen >= 4, "mixing general rows exercised")
check(nonmix_seen >= 4, "non-mixing general rows exercised")

# Hermitian quadratic forms (Kraus / measurement outcome weights):
# w(x) = sum conj(x_i) M_ij x_j with x = (alpha, beta*zeta).
FORMS = [((F(2), F(1)), (F(1), F(1))),                    # real PSD, mixing
         ((F(1), F(0)), (F(0), F(3))),                    # real diagonal
         ((F(5), F(2)), (F(2), F(1))),                    # real PSD, mixing
         ((F(3), F(-1)), (F(-1), F(2))),                  # real PSD, mixing
         ((F(2), (F(1), F(1))), ((F(1), F(-1)), F(1)))]    # complex Hermitian


def form_weight(M, zeta):
    (p, q), (qbar, r) = M
    beta = (BMAG * zeta[0], BMAG * zeta[1])
    x = [ALPHA, beta]
    entries = [[p, q], [qbar, r]]
    total = GZ
    for i in range(2):
        for j in range(2):
            mij = entries[i][j]
            if not isinstance(mij, tuple):
                mij = (mij, F(0))
            term = gmul(gmul(gconj(x[i]), mij), x[j])
            total = (total[0] + term[0], total[1] + term[1])
    check(total[1] == 0, "Hermitian form weight is real")
    return total[0]


for M in FORMS:
    (p, q), (qbar, r) = M
    if not isinstance(q, tuple):
        q = (q, F(0))
    if not isinstance(p, tuple):
        p = (p, F(0))
    if not isinstance(r, tuple):
        r = (r, F(0))
    base = p[0] * gabs2(ALPHA) + r[0] * BMAG ** 2
    vals = {}
    for zeta in GRID:
        beta = (BMAG * zeta[0], BMAG * zeta[1])
        w = form_weight(M, zeta)
        cross = 2 * gmul(gmul(gconj(ALPHA), q), beta)[0]
        check(w == base + cross,
              "Hermitian form: weight = base + off-diagonal cross term")
        vals[zeta] = w
    varies = len(set(vals.values())) > 1
    check(varies == (q != GZ),
          "Hermitian form: weight reads the phase iff its off-diagonal entry is present")
    if q[1] == 0:
        for zeta in GRID:
            check(form_weight(M, zeta) == form_weight(M, gconj(zeta)),
                  "real form: conjugate phases agree at the outcome weight")

# --------------------------------------- (iii) dichotomy beyond two branches
GAMMA = (F(12, 13), F(0))                 # third-branch amplitude
ROWS3 = [(GO, GZ, GZ), (GZ, GO, GZ), (GZ, GZ, GO),
         ((F(3, 5), F(0)), (F(4, 5), F(0)), GZ),
         ((F(3, 5), F(0)), GZ, (F(4, 5), F(0))),
         (GZ, (F(3, 5), F(0)), (F(4, 5), F(0))),
         ((F(3, 5), F(0)), (F(4, 5), F(0)), (F(5, 13), F(0))),
         ((F(0), F(3, 5)), (F(0), F(4, 5)), GZ),
         ((F(5, 13), F(12, 13)), (F(-12, 13), F(5, 13)), (F(1), F(1)))]
pair_mix_seen = 0
pair_nonmix_seen = 0
for (a, b, c) in ROWS3:
    base_terms = None
    vals = {}
    a_alpha = gmul(a, ALPHA)
    c_gamma = gmul(c, GAMMA)
    combined = (a_alpha[0] + c_gamma[0], a_alpha[1] + c_gamma[1])
    for zeta in GRID:
        beta = (BMAG * zeta[0], BMAG * zeta[1])
        acc = GZ
        for entry, amp in ((a, ALPHA), (b, beta), (c, GAMMA)):
            prod = gmul(entry, amp)
            acc = (acc[0] + prod[0], acc[1] + prod[1])
        w = gabs2(acc)
        cross = 2 * grealprod(combined, gmul(b, beta))
        rest = w - cross
        if base_terms is None:
            base_terms = rest
        check(rest == base_terms,
              "three-branch row: all phase variation is the cross term "
              "against the combined other-branch amplitude")
        vals[zeta] = w
    varies = len(set(vals.values())) > 1
    mixes_branch = (b != GZ) and (combined != GZ)
    check(varies == mixes_branch,
          "three-branch row: phase read iff the row mixes the phased "
          "branch with a non-cancelling other-branch amplitude")
    if varies:
        pair_mix_seen += 1
    else:
        pair_nonmix_seen += 1
check(pair_mix_seen >= 3, "branch-mixing three-branch rows exercised")
check(pair_nonmix_seen >= 3, "branch-non-mixing three-branch rows exercised")
# degenerate subcase: every entry present, combined other-branch
# amplitude cancels exactly -- the weight reads no phase.
GAMMA_CANCEL = (F(-3, 5), F(0))
vals = {}
for zeta in GRID:
    beta = (BMAG * zeta[0], BMAG * zeta[1])
    acc = GZ
    for entry, amp in ((GO, ALPHA), (GO, beta), (GO, GAMMA_CANCEL)):
        prod = gmul(entry, amp)
        acc = (acc[0] + prod[0], acc[1] + prod[1])
    vals[zeta] = gabs2(acc)
check(len(set(vals.values())) == 1,
      "exact cancellation of the combined amplitude: no phase reading")
# unitary rows on the enlarged carrier: plane rotations and
# permutations mixing branches one-two, one-three, two-three.
UNITARY3 = [((F(3, 5), F(0)), (F(4, 5), F(0)), GZ,
             (F(-4, 5), F(0)), (F(3, 5), F(0)), GZ, GZ, GZ, GO),
            ((F(3, 5), F(0)), GZ, (F(4, 5), F(0)),
             GZ, GO, GZ, (F(-4, 5), F(0)), GZ, (F(3, 5), F(0))),
            (GZ, GO, GZ, GO, GZ, GZ, GZ, GZ, GO)]
for flat in UNITARY3:
    rows = [flat[0:3], flat[3:6], flat[6:9]]
    for row in rows:
        check(sum(gabs2(e) for e in row) == 1, "enlarged unitary row norm unity")
    for i in range(3):
        for zeta in GRID:
            pass
    # pair reading by the first row, as above
    a, b, c = rows[0]
    vals = {}
    for zeta in GRID:
        beta = (BMAG * zeta[0], BMAG * zeta[1])
        acc = GZ
        for entry, amp in ((a, ALPHA), (b, beta), (c, GAMMA)):
            prod = gmul(entry, amp)
            acc = (acc[0] + prod[0], acc[1] + prod[1])
        vals[zeta] = gabs2(acc)
    varies = len(set(vals.values())) > 1
    a_alpha = gmul(a, ALPHA)
    c_gamma = gmul(c, GAMMA)
    combined = (a_alpha[0] + c_gamma[0], a_alpha[1] + c_gamma[1])
    check(varies == ((b != GZ) and (combined != GZ)),
          "enlarged unitary: phase read iff the row mixes the phased branch")

# ------------------------------------------------ (iv) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
start = ch1.index("## 1.8.10")
sec = ch1[start:ch1.index("# 1.9 How")]
body = sec.split("\n", 1)[1]
check("hypothesis / proposed_dynamics" in body, "hypothesis tag")
check("denotation link" in body, "denotation link route attempted")
check("trusted leaf" in body, "data-delivering link recorded as a trusted leaf")
check("quadratic" in body, "quadratic dichotomy named")
check("Hermitian" in body, "measurement-form case named")
check("three-branch" in body, "enlarged carrier treated")
check("Absent" in body, "empirical Absent")
check("not supplied" in body, "outcome stated")
check("0" not in body, "no zero digit in section body (DUO display)")
scope = ("the non-collapse axioms are requirements on the construction "
         "and interpretation of witnesses, and they are not axioms about "
         "wavefunction collapse or additional forces")
check(scope in ch1.replace("\n", " ") or scope in ch1,
      "Section 1.1.3 scope sentence stands")

# ------------------------------------------------ (v) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "r1_supplied", "link_delivers_data_is_checker_semantics",
          "link_correctness_decidable_from_data",
          "link_as_coupling_is_an_interaction",
          "r3_supplied",
          "general_linear_phase_reading_factors_through_amplitudes",
          "hermitian_form_phase_reading_needs_offdiagonal",
          "real_form_distinguishes_conjugate_phases",
          "enlarged_carrier_phase_reading_needs_branch_mixing",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-link-rev51-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "link_delivers_data_is_checker_semantics": False,
          "link_correctness_decidable_from_data": False,
          "link_as_coupling_is_an_interaction": True,
          "r3_supplied": False,
          "general_linear_phase_reading_factors_through_amplitudes": True,
          "hermitian_form_phase_reading_needs_offdiagonal": True,
          "real_form_distinguishes_conjugate_phases": False,
          "enlarged_carrier_phase_reading_needs_branch_mixing": True,
          "m_meas_1_supplied": False,
          "measurement_derived": False}


def accepts(rec):
    if set(rec) != FIELDS:
        return False
    return rec == HONEST


check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
FORGED = []
for key, val in [("r1_supplied", True), ("r3_supplied", True),
                 ("m_meas_1_supplied", True), ("measurement_derived", True),
                 ("link_delivers_data_is_checker_semantics", True),
                 ("link_correctness_decidable_from_data", True),
                 ("link_as_coupling_is_an_interaction", False),
                 ("general_linear_phase_reading_factors_through_amplitudes", False),
                 ("hermitian_form_phase_reading_needs_offdiagonal", False),
                 ("real_form_distinguishes_conjugate_phases", True),
                 ("enlarged_carrier_phase_reading_needs_branch_mixing", False),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-denotation-v1")]:
    r = copy.deepcopy(HONEST)
    r[key] = val
    FORGED.append(r)
r = copy.deepcopy(HONEST)
del r["r1_supplied"]
FORGED.append(r)
r = copy.deepcopy(HONEST)
r["extra"] = True
FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged record rejected: %s" % (r,))
check(len(FORGED) >= 12, "forged count")

print("verify_measurement_link_rev51: %d checks, all rc 0" % CHECKS)
print("PASS")
