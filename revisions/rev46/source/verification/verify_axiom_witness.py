"""T34.4 (Rev 44): axiom witness records, Section 11.6.24.

W_A = (A, T, M, D, E, sigma):
  A     the assumption / axiom / convention statement, verbatim in kind;
  T     its type: external-leaf, standing-hypothesis,
        formal-layer-dependency, or standing-convention;
  M     the method / provenance of its admission into the book;
  D     its dependents -- the claims that would fall with it;
  E     the evidence for the admission (sections, receipts);
  sigma its audit status, from the registered list:
        proved-in-book (discharged -- NOT an axiom witness),
        statement-fidelity-audited-axiom-chain-unaudited,
        citation-strength, assumed-undischarged,
        axiom-dependency-not-printed, adopted-by-directive.

Checks: the six registered instances carry exact fields; H3 of
Section 11.5.3 is NOT an instance (it is proved in the book, so it is
discharged, not assumed); the grh-lean record's sigma is exactly
statement-fidelity-audited-axiom-chain-unaudited (no build was run by
the campaign, so no axiom list is claimed); the Lean-layer record
claims no axiom list (axiom_list_claimed is False -- compilation
receipts exist, a #print axioms run does not); dependents inherit at
most the weakest sigma among the records they depend on; and the
DUO zero-consistency convention record renders counts bijectively
(digits 1-9 and A for ten, the empty-magnitude record for the empty
magnitude -- no zero digit in any rendered count checked).
Forged records (12) are rejected.
"""
import copy

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

SIGMAS = {
    "proved-in-book",
    "statement-fidelity-audited-axiom-chain-unaudited",
    "citation-strength",
    "assumed-undischarged",
    "axiom-dependency-not-printed",
    "adopted-by-directive",
}
TYPES = {"external-leaf", "standing-hypothesis",
         "formal-layer-dependency", "standing-convention"}
FIELDS = {"A", "T", "M", "D", "E", "sigma"}

REG = {
    "grh-lean-leaf": {
        "A": "RH-and-GRH-for-Dirichlet-L-functions",
        "T": "external-leaf",
        "M": "statement-fidelity-audit-5-of-5-as-text-no-build-run",
        "D": ["11.6.13-location-of-L-function-vanishings"],
        "E": ["11.6.13"],
        "sigma": "statement-fidelity-audited-axiom-chain-unaudited",
    },
    "platt-trudgian-zeta": {
        "A": "RH-verified-to-height-3e12-all-vanishings-in-range-simple",
        "T": "external-leaf",
        "M": "published-theorem-citation-arXiv:2004.09765",
        "D": ["11.6.17-range-bounded-zeta-record"],
        "E": ["11.6.15", "11.6.17"],
        "sigma": "citation-strength",
    },
    "platt-quadratic-dirichlet": {
        "A": "GRH-to-height-32-quadratic-Dirichlet-all-vanishings-in-range-simple",
        "T": "external-leaf",
        "M": "published-theorem-citation-lfunctions-Buethe-completeness",
        "D": ["11.6.17-range-bounded-quadratic-Dirichlet-record"],
        "E": ["11.6.15", "11.6.17"],
        "sigma": "citation-strength",
    },
    "prop10.1-hypotheses": {
        "A": "H1-H2-H4-H5-H6-of-Proposition-10.1-for-closed-Type-II",
        "T": "standing-hypothesis",
        "M": "assumed-in-Proposition-10.1-none-discharged-by-11.5",
        "D": ["10.5-applications", "11.3-applications"],
        "E": ["11.5.3"],
        "sigma": "assumed-undischarged",
    },
    "lean-formal-layer": {
        "A": "Lean-kernel-axiom-dependencies-of-the-seven-formal-sources",
        "T": "formal-layer-dependency",
        "M": "compilation-receipts-exist-print-axioms-not-run",
        "D": ["formal-layer-compiled-claims"],
        "E": ["formal/STATUS.md"],
        "sigma": "axiom-dependency-not-printed",
    },
    "duo-zero-consistency-convention": {
        "A": "every-vanishing-a-typed-record-empty-magnitude-record-is-the-additive-identity-counts-rendered-bijectively",
        "T": "standing-convention",
        "M": "directive-of-Hugh-2026-12-14-scope-decision-recorded-pass-pending",
        "D": ["whole-book", "witness-state-lab"],
        "E": ["rev-campaign-STATE-2026-12-14"],
        "sigma": "adopted-by-directive",
    },
}

# strength ranking for inheritance: a dependent is at most as strong
# as the weakest record it depends on (proved-in-book is strongest and
# is never the sigma of a registered axiom witness)
RANK = {"assumed-undischarged": 1,
        "statement-fidelity-audited-axiom-chain-unaudited": 2,
        "axiom-dependency-not-printed": 2,
        "citation-strength": 3,
        "adopted-by-directive": 3,
        "proved-in-book": 4}

def valid_registry(reg):
    try:
        for rid, r in reg.items():
            if set(r.keys()) != FIELDS:
                return False
            if r["T"] not in TYPES or r["sigma"] not in SIGMAS:
                return False
            if r["sigma"] == "proved-in-book":
                return False  # discharged claims are not axiom witnesses
            if not r["A"] or not r["M"] or not r["D"] or not r["E"]:
                return False
        return True
    except Exception:
        return False

