"""T34.6 (Rev 44): theory-hierarchy bookkeeping, Section 11.6.26.

W_H = (B, X, S, P, D, E):
  B  the base theory (or book-without-the-branch);
  X  the extension statement adjoined to form the branch;
  S  the branch status, from the registered list
     {conditional-branch, promoted-by-discharge}: a claim proved
     on a conditional branch is citable only with its branch tag,
     and a branch is promoted to unconditional standing only when
     X itself is discharged in B (in which case it was never a
     genuine extension);
  P  provenance of the extension's admission;
  D  dependents -- every dependent inherits the branch tag and
     may not be cited at unconditional strength while the branch
     stands;
  E  evidence.

Finite-model core (the mechanical content): over atoms {p, c0, c1,
c2}, T0 = {p}, T(n+1) = Tn + {c_n}. Model counts halve at each step
(8, 4, 2, 1 of 16 valuations); each c_n is a theorem of T(n+1) and
not of Tn (an explicit countermodel exists in Tn). This is the
finite analogue of the T + Con(T) step: adjoining a statement makes
it provable on the branch and changes nothing about the base.
The Goedel fence itself (a consistent, sufficiently strong T does
not prove Con(T)) is stated in the text as the reason promotion is
forbidden, not proved by the finite model.

Four registered instances:
  (1) the schematic Con-hierarchy step -- conditional-branch;
  (2) the GRH branch of Section 11.6.13 -- conditional-branch on
      the external leaf;
  (3) the Proposition 10.1 hypothesis branch (H1, H2, H4, H5, H6)
      for the applications of Sections 10.5 and 11.3 --
      conditional-branch;
  (4) H3 -- promoted-by-discharge, the sole instance: it is proved
      in Chapters 3-4, so claims resting on it need no branch tag.
Forged records (12) are rejected.
"""
import copy
from itertools import product

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

FIELDS = {"B", "X", "S", "P", "D", "E"}
STATUSES = {"conditional-branch", "promoted-by-discharge"}

REG = {
    "con-hierarchy-step": {
        "B": "base-theory-T",
        "X": "Con(T)",
        "S": "conditional-branch",
        "P": "schematic-extension-T-plus-Con(T)",
        "D": ["claims-proved-in-T-plus-Con(T)"],
        "E": ["11.6.26-finite-model", "godel-second-incompleteness-as-fence"],
    },
    "grh-branch": {
        "B": "the-book-without-the-grh-leaf",
        "X": "RH-and-GRH-for-Dirichlet-L-functions",
        "S": "conditional-branch",
        "P": "external-leaf-grh-lean-statement-fidelity-audited-axiom-chain-unaudited",
        "D": ["location-claims-of-11.6.13"],
        "E": ["11.6.13", "11.6.24-record-(i)"],
    },
    "prop-10.1-hypothesis-branch": {
        "B": "the-book-without-H1-H2-H4-H5-H6",
        "X": "H1,H2,H4,H5,H6-for-closed-Type-II",
        "S": "conditional-branch",
        "P": "standing-hypotheses-of-Proposition-10.1-assumed-undischarged",
        "D": ["applications-of-10.5", "applications-of-11.3"],
        "E": ["11.5.3", "11.6.24-record-(iv)"],
    },
    "h3-retraction": {
        "B": "Chapters-3-4-free-theory",
        "X": "H3-free-theory-retraction",
        "S": "promoted-by-discharge",
        "P": "proved-in-Chapters-3-4",
        "D": ["claims-resting-on-H3-carry-no-branch-tag"],
        "E": ["11.5.3", "11.6.24-record-(iv)-exclusion"],
    },
}

ATOMS = ["p", "c0", "c1", "c2"]
def models(axioms):
    out = []
    for vals in product([False, True], repeat=len(ATOMS)):
        v = dict(zip(ATOMS, vals))
        if all(v[a] for a in axioms):
            out.append(v)
    return out

def is_theorem(axioms, stmt):
    return all(v[stmt] for v in models(axioms))

