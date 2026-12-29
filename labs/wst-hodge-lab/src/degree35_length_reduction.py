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
from itertools import product as iproduct
from math import gcd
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
                       pairs=PAIRS, modulus=70,
                       cancellation_method="dual_pairing"):
    """Generic exact verifier for a positive length-reduction certificate.

    Hardened per the seventh review: duplicate character names are
    rejected before the verification dictionary is built; complementary
    pairs must consist of valid nonzero residues; the coefficient
    report is computed from actual word multiplicities, never assumed.
    """
    deleted = [[x for pair in pairs for x in pair]] + [list(p) for p in pairs]
    validate_cancellation_method(deleted, cancellation_method, modulus)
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
        "cancellation_method": cancellation_method,
        "cancellation_denominator_audit": (
            cancellation_denominator_audit() if modulus == 70 else None),
    }


def is_self_dual_word(word, modulus=70):
    """True iff alpha^2 = 1 in the Fermat character group, i.e. the
    doubled entries 2*a_i are all congruent mod `modulus` (the
    character is taken modulo the diagonal subgroup).  By diagonal
    invariance of the intersection pairing, Q(V_alpha, V_beta) = 0
    unless beta = -alpha, so a pure-character cycle has
    Q(Z, Z) = 0 exactly for non-self-dual alpha."""
    return len({(2 * a) % modulus for a in word}) == 1


def dual_word(word, modulus=70):
    return [(-a) % modulus for a in word]


def cancellation_denominator_audit():
    """Ninth-checkpoint finding: MMRV Prop. 3.5's proof divides by
    deg(Z cap Z) for a pure-character Z, which is zero for every
    non-self-dual factor below.  This audits exactly the factors
    whose deletion this certificate uses."""
    factors = {"B": B_REDUCED, "A": A_LIFT, "D_joined_tuple": D_FLAT}
    factors.update({w["name"]: w["word"] for w in WORDS})
    pairs = {f"pair_{x}_{y}": [x, y] for x, y in PAIRS}
    table = {name: {"self_dual": is_self_dual_word(word),
                    "dual_word": dual_word(word)}
             for name, word in {**factors, **pairs}.items()}
    return {
        "factors": table,
        "non_self_dual_pair_count": sum(
            1 for name, row in table.items()
            if name.startswith("pair_") and not row["self_dual"]),
        "pair_count": len(PAIRS),
        "D_joined_tuple_self_dual": table["D_joined_tuple"]["self_dual"],
        "conclusion": (
            "the self-intersection denominator in MMRV Prop. 3.5 "
            "as printed vanishes for the D-tuple deletion used "
            "here and for 15 of the 16 individual pairs; the "
            "admitted routes are dual pairing Q(Z, Z^vee) != 0 "
            "or the blowup reconstruction RJ = -70 id (proposed "
            "repair, docs/CANCELLATION_REPAIR_AUDIT.md)"),
    }


def validate_cancellation_method(words, method, modulus=70):
    """Reject a cancellation certificate whose denominator vanishes."""
    if method == "self_intersection":
        bad = [list(w) for w in words if not is_self_dual_word(w, modulus)]
        if bad:
            raise ValueError(
                "self-intersection cancellation has zero denominator "
                f"for non-self-dual factors: {bad}")
    elif method not in ("dual_pairing", "blowup_RJ"):
        raise ValueError(f"unknown cancellation method: {method}")
    return True


def finite_map_descent():
    """Priority D: coordinate-squaring descent X_70^6 -> X_35^6.

    f([x0..x7]) = [x0^2..x7^2] on P^7 restricts to the Fermat
    sixfolds since (x^2)^35 = x^70.  It is finite of generic degree
    2^7 = 128 (2^8 sign choices modulo the diagonal sign, counted
    by enumeration below).  Equivariance f(xi . x) = xi^2 . f(x)
    doubles characters, so f^* sends V(gamma35) to V(A_LIFT).
    For a finite surjective morphism of smooth varieties,
    f_* f^* = deg(f) on rational Chow/cohomology (cited: Fulton,
    Intersection Theory, Ch. 1/6; MMRV Prop. 3.2 eq. (18) is the
    same statement in character language).  Hence V(A) algebraic
    (with its full rational Galois orbit) implies gamma35
    algebraic over Q via gamma = (1/128) f_* f^* gamma.
    """
    signs = list(iproduct([1, -1], repeat=8))
    canonical = {s if s[0] == 1 else tuple(-x for x in s) for s in signs}
    units70 = units(70)
    units35 = units(35)
    orbit_a70 = {tuple(sorted((u * a) % 70 for a in A_LIFT))
                 for u in units70}
    doubled_orbit = {tuple(sorted(2 * ((t * a) % 35) for a in GAMMA35))
                     for t in units35}
    orbit_gamma35 = {tuple(sorted((t * a) % 35 for a in GAMMA35))
                     for t in units35}
    return {
        "map": "f: X_70^6 -> X_35^6, [x_i] -> [x_i^2] on P^7",
        "restricts_to_fermat": bool(2 * 35 == 70),
        "generic_degree_enumerated": len(canonical),
        "generic_degree": 128,
        "character_doubling_A_equals_2_gamma": A_LIFT == [
            2 * a for a in GAMMA35],
        "galois_orbit_gamma35_size": len(orbit_gamma35),
        "galois_orbit_A70_size": len(orbit_a70),
        "doubling_bijects_rational_orbits": orbit_a70 == doubled_orbit,
        "descent_formula": "gamma = (1/128) * f_* f^* (gamma) over Q",
        "status": ("finite-map inputs (degree, character doubling, "
                   "rational-orbit bijection) machine-verified; "
                   "f_* f^* = deg and algebraicity of proper "
                   "pushforward cited (Fulton; MMRV Prop. 3.2(18)), "
                   "not Lean-formalized"),
    }


