#!/usr/bin/env python3
"""Degree-35 length-reduction certificate (six Aoki standard words).

Exact verification of the certificate reported in the sixth review,
grounded in Miranda-Movasati-Rufino-Villaflor, "Lengths of Hodge
characters in Fermat varieties" (arXiv:2609.27301v2), whose Table 2
lists the exceptional tuple of degree 35 as
gamma35 = (1,2,16,17,21,22,30,31) and Table 4 its lifted shorter
representative B = (10,12,13,53,56,66) at degree 70.

Certificate (all coefficients +1):
    B + W1 + ... + W6  =  A + D        (multiset equality mod 70)
where A = 2*gamma35 (the degree-70 lift), D is sixteen complementary
pairs (x, 70-x), and each Wi is an Aoki standard word:
W1, W2 of prime type 2, (i, i+35, 70-2i, 35);
W3..W5 distribution words W_{5,14,a} for a = 2, 4, 6;
W6 the distribution word W_{7,10,4}.

Verified here by exact arithmetic: the multiset identity, the Hodge
residue condition for all eight characters at all 24 units mod 70
(192 comparisons), standard-word classification of each Wi, and the
complementary-pair structure of D.

Geometric reading (conditional, ledger in the output): modulo
complementary pairs, A is B plus six standard characters.  B lives
on a Fermat fourfold; the Kang 2016 Cor. 3.2 route is DISPUTED at
its tensor-filtration step (seventh checkpoint; audit doc), and the
preferred carrier-specific route is B's Galois conjugate
(1,20,24,42,61,62) with this lab's degree-70 weighted quotient.
The Wi are Aoki standard cycles, D is linear/decomposable,
and A is the lift of gamma35 under the squaring power map; the
join/deletion/lift preservation theorems (preprint Sec. 3, after
Shioda-Aoki-Ran) then give algebraicity of gamma35.  Those geometric
theorems are cited dependencies, not machine-formalized here.
This is positive concatenation plus complementary-pair cancellation,
NOT the inadmissible inference from a doubled profile.
"""
import argparse
import json
from collections import Counter
from pathlib import Path

from fermat_stickelberger_certificates import distribution_words, is_hodge_word, units

GAMMA35 = [1, 2, 16, 17, 21, 22, 30, 31]
A_LIFT = [2 * a for a in GAMMA35]
B_REDUCED = [10, 12, 13, 53, 56, 66]
WORDS = [
    {"name": "W1", "prime_type": 2, "word": [17, 52, 36, 35]},
    {"name": "W2", "prime_type": 2, "word": [22, 57, 26, 35]},
    {"name": "W3", "prime_type": 5, "word": [2, 16, 30, 44, 58, 60]},
    {"name": "W4", "prime_type": 5, "word": [4, 18, 32, 46, 60, 50]},
    {"name": "W5", "prime_type": 5, "word": [6, 20, 34, 48, 62, 40]},
    {"name": "W6", "prime_type": 7, "word": [4, 14, 24, 34, 44, 54, 64, 42]},
]
PAIRS = [(4, 66), (6, 64), (10, 60), (12, 58), (13, 57), (14, 56),
         (16, 54), (17, 53), (18, 52), (20, 50), (22, 48), (24, 46),
         (26, 44), (30, 40), (34, 36), (35, 35)]
D_FLAT = [x for pair in PAIRS for x in pair]


RESCUE_SEED_70 = [1, 20, 24, 42, 61, 62]
GALOIS_UNIT_TO_RESCUE = 37


def classify_word(entry, modulus=70):
    """Classify a Wi as an Aoki standard word with parameters."""
    w = entry["word"]
    if entry["prime_type"] == 2:
        if modulus % 2:
            return {"kind": "p2_standard_requires_even_modulus",
                    "matches": False}
        d = modulus // 2
        i = w[0]
        expected = [i, i + d, modulus - 2 * i, d]
        return {"kind": "p2_standard_(i,i+d,m-2i,d)", "i": i,
                "matches": w == expected}
    p = entry["prime_type"]
    if modulus % p:
        return {"kind": "prime_type_does_not_divide_modulus",
                "matches": False}
    q = modulus // p
    for cand in distribution_words(modulus):
        if cand["p"] == p and cand["q"] == q and cand["word"] == w:
            return {"kind": "distribution_W_{p,q,a}", "p": p, "q": q,
                    "a": cand["a"], "matches": True}
    return {"kind": "unclassified", "matches": False}