def main():
    # --- the type ---
    check(FIELDS == {"B", "X", "S", "P", "D", "E"}, "six fields")
    for name, rec in REG.items():
        check(set(rec.keys()) == FIELDS, f"{name} exact fields")
        check(rec["S"] in STATUSES, f"{name} registered status")
        check(len(rec["D"]) >= 1 and len(rec["E"]) >= 1, f"{name} shape")
    statuses = [r["S"] for r in REG.values()]
    check(statuses.count("conditional-branch") == 3, "three conditional branches")
    check(statuses.count("promoted-by-discharge") == 1, "exactly one discharged instance: H3")

    # --- the finite-model hierarchy ---
    theories = []
    ax = {"p"}
    theories.append(set(ax))
    for n in range(3):
        ax = ax | {f"c{n}"}
        theories.append(set(ax))
    counts = [len(models(t)) for t in theories]
    check(counts == [8, 4, 2, 1], "model counts halve: 8, 4, 2, 1 of 16")
    check(len(models(set())) == 16, "empty theory has all 16 valuations")
    for n in range(3):
        check(is_theorem(theories[n + 1], f"c{n}"), f"c{n} is a theorem of T{n+1}")
        check(not is_theorem(theories[n], f"c{n}"), f"c{n} is NOT a theorem of T{n}")
        # explicit countermodel in the base: p and earlier c's true, c_n false
        cm = {a: True for a in ATOMS}
        cm[f"c{n}"] = False
        check(all(cm[a] for a in theories[n]) and not cm[f"c{n}"],
              f"countermodel to c{n} exists in T{n}")
    check(is_theorem(theories[0], "p"), "the base claim p is a theorem of every level")
    for t in theories:
        check(is_theorem(t, "p"), "base theorems persist up the hierarchy")
    # adjoining never removes base theorems and never adds base proofs:
    # the set of theorems of Tn over the atoms is strictly increasing
    thm = [{a for a in ATOMS if is_theorem(t, a)} for t in theories]
    for n in range(3):
        check(thm[n] < thm[n + 1], "theorem sets strictly increase up the hierarchy")
    check(thm[0] == {"p"}, "base theorems are exactly {p}")

    # --- branch-tag inheritance on a claim DAG ---
    # claim: (statement, level at which proved); citing it at a lower
    # level (unconditional relative to that level) is the forbidden
    # silent promotion.
    def citable(claim_level, cite_level):
        return cite_level >= claim_level
    claims = {"ordinary": 0, "con-T": 1, "grh-location": 1, "typeII-application": 1, "h3-user": 0}
    for stmt, lvl in claims.items():
        check(citable(lvl, lvl), f"{stmt} citable at its own level")
        check(citable(lvl, lvl + 1), f"{stmt} citable above its level")
        if lvl >= 1:
            check(not citable(lvl, 0), f"{stmt} NOT citable unconditionally (level 0)")
    check(claims["h3-user"] == 0, "H3-dependent claims carry level 0: discharged, no tag")

    # --- the honest record ---
    honest = {
        "format": "wst-theory-hierarchy-v1",
        "status": "hierarchy-bookkeeping-registered-no-branch-promoted",
        "fields": ["B", "X", "S", "P", "D", "E"],
        "instances": sorted(REG.keys()),
        "statuses": sorted(STATUSES),
        "con_claim_cited_unconditionally": False,
        "grh_claim_cited_unconditionally": False,
        "typeII_application_cited_unconditionally": False,
        "h3_carries_branch_tag": False,
        "any_dependent_upgraded_beyond_branch": False,
        "provenance_dropped_from_any_branch": False,
        "hierarchy_collapsed_T1_equals_T0": False,
        "any_branch_promoted_without_discharge": False,
    }
    def accept(rec):
        try:
            return (set(rec.keys()) == set(honest.keys())
                    and all(rec[k] == v for k, v in honest.items()))
        except Exception:
            return False
    check(accept(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["con_claim_cited_unconditionally"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["grh_claim_cited_unconditionally"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["typeII_application_cited_unconditionally"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["h3_carries_branch_tag"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["any_dependent_upgraded_beyond_branch"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["provenance_dropped_from_any_branch"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["hierarchy_collapsed_T1_equals_T0"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["any_branch_promoted_without_discharge"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["instances"] = sorted(REG.keys())[:-1]; forged.append(f)
    f = copy.deepcopy(honest); f["fields"] = ["B", "X", "S", "P", "D"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "all-branches-promoted-unconditional"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    check(len(forged) == 12, "12 forged records")
    print(f"verify_theory_hierarchy: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