def standard_word_audit():
    """Priority B: per-Wi audit against MMRV Def. 3.7 / Prop. 3.7.

    Distribution words W_{p,q,a} in this lab's notation are exactly
    the p-standard characters s_{p,i} (i = a, d = p*q = 70) of
    MMRV Definition 3.7, which requires k = q >= 3 and p not
    dividing i.  Proposition 3.7 (standard characters algebraic)
    reduces non-unit i via the lift when gcd(i, d) = gcd(i, k).
    Finding: W2 has i = 22, divisible by p = 2, so it is NOT an
    s_{2,i} as defined; its correct citation is Lefschetz (1,1)
    on the Fermat surface (B^2_d = C^2_d, MMRV Remark 3.9), since
    it is a length-4 Hodge character.  A word is never accepted
    from its distribution pattern alone.
    """
    rows = []
    for w in WORDS:
        cls = classify_word(w, 70)
        p = w["prime_type"]
        q = 70 // p
        i = cls.get("i", cls.get("a"))
        ell = gcd(i, 70)
        snd_case = bool(
            (p >= 5) or (p == 3) or (p == 2 and 70 // 2 >= 4
                                     and (70 // 2) % 3 != 0))
        if len(w["word"]) == 4:
            route = (
                "Lefschetz (1,1) on the Fermat surface, "
                "B^2_70 = C^2_70 (MMRV Remark 3.9), length-4 "
                "Hodge character (primary route, ninth "
                "checkpoint)"
                + ("; additionally Def. 3.7-qualifying s_{2,17}"
                   if w["name"] == "W1" else
                   "; NOT Def. 3.7 standard (p divides i)"))
        elif i % p != 0 and snd_case:
            route = (
                "MMRV Def. 3.7 s_{p,i} + Prop. 3.7 (Aoki-Shioda "
                "cycle A_{p,d}, Def. 3.8; nonzero projection is "
                "the [A_{p,d}]_0 computation in Aok87/VL22 "
                "Thm 1.1, cited)")
        else:
            route = "UNROUTED: fails Def. 3.7 - do not admit"
        rows.append({
            "name": w["name"], "p": p, "k_q": q, "i": i,
            "word_length": len(w["word"]),
            "carrier_dimension": len(w["word"]) - 2,
            "def37_conditions": {
                "k_ge_3": q >= 3, "p_not_divide_i": i % p != 0,
                "Snd_case_applies_at_d70": snd_case},
            "prop37_lift_reduction": {
                "ell_gcd_i_70": ell, "gcd_i_k": gcd(i, q),
                "gcd_condition_holds": gcd(i, q) == ell,
                "reduced_j": i // ell,
                "reduced_degree_d_over_ell": 70 // ell,
                "reduced_j_unit_at_reduced_degree": (
                    gcd(i // ell, 70 // ell) == 1),
                "conductor_note": (
                    "ell=1 (W1, i=17 unit): no degree reduction, "
                    "conductor stays 70; ell=2 words reduce to "
                    "degree 35 with unit j")},
            "algebraicity_route": route,
            "field_of_definition": (
                "explicit Aoki-Shioda complete intersection "
                "(MMRV Def. 3.8) over a cyclotomic/Kummer field; "
                "per-word coefficient extraction done in this lab "
                "only for the degree-25 instance (c^5 = -5)"),
            "join_compatibility": "MMRV Prop. 3.8 (algebraic tuples)",
        })
    return rows


CANCELLATION_RULE = {
    "rule_id": "WST-JOIN-DEL-1",
    "statement": (
        "Join/deletion for Fermat algebraic tuples: if alpha is "
        "algebraic (certified in C), then alpha' is algebraic if "
        "and only if the join alpha * alpha' is algebraic.  In "
        "particular a complementary-pair (linear/decomposable) "
        "tuple D can be cancelled: D * alpha' algebraic with D "
        "algebraic implies alpha' algebraic."),
    "reference_chain": (
        "Statement: MMRV Prop. 3.5(ii) / Prop. 3.8. FLAW FOUND "
        "(ninth checkpoint): the printed proof of Prop. 3.5 "
        "divides by deg(Z cap Z) for a pure-character cycle Z, "
        "which is zero unless alpha^2 = 1 - false for the "
        "D-tuple and 15 of 16 pairs in this certificate. "
        "Repairs: (i) minimal dual pairing Q(Z, Z^vee) != 0 "
        "with Z^vee in the inverse character (Galois conjugate, "
        "algebraic by MMRV Remark 3.2); (ii) blowup "
        "reconstruction RJ = -m id (fibre scalar m-m-m, "
        "calculations audited in "
        "src/join_deletion_repair_audit.py). Other inputs: "
        "[DFVL23, Thm 1.2] join formula, [Shi79, Thm II], "
        "MMRV Cor. 3.1, Prop. 3.6 linear cycles."),
    "admission_conditions": [
        "each factor's membership in C is certified separately "
        "in its own ledger row (never from profile shape alone)",
        "the multiset identity being cancelled is exact "
        "(machine-verified, positive coefficients)",
        "the cancellation method is dual_pairing or blowup_RJ; "
        "self_intersection is admitted only for self-dual "
        "factors (verifier rejects zero denominators)",
        "no inference from a doubled profile/word to a factor "
        "(tensor-vs-scaling rule); deletion is a geometric "
        "correspondence operation, not lattice division",
    ],
    "status": ("REPAIR_PROPOSED_NOT_FULLY_AUDITED: original "
               "Prop. 3.5 proof not accepted as printed; dual "
               "repair and blowup scalar calculation audited, "
               "remaining blowup substeps itemized in "
               "docs/CANCELLATION_REPAIR_AUDIT.md; not "
               "Lean-formalized"),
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
        "finite_map_descent": finite_map_descent(),
        "standard_word_audit": standard_word_audit(),
        "cancellation_rule": CANCELLATION_RULE,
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
            {"step": "Wi algebraic (per-word audit, eighth checkpoint)",
             "dependency": "MMRV Def. 3.7/3.8 + Prop. 3.7 "
                           "(Aoki-Shioda cycles A_{p,d}; Aok87), "
                           "with Prop. 3.2 lift reduction",
             "status": ("per-word conditions machine-checked in "
                        "standard_word_audit: W1,W3,W4,W5,W6 meet "
                        "Def. 3.7 (k>=3, p∤i, Snd case) and the "
                        "Prop. 3.7 gcd lift condition with unit "
                        "reduced j mod 35; W2 FAILS Def. 3.7 "
                        "(i=22 divisible by 2) and is rerouted to "
                        "Lefschetz (1,1), B^2_70=C^2_70 (MMRV "
                        "Remark 3.9). Nonzero projections are the "
                        "Aok87/VL22 cycle-class computations, "
                        "cited; only the degree-25 instance is "
                        "independently replayed in this lab")},
            {"step": "D algebraic (complementary pairs / linear cycles)",
             "dependency": "Ran-Shioda linear cycles",
             "status": "published_theorem_cited"},
            {"step": "join/deletion/permutation preserve algebraicity; "
                     "cancellation against decomposables",
             "dependency": "reusable rule WST-JOIN-DEL-1 "
                           "(cancellation_rule in this certificate): "
                           "MMRV Prop. 3.5(ii) + Prop. 3.8, resting "
                           "on DFVL23 Thm 1.2 join formula, Shioda "
                           "Thm II inductive structure, MMRV "
                           "Cor. 3.1; linear pairs via Prop. 3.6",
             "status": ("exact reference chain recorded (eighth "
                        "checkpoint); cited realization rule with "
                        "admission conditions, not formalized")},
            {"step": "descend lift A at degree 70 to gamma35 at degree 35",
             "dependency": "finite coordinate-squaring map "
                           "f: X_70^6 -> X_35^6, gamma = "
                           "(1/128) f_* f^* gamma (Fulton finite "
                           "pushforward; MMRV Prop. 3.2(18) lift "
                           "equivalence via the same covering map)",
             "status": ("closed at paper-proof level (eighth "
                        "checkpoint): degree 128, character "
                        "doubling and rational-orbit bijection "
                        "machine-verified in finite_map_descent; "
                        "pushforward theorem cited, not "
                        "Lean-formalized")},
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
