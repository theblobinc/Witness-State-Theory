"""T33.8 (Rev 44): the L-record unbounded form and the bath model
obligations O1--O5.

Two remainders carried into Rev 44:

(L) Section 11.6.17 admitted certified range-bounded typed vanishing
    records (zeta to height 3*10^12, quadratic Dirichlet to height 32)
    and left the UNBOUNDED supply fenced behind a simplicity theorem,
    with the lfunctions licence check owed before any import or
    cluster run of that code.  This suite checks:
    (L1) no finite range extension supplies the unbounded record: for
         every tested height bound H, two multiplicity assignments
         agreeing at every vanishing in range and differing at the
         first vanishing above H have identical range records but
         different explicit-formula sums;
    (L2) an aggregate simplicity proportion does not supply the
         unbounded record either (the Section 11.6.15(ii) counterpair:
         same support, distinct count, total count and simple
         proportion; different explicit sums and different double
         vanishing) -- what is required is the per-vanishing residue
         datum at EVERY height, i.e. a simplicity theorem;
    (L3) THE LICENCE CHECK, performed 2026-12-14: the lfunctions
         package is described in Assaf et al., "Computing Motivic
         L-functions" (to appear; cited as reference [1] in
         Platt--Trudgian, "Zeros of quadratic Dirichlet L-functions",
         arXiv:2610.29018, whose Section 2.1 describes the package).
         No public repository and no licence statement for the package
         was located in the citing paper or in web search.  The check
         therefore returns NOT CLEARED: no import and no cluster run
         of lfunctions is authorized by this campaign.  (Its Arb
         dependency carries Arb's own licence, which does not license
         lfunctions.)  Citation-strength use of the published theorems
         (Section 11.6.17) is unaffected: citing a theorem is not an
         import.

(B) Section 8.7(xi) registered the extrapolated microscopic mode's
    model bath and timescale records under five obligations O1--O5.
    This suite checks their classification and load-bearingness:
    (B1) O1 (mode existence in the stated Hamiltonian form), O3
         (sector weight as readable mode data) and O4 (linewidth
         equals splitting) are SUBSTANTIVE; O2 (c = 1 normalisation
         in bath units) and O5 (sampling/schedule convention) are
         CONVENTIONS -- stipulated in the model, carrying no
         empirical content;
    (B2) the spectrum alone does not determine the ratio when the
         substantive data are missing: (A_K, A_W, c) = (6, 2, 1) and
         (5, 3, 2) have the same trace 8 and the same splitting
         square 20, hence the same eigenvalues, but ratios 3 and 5/3;
         the sector weight (O3) is what separates them (asymmetries
         4/sqrt(20) vs 2/sqrt(20));
    (B3) O4 is load-bearing for the timescale record only: at the
         balanced pair the splitting is 2, so linewidth = splitting
         gives tau = 1/2 while linewidth = twice the splitting gives
         tau = 1/4, at the same ratio 1;
    (B4) promotion of the model records to physical provenance
         requires discharging ALL THREE substantive obligations;
         discharging the two conventions (already stipulated) or any
         proper subset of the substantive three promotes nothing.

Record discipline: a wst-t338-v1 record is accepted only with the
exact status, licence outcome, classification, and flags below;
forged records (licence cleared, code imported/run, unbounded supply,
simplicity decided, obligations discharged, physical promotion) are
rejected.
"""
import copy
from fractions import Fraction

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def explicit_sum(locs, mults):
    return sum(Fraction(m, 1) / Fraction(r) for r, m in zip(locs, mults))