def verify_certificate(a_lift=A_LIFT, b_reduced=B_REDUCED, words=WORDS,
                       pairs=PAIRS, modulus=70):
    """Generic exact verifier for a positive length-reduction certificate.

    Hardened per the seventh review: duplicate character names are
    rejected before the verification dictionary is built; complementary
    pairs must consist of valid nonzero residues; the coefficient
    report is computed from actual word multiplicities, never assumed.
    """
    names = ["A", "B"] + [w["name"] for w in words]
    if len(set(names)) != len(names):
        dupes = sorted(n for n in set(names) if names.count(n) > 1)
        raise ValueError(f"duplicate character names: {dupes}")
    d_flat = [x for pair in pairs for x in pair]
    lhs = Counter(b_reduced + [x for w in words for x in w["word"]])
    rhs = Counter(a_lift + d_flat)
    chars = {"A": a_lift, "B": b_reduced}
    chars.update({w["name"]: w["word"] for w in words})
    word_multiplicity = Counter(tuple(w["word"]) for w in words)
    coefficients = {w["name"]: word_multiplicity[tuple(w["word"])]
                    for w in words}
    comparisons = 0
    hodge = {}
    unit_list = units(modulus)
    for name, word in chars.items():
        ok = is_hodge_word(modulus, word)
        sums = {sum((t * a) % modulus for a in word) for t in unit_list}
        comparisons += len(unit_list)
        hodge[name] = {"is_hodge": bool(ok),
                       "residue_sums_unique": sorted(sums),
                       "expected": len(word) * modulus // 2}
    galois_image = sorted((GALOIS_UNIT_TO_RESCUE * a) % modulus
                            for a in b_reduced) if modulus == 70 else None
    return {
        "modulus": modulus,
        "multiset_equality_B_plus_W_equals_A_plus_D": lhs == rhs,
        "lhs_size": sum(lhs.values()), "rhs_size": sum(rhs.values()),
        "all_pairs_complementary": all(
            len(pair) == 2 and all(1 <= x <= modulus - 1 for x in pair)
            and pair[0] + pair[1] == modulus for pair in pairs),
        "pair_count": len(pairs),
        "hodge_characters": hodge,
        "unit_residue_comparisons": comparisons,
        "all_hodge": all(v["is_hodge"] for v in hodge.values()),
        "word_classifications": {w["name"]: classify_word(w, modulus)
                                 for w in words},
        "word_coefficients_by_name": coefficients,
        "coefficients_all_plus_one": all(
            c == 1 for c in word_multiplicity.values()),
        "galois_orbit_B_times_37": galois_image,
        "B_in_galois_orbit_of_degree70_rescue_seed": (
            galois_image == RESCUE_SEED_70),
        "arithmetic_certificate_valid": bool(
            lhs == rhs and all(v["is_hodge"] for v in hodge.values())),
        "geometric_realization_verified": False,
    }


def build_certificate():
    cert = verify_certificate()
    crt = [{"entry": a, "mod5": a % 5, "mod7": a % 7} for a in GAMMA35]
    residues35 = {sum((t * a) % 35 for a in GAMMA35) for t in units(35)}
    return {
        "schema": "wst-hodge-degree35-length-reduction/v1",
        "status": ("arithmetic_certificate_verified_geometric_"
                   "conclusion_conditional_on_ledger"),
        "gamma35": GAMMA35,
        "gamma35_crt_decomposition": crt,
        "gamma35_unit_residue_sums_mod35": sorted(residues35),
        "gamma35_unit_count_mod35": len(units(35)),
        "lift_A_degree70": A_LIFT,
        "reduced_B_degree70": B_REDUCED,
        "original_carrier": "X_35^6 (sixfold), Hodge type (3,3), 8 entries",
        "reduced_carrier": "X_70^4 (fourfold), Hodge type (2,2), 6 entries",
        "certificate": cert,
        "geometric_dependency_ledger": [
            {"step": "B algebraic on a Fermat fourfold (Kang route)",
             "dependency": "Kang 2016, Corollary 3.2 via Theorem 3.1 "
                           "and eq. (3.3), which invokes Kang 2015 "
                           "Proposition 2.2(iv) for X^1_m x X^{n-1}_m",
             "status": "DISPUTED_PROOF_STEP_NOT_ACCEPTED: the 2015 "
                       "proof of Prop. 2.2(iv) (p. 522) asserts a "
                       "factorwise Kunneth equality for the rational "
                       "level filtration that is false in general "
                       "(elliptic-curve tensor counterexample, see "
                       "docs/KANG_TENSOR_FILTRATION_AUDIT.md). The "
                       "statements are not thereby disproved, but "
                       "this lab does not accept the chain as a "
                       "certified geometric input at arbitrary degree"},
            {"step": "B algebraic via Galois-conjugate weighted quotient",
             "dependency": "B x 37 = (1,20,24,42,61,62) (verified here "
                           "and in Lean); that seed has the weighted "
                           "toric quotient recorded in docs/"
                           "FERMAT_FRONTIER_GEOMETRIC_RESCUES.md Sec. 2 "
                           "(weights (1,2,2,1,2,3), det 1400, weighted "
                           "degree 10 < weight sum 11), replayed by "
                           "src/fermat_frontier_geometric_rescues.py; "
                           "geometric argument at external paper level "
                           "(rStation 167 Thm A/B), adjunction, "
                           "uniruledness and class transfer not "
                           "kernel-formalized; Galois conjugation of "
                           "characters preserves algebraicity",
             "status": "paper_proof_with_audited_carrier_inputs "
                       "(follow-up 8, docs/"
                       "DEGREE70_WEIGHTED_QUOTIENT_AUDIT.md): Theorem "
                       "B hypotheses, deg(K_P+Z)=-1, F_A reduced/"
                       "irreducible and Theorem A character inputs "
                       "machine-verified; Z not quasismooth (singular "
                       "strata classified); adjunction, Bertini "
                       "curve step, bend-and-break and "
                       "Deligne/Conte-Murre/Shioda remain cited"},
            {"step": "Wi algebraic (Aoki standard cycles)",
             "dependency": "Aoki 1987 Thm 2-1 (odd primes) and the p=2 "
                           "standard curve (Remark 2-2 / Aoki-Shioda)",
             "status": ("published_theorem_cited; distribution-word "
                        "characters and the degree-25 instance are "
                        "Lean/machine verified in this lab")},
            {"step": "D algebraic (complementary pairs / linear cycles)",
             "dependency": "Ran-Shioda linear cycles",
             "status": "published_theorem_cited"},
            {"step": "join/deletion/permutation preserve algebraicity; "
                     "cancellation against decomposables",
             "dependency": "Aoki/Shioda/Ran inductive structure; "
                           "preprint Sec. 3 + formal module of tuples "
                           "Sec. 4 (operations preserve C submodule)",
             "status": "published_theorem_cited"},
            {"step": "descend lift A at degree 70 to gamma35 at degree 35",
             "dependency": "lift operation = pull-back along finite "
                           "power map X_70 -> X_35 and its identification "
                           "in the formal module R (preprint Sec. 3)",
             "status": "published_theorem_cited_not_formalized_here"},
            {"step": "exceptional-tuple generation / reduction framework",
             "dependency": "Aoki 1983 generation theorem; preprint "
                           "Theorem 4.4 (degrees <65 except 44,51,52)",
             "status": "preprint_claim_tables_spot_verified_here"},
        ],
        "noncircularity_note": (
            "No step assumes algebraicity of gamma35 or of the "
            "exceptional tuple xi_35. Seventh-checkpoint audit outcome: "
            "Kang's chain is not circular through gamma35, but its "
            "product step (2015 Prop. 2.2(iv) proof, p. 522; used in "
            "2016 eq. (3.3)) relies on a level-filtration Kunneth "
            "equality that fails in general, so the Kang route is "
            "reclassified as a disputed proof step. The preferred "
            "route for this exact carrier is the Galois-conjugate "
            "degree-70 weighted quotient already in this lab."),
        "admission_rule_check": (
            "This certificate is admissible under the tensor-vs-scaling "
            "rule: it is a positive multiset identity with certified "
            "cancellation, not an inference from a doubled profile."),
        "scope": ("Degree 35 is thereby a literature-backed geometric "
                  "reconstruction/verification task, not a new Hodge "
                  "proof by this lab and not a universal theorem."),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json-out", type=Path)
    args = parser.parse_args()
    cert = build_certificate()
    text = json.dumps(cert, indent=2)
    if args.json_out:
        args.json_out.write_text(text + "\n")
    print(text)


if __name__ == "__main__":
    main()