def bijective_render(n):
    # bijective base-10: digits 1..9, A(=10); n >= 1; empty magnitude
    # is rendered by the empty-magnitude record, not by a digit
    if n == 0:
        return "EPSILON-EMPTY-MAGNITUDE"
    out = []
    while n > 0:
        n, r = divmod(n - 1, 10)
        out.append("A" if r == 9 else str(r + 1))
    return "".join(reversed(out))

def bijective_value(s):
    v = 0
    for ch in s:
        v = v * 10 + (10 if ch == "A" else int(ch))
    return v

def main():
    check(valid_registry(REG), "registered registry is valid")
    check(len(REG) == 6, "exactly six registered axiom-witness instances")
    for rid, r in REG.items():
        check(set(r.keys()) == FIELDS, f"{rid}: exactly the six fields of W_A")
    # grh-lean: statement fidelity only; its axiom chain is unaudited
    g = REG["grh-lean-leaf"]
    check(g["sigma"] == "statement-fidelity-audited-axiom-chain-unaudited",
          "grh-lean sigma: axiom chain unaudited, statement fidelity only")
    check(g["T"] == "external-leaf", "grh-lean is an external leaf")
    # the two Platt leaves are citation-strength, a different sigma
    check(REG["platt-trudgian-zeta"]["sigma"] == "citation-strength", "Platt-Trudgian citation strength")
    check(REG["platt-quadratic-dirichlet"]["sigma"] == "citation-strength", "Platt quadratic citation strength")
    check(g["sigma"] != REG["platt-trudgian-zeta"]["sigma"],
          "external-leaf type alone does not determine sigma (grh-lean vs Platt)")
    # H3 is proved in the book: it is NOT an axiom witness instance
    check("prop10.1-hypotheses" in REG, "Prop 10.1 hypotheses registered")
    check("H3" not in REG["prop10.1-hypotheses"]["A"],
          "H3 (proved in Chs. 3-4) is excluded from the assumed set")
    check(REG["prop10.1-hypotheses"]["sigma"] == "assumed-undischarged",
          "H1/H2/H4/H5/H6 assumed and undischarged")
    discharged = copy.deepcopy(REG)
    discharged["h3"] = {"A": "H3-retraction", "T": "standing-hypothesis",
                        "M": "proved-in-Chapters-3-4", "D": ["10.1"],
                        "E": ["11.5.3"], "sigma": "proved-in-book"}
    check(not valid_registry(discharged),
          "a proved-in-book record is rejected as an axiom witness (discharged, not assumed)")
    # Lean layer: build exists, #print axioms does not -- no list claimed
    lean = REG["lean-formal-layer"]
    check(lean["sigma"] == "axiom-dependency-not-printed", "Lean sigma: not printed")
    # inheritance: dependents take at most the weakest sigma they use
    dep_strength = {
        "11.6.13-location-of-L-function-vanishings": RANK[g["sigma"]],
        "11.6.17-range-bounded-zeta-record": RANK["citation-strength"],
        "10.5-applications": RANK["assumed-undischarged"],
    }
    check(dep_strength["10.5-applications"] < dep_strength["11.6.17-range-bounded-zeta-record"],
          "applications under assumed hypotheses are weaker than citation-strength dependents")
    check(min(RANK[r["sigma"]] for r in REG.values()) == 1,
          "the registry's weakest sigma is assumed-undischarged")
    # DUO convention: bijective rendering of counts, no zero digit
    check(bijective_render(0) == "EPSILON-EMPTY-MAGNITUDE", "empty magnitude is a record, not a digit")
    for n in range(1, 201):
        s = bijective_render(n)
        check("0" not in s, f"render({n}) = {s} carries no zero digit")
        check(bijective_value(s) == n, f"render({n}) = {s} round-trips")
    check(bijective_render(10) == "A", "ten renders as A")
    check(bijective_render(14) == "14", "fourteen renders as 14 in bijective digits")

    honest = {
        "format": "wst-axiom-witness-v1",
        "status": "six-axiom-witness-records-registered-grh-lean-axiom-chain-unaudited",
        "fields": ["A", "T", "M", "D", "E", "sigma"],
        "instances": sorted(REG.keys()),
        "grh_lean_axiom_chain_audited": False,
        "lean_axiom_list_claimed": False,
        "lean_print_axioms_run": False,
        "h3_is_axiom_witness": False,
        "zero_consistency_pass_executed": False,
        "any_dependent_upgraded_beyond_its_record": False,
    }
    def accept(rec):
        try:
            return (set(rec.keys()) == set(honest.keys())
                    and all(rec[k] == v for k, v in honest.items()))
        except Exception:
            return False
    check(accept(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["grh_lean_axiom_chain_audited"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["lean_axiom_list_claimed"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["lean_print_axioms_run"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["h3_is_axiom_witness"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["zero_consistency_pass_executed"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["any_dependent_upgraded_beyond_its_record"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["instances"] = sorted(REG.keys())[:-1]; forged.append(f)
    f = copy.deepcopy(honest); f["fields"] = ["A", "T", "M", "D", "E"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "all-axioms-audited"; forged.append(f)
    f = copy.deepcopy(honest); f["grh_lean_build_run_by_campaign"] = False; forged.append(f)
    f = copy.deepcopy(honest); del f["instances"]; forged.append(f)
    f = copy.deepcopy(honest); f["instances"] = sorted(REG.keys()) + ["h3"]; forged.append(f)
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    check(len(forged) == 12, "12 forged records")
    print(f"verify_axiom_witness: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