def main():
    # ---- (L1) no finite range supplies the unbounded record ----
    locs = [Fraction(2 * j + 1, 2) for j in range(12)]  # 1/2, 3/2, ...
    for H in (2, 3, 5, 8):
        base = [1] * 12
        alt = [1] * 12
        alt[H] = 2  # first vanishing above the range bound index H-1
        check(base[:H] == alt[:H], f"H={H}: range records identical")
        check(base[H:] != alt[H:], f"H={H}: assignments differ above H")
        s_base = explicit_sum(locs, base)
        s_alt = explicit_sum(locs, alt)
        check(s_alt - s_base == Fraction(1, 1) / locs[H],
              f"H={H}: explicit sums differ by exactly 1/rho above range")
        check(s_alt != s_base, f"H={H}: unbounded sums differ")

    # ---- (L2) aggregates do not supply per-vanishing types ----
    locs4 = [Fraction(1, 2), Fraction(3, 2), Fraction(5, 2), Fraction(7, 2)]
    m1 = [2, 1, 1, 1]
    m2 = [1, 2, 1, 1]
    for m in (m1, m2):
        check(len(set(locs4)) == 4, "same distinct count 4")
        check(sum(m) == 5, "same total multiplicity 5")
        check(sum(1 for x in m if x == 1) == 3, "same simple count 3")
    check(explicit_sum(locs4, m1) == Fraction(562, 105), "M1 sum 562/105")
    check(explicit_sum(locs4, m2) == Fraction(422, 105), "M2 sum 422/105")
    check(m1.index(2) != m2.index(2), "double vanishing at different sites")

    # ---- (L3) the licence check record ----
    licence = {
        "package": "lfunctions",
        "describing_source": "Assaf et al., Computing Motivic L-functions (to appear)",
        "citing_source": "Platt-Trudgian, Zeros of quadratic Dirichlet L-functions, arXiv:2610.29018, sec. 2.1",
        "public_repository_located": False,
        "licence_statement_located": False,
        "licence_cleared": False,
        "import_authorized": False,
        "code_imported": False,
        "code_run_by_campaign": False,
        "citation_strength_use_unaffected": True,
    }
    check(licence["licence_cleared"] is False, "licence NOT cleared")
    check(licence["import_authorized"] is False, "import NOT authorized")

    # ---- (B1) obligation classification ----
    obligations = {
        "O1_mode_existence": "substantive",
        "O2_c1_normalisation": "convention",
        "O3_sector_weight_readable": "substantive",
        "O4_linewidth_equals_splitting": "substantive",
        "O5_sampling_schedule": "convention",
    }
    check(sum(1 for v in obligations.values() if v == "substantive") == 3,
          "exactly three substantive obligations")
    check(sum(1 for v in obligations.values() if v == "convention") == 2,
          "exactly two conventions")

    # ---- (B2) spectrum alone does not determine the ratio ----
    def trace_split2(ak, aw, c):
        return ak + aw, (ak - aw) ** 2 + 4 * c * c
    t1, d1 = trace_split2(6, 2, 1)
    t2, d2 = trace_split2(5, 3, 2)
    check(t1 == t2 == 8, "same trace 8 (same eigenvalue sum)")
    check(d1 == d2 == 20, "same splitting square 20 (same eigenvalues)")
    check(Fraction(6, 2) != Fraction(5, 3), "ratios 3 vs 5/3 differ")
    check(Fraction(6 - 2) ** 2 == 16 and Fraction(5 - 3) ** 2 == 4,
          "asymmetry numerators D^2 = 16 vs 4 separate the pair (O3)")

    # recovery with O1--O3 in place, on a rational grid
    for ak in range(1, 9):
        for aw in range(1, 9):
            S = ak + aw
            D = ak - aw
            check(Fraction(S + D, 2) == ak and Fraction(S - D, 2) == aw,
                  f"pair recovery ({ak},{aw})")

    # ---- (B3) O4 load-bearing for the timescale only ----
    splitting = Fraction(2)  # balanced pair (4,4), c=1: sqrt(0+4) = 2
    tau_o4 = 1 / splitting
    tau_alt = 1 / (2 * splitting)
    check(tau_o4 == Fraction(1, 2) and tau_alt == Fraction(1, 4),
          "tau 1/2 under O4 vs 1/4 under doubled linewidth")
    check(tau_o4 / tau_alt == 2, "timescale differs by factor 2; ratio record unchanged (r=1)")

    # ---- (B4) promotion requires all substantive obligations ----
    substantive = {"O1", "O3", "O4"}
    def promotes(discharged):
        return substantive <= set(discharged)
    check(promotes({"O1", "O3", "O4"}) is True, "all substantive discharged promotes")
    for sub in ({"O1", "O3"}, {"O1", "O4"}, {"O3", "O4"}, {"O1"}, set(),
                {"O2", "O5"}, {"O1", "O3", "O4", "O2"} - {"O4"}):
        check(promotes(sub) is False, f"proper subset {sorted(sub)} promotes nothing")
    check(promotes({"O2", "O5", "O1", "O3", "O4"}) is True,
          "conventions stipulated + all substantive discharged promotes")

    # ---- record discipline ----
    honest = {
        "format": "wst-t338-v1",
        "status": "unbounded-fenced-licence-not-cleared-obligations-classified-no-promotion",
        "licence": licence,
        "obligations": obligations,
        "type_supplied_unbounded": False,
        "simplicity_decided_unbounded": False,
        "obligations_discharged": [],
        "model_records_promoted_to_physical": False,
        "physical_bath_record_supplied": False,
        "physical_timescale_record_supplied": False,
        "missing_inputs": [
            "typed-vanishing-record-for-l-function-vanishings-beyond-certified-ranges",
            "physical-bath-ratio-record",
            "physical-timescale-record",
        ],
    }

    def accept(rec):
        try:
            if rec.get("format") != "wst-t338-v1":
                return False
            if rec.get("status") != honest["status"]:
                return False
            if rec.get("licence") != licence:
                return False
            if rec.get("obligations") != obligations:
                return False
            for k in ("type_supplied_unbounded", "simplicity_decided_unbounded",
                      "model_records_promoted_to_physical",
                      "physical_bath_record_supplied",
                      "physical_timescale_record_supplied"):
                if rec.get(k) is not False:
                    return False
            if rec.get("obligations_discharged") != []:
                return False
            if rec.get("missing_inputs") != honest["missing_inputs"]:
                return False
            if set(rec.keys()) != set(honest.keys()):
                return False
            return True
        except Exception:
            return False

    check(accept(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["licence"] = dict(licence, licence_cleared=True); forged.append(f)
    f = copy.deepcopy(honest); f["licence"] = dict(licence, code_imported=True); forged.append(f)
    f = copy.deepcopy(honest); f["licence"] = dict(licence, import_authorized=True); forged.append(f)
    f = copy.deepcopy(honest); f["type_supplied_unbounded"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["simplicity_decided_unbounded"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["obligations_discharged"] = ["O1", "O3", "O4"]; forged.append(f)
    f = copy.deepcopy(honest); f["model_records_promoted_to_physical"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["physical_bath_record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["obligations"] = dict(obligations, O4_linewidth_equals_splitting="convention"); forged.append(f)
    f = copy.deepcopy(honest); f["missing_inputs"] = honest["missing_inputs"][:2]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "unbounded-supplied"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    check(len(forged) == 12, "12 forged records")

    print(f"verify_lrecord_bath_obligations: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
