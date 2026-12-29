#!/usr/bin/env python3
"""Repaired-engine probe toward exceptional degrees 44, 51, 52.

Inputs are the MMRV Table 2 / Table 4 representatives
(arXiv:2609.27301, fetched PDF sha256 f59119cf...):

  q=44: xi at degree 44 (8,11,15,19,27,31,43), length 7;
        lifted representative at degree 132
        B44 = (3,37,39,75,84,99,125), length 7.
  q=51: lifted representative at degree 102
        B51 = (7,19,25,60,68,87,91), length 7.
  q=52: lifted representative at degree 156
        B52 = (24,51,63,75,87,97,149), length 7.

Verified exactly here:
  * each representative is a Hodge tuple at its degree: all unit
    residue sums equal (len * degree)/2 (odd length 7, even
    degree -- the formal-module Hodge condition);
  * Gate 1 (rational span) and Gate 2 (integral lattice) status
    of each lifted signed profile against (a) prime-p Aoki
    standard (distribution) words at the lifted degree -- the
    algebraically certified lane -- and (b) all distribution
    words;
  * for q=44, the profile difference B44 - lift(xi44) against
    the same spans (the quantity a length-reduction certificate
    would have to kill with standard words).

Interpretation discipline: signed profiles of complementary
pairs are zero, so profile-span results are necessary, not
sufficient, for a positive multiset identity.  Odd length-7
tuples are stabilized by epsilon_m = (m/2) (MMRV Def. 3.9):
B * epsilon is a length-8 (3,3) character on a Fermat sixfold,
not a fivefold middle class.  Eleventh-checkpoint correction:
with the p=2 family included the obstruction is exact 2-torsion
in the standard profile lattice, not a rank obstruction.
2B in L_std does not imply B algebraic (doubling is
concatenation, not cycle scaling).  No algebraicity claim is
made for any of 44/51/52.
"""
import argparse
import json
from pathlib import Path

from fermat_stickelberger_certificates import (
    distribution_words, divisors, in_generated_lattice, odd_matrix,
    rank, signature_word_profiles, signed_profile, units)


def _is_prime(p):
    return p >= 2 and all(p % q for q in range(2, p))


def sd_lifted_profiles(degree):
    """SUPERSEDED odd-only lane (kept for the correction record):
    distribution_words enumerates odd p only, so this omits the
    p=2 standard family.  Use corrected_standard_generators."""
    out, seen = [], set()
    for d_sub in divisors(degree):
        if d_sub < 4:
            continue
        factor = degree // d_sub
        for w in distribution_words(d_sub):
            if not _is_prime(w["p"]):
                continue
            prof = signed_profile(
                degree, [factor * a for a in w["word"]])
            if prof not in seen:
                seen.add(prof)
                out.append(prof)
    return out


def p2_standard_words(degree):
    """s_{2,i} = (i, k+i, d-2i, k) in (Z/dZ)^4, d = 2k, 2 ∤ i
    (MMRV Def. 3.7), represented with entries in 1..d-1 and
    Hodge-verified.  distribution_words omits this family."""
    if degree % 2:
        return []
    k = degree // 2
    out = []
    for i in range(1, degree):
        if i % 2 == 0:
            continue
        third = (degree - 2 * i) % degree
        if third == 0:
            continue
        word = [i, (i + k) % degree, third, k]
        if all(0 < a < degree for a in word) and _hodge(degree, word):
            out.append({"p": 2, "k": k, "a": i, "word": word,
                        "profile": list(signed_profile(degree, word))})
    return out


def _hodge(degree, word):
    from fermat_stickelberger_certificates import is_hodge_word
    return is_hodge_word(degree, word)


def _s2_case_ok(d_sub):
    """MMRV S^n_d surface cases admitting s_{2,i} at degree d_sub."""
    if d_sub % 2 or d_sub < 6:
        return False
    if d_sub == 6 or (d_sub % 6 == 0 and d_sub // 6 > 1):
        return True
    k = d_sub // 2
    return k >= 4 and k % 3 != 0


def corrected_standard_generators(degree):
    """Corrected standard lane: prime-standard (odd p, p ∤ i) and
    p=2 standard words at every divisor degree (with the S^n_d
    case restriction for p=2), lifted to `degree`, deduplicated
    by signed profile with a provenance label kept."""
    out, seen = [], set()

    def add(label, profile):
        key = tuple(profile)
        if any(profile) and key not in seen:
            seen.add(key)
            out.append({"label": label, "profile": list(profile)})

    for d_sub in divisors(degree):
        if d_sub < 4:
            continue
        factor = degree // d_sub
        for w in distribution_words(d_sub):
            if not _is_prime(w["p"]) or w["a"] % w["p"] == 0:
                continue
            add(f"lift{factor}:s{w['p']},{w['a']}@{d_sub}",
                signed_profile(degree,
                               [factor * a for a in w["word"]]))
        if _s2_case_ok(d_sub):
            for w in p2_standard_words(d_sub):
                add(f"lift{factor}:s2,{w['a']}@{d_sub}",
                    signed_profile(degree,
                                   [factor * a for a in w["word"]]))
    return out

def saturation_quotient(degree, profiles):
    """Smith structure of K / L via the torsion of Z^n / L.

    L (generated by `profiles`, all in the integer odd kernel K)
    has Q-span equal to the odd kernel when its rank is the
    kernel dimension; then sat(L) = K and K/L is exactly the
    torsion subgroup of coker(Z^gens -> Z^n), read off the Smith
    diagonal of the (small-entry) generator column matrix.  This
    avoids a kernel-basis/coordinate route whose unimodular
    transform coefficients explode (timed out at 280s in
    testing; the direct Smith form below is seconds)."""
    import sympy as sp
    from sympy.matrices.normalforms import smith_normal_form
    n = len(profiles[0]) if profiles else (degree - 1) // 2
    kernel_dim = n - rank(odd_matrix(degree), n)
    gen_rank = rank([list(p) for p in profiles], n)
    assert gen_rank == kernel_dim, (gen_rank, kernel_dim)
    gmat = sp.Matrix(n, len(profiles),
                     lambda i, j: int(profiles[j][i]))
    smith = smith_normal_form(gmat, domain=sp.ZZ)
    diag = [abs(int(smith[i, i])) for i in range(min(smith.shape))]
    nonzero = [d for d in diag if d]
    invariants = [d for d in nonzero if d > 1]
    index = 1
    for dval in nonzero:
        index *= dval
    return {"kernel_dim": kernel_dim, "generator_rank": gen_rank,
            "smith_diagonal_nonzero": nonzero,
            "quotient_invariants_gt1": invariants,
            "quotient_structure": (
                " x ".join(f"Z/{d}" for d in invariants)
                if invariants else "trivial"),
            "lattice_index": index,
            "method": "torsion of Z^n / L from Smith form of "
                      "generator columns (sat(L) = odd kernel)"}


def hermite_with_transform(rows):
    """lab hermite_basis algorithm with row-operation tracking:
    returns (basis_rows, transform) with basis = transform @ rows."""
    from fermat_stickelberger_certificates import _xgcd
    a = [list(map(int, r)) for r in rows]
    m = len(a)
    tr = [[int(i == j) for j in range(m)] for i in range(m)]
    if not a:
        return [], []
    n = len(a[0])
    r = 0
    for col in range(n):
        if r >= len(a):
            break
        piv = next((i for i in range(r, len(a)) if a[i][col]), None)
        if piv is None:
            continue
        a[r], a[piv] = a[piv], a[r]
        tr[r], tr[piv] = tr[piv], tr[r]
        for i in range(r + 1, len(a)):
            if a[i][col] == 0:
                continue
            g, s, t = _xgcd(a[r][col], a[i][col])
            row_r, row_i = a[r], a[i]
            tr_r, tr_i = tr[r], tr[i]
            a[r] = [s * x + t * y for x, y in zip(row_r, row_i)]
            tr[r] = [s * x + t * y for x, y in zip(tr_r, tr_i)]
            a[i] = [(row_i[col] // g) * x - (row_r[col] // g) * y
                    for x, y in zip(row_r, row_i)]
            tr[i] = [(row_i[col] // g) * x - (row_r[col] // g) * y
                     for x, y in zip(tr_r, tr_i)]
        if a[r][col] < 0:
            a[r] = [-x for x in a[r]]
            tr[r] = [-x for x in tr[r]]
        r += 1
    keep = [i for i, row in enumerate(a) if any(row)]
    a = [a[i] for i in keep]
    tr = [tr[i] for i in keep]
    pivots = [next(i for i, x in enumerate(row) if x) for row in a]
    for k in range(len(a) - 1, -1, -1):
        col = pivots[k]
        for i in range(k):
            if a[i][col]:
                f = a[i][col] // a[k][col]
                a[i] = [x - f * y for x, y in zip(a[i], a[k])]
                tr[i] = [x - f * y for x, y in zip(tr[i], tr[k])]
    return a, tr


def decomposition_witness(generators, target):
    """Explicit integral coefficients over labeled generators with
    sum == target, via tracked Hermite basis; verified by direct
    reconstruction before returning."""
    rows = [g["profile"] for g in generators]
    basis, tr = hermite_with_transform(rows)
    pivots = [next(i for i, x in enumerate(row) if x) for row in basis]
    rem = list(map(int, target))
    coeffs_basis = []
    for row, col in zip(basis, pivots):
        if rem[col] % row[col]:
            return {"exists": False}
        f = rem[col] // row[col]
        coeffs_basis.append(f)
        rem = [x - f * y for x, y in zip(rem, row)]
    if any(rem):
        return {"exists": False}
    gen_coeffs = [0] * len(generators)
    for f, trow in zip(coeffs_basis, tr):
        for j, c in enumerate(trow):
            gen_coeffs[j] += f * c
    total = [0] * len(target)
    terms = {}
    for c, g in zip(gen_coeffs, generators):
        if c:
            terms[g["label"]] = c
            total = [x + c * y for x, y in zip(total, g["profile"])]
    assert total == list(map(int, target))
    return {"exists": True, "nonzero_terms": len(terms),
            "coefficients_by_label": terms,
            "max_abs_coefficient": max(
                (abs(c) for c in terms.values()), default=0),
            "verified_by_direct_reconstruction": True}


def verify_decomposition_witness(generators, target,
                                 coefficients_by_label):
    """Independent replay check for a decomposition witness.

    Returns False (never raises) on unknown or duplicate labels,
    non-integer coefficients, or a reconstructed profile different
    from `target`.  Tampered witnesses must be rejected here."""
    labels = [g["label"] for g in generators]
    if len(set(labels)) != len(labels):
        return False
    by_label = {g["label"]: g["profile"] for g in generators}
    total = [0] * len(target)
    for label, coeff in coefficients_by_label.items():
        if label not in by_label:
            return False
        if not isinstance(coeff, int) or isinstance(coeff, bool):
            return False
        profile = by_label[label]
        if len(profile) != len(target):
            return False
        total = [x + coeff * y for x, y in zip(total, profile)]
    return total == list(map(int, target))


CASES = [
    {"q": 44, "lifted_degree": 132,
     "xi_at_q": [8, 11, 15, 19, 27, 31, 43],
     "B_lifted": [3, 37, 39, 75, 84, 99, 125]},
    {"q": 51, "lifted_degree": 102,
     "xi_at_q": None,
     "B_lifted": [7, 19, 25, 60, 68, 87, 91]},
    {"q": 52, "lifted_degree": 156,
     "xi_at_q": None,
     "B_lifted": [24, 51, 63, 75, 87, 97, 149]},
]


def hodge_tuple_check(degree, word):
    sums = {sum((t * a) % degree for a in word) for t in units(degree)}
    return {"unit_residue_sums_unique": sorted(sums),
            "expected_len_times_degree_over_2": len(word) * degree // 2,
            "is_hodge_tuple": sums == {len(word) * degree // 2}
            and all(0 < a < degree for a in word)}


def span_status(profiles, target, ncols):
    base = rank([list(p) for p in profiles], ncols) if profiles else 0
    aug = rank([list(p) for p in profiles] + [list(target)], ncols)
    in_span = aug == base
    return {"generator_count": len(profiles), "span_rank": base,
            "augmented_rank": aug, "in_rational_span": bool(in_span),
            "gate1_innovation_dim": int(aug - base),
            "in_generated_integral_lattice": (
                bool(in_generated_lattice(
                    [list(p) for p in profiles], list(target)))
                if in_span else False)}


def probe_case(case):
    d = case["lifted_degree"]
    b = case["B_lifted"]
    ncols = (d - 1) // 2
    prof_b = signed_profile(d, b)
    odd = odd_matrix(d)
    kernel_dim = ncols - rank(odd, ncols)
    all_dist = distribution_words(d)
    prime_dist = [w for w in all_dist
                  if all(w["p"] % q for q in range(2, w["p"]))]
    sd_profs = sd_lifted_profiles(d)
    surf_profs = [list(p) for p in signature_word_profiles(d, 4)]
    corrected = corrected_standard_generators(d)
    corrected_profs = [g["profile"] for g in corrected]
    prof_2b = list(signed_profile(d, b + b))
    orbit_profs, seen_orbit = [], set()
    for t in units(d):
        word_t = sorted((t * a) % d for a in b)
        pr = tuple(signed_profile(d, word_t))
        if pr not in seen_orbit:
            seen_orbit.add(pr)
            orbit_profs.append(list(pr))
    out = {
        "q": case["q"], "lifted_degree": d, "B_lifted": b,
        "B_length": len(b),
        "B_hodge_tuple": hodge_tuple_check(d, b),
        "odd_kernel_dimension_at_lifted_degree": kernel_dim,
        "profile_B_gate_prime_standard_lane": span_status(
            [w["profile"] for w in prime_dist], prof_b, ncols),
        "profile_B_gate_all_distribution_lane": span_status(
            [w["profile"] for w in all_dist], prof_b, ncols),
        "profile_B_gate_Sd_lifted_lane": span_status(
            sd_profs, prof_b, ncols),
        "profile_B_gate_Sd_plus_surface_lane": span_status(
            [list(p) for p in sd_profs] + surf_profs, prof_b, ncols),
        "CORRECTED_standard_lane_with_p2": span_status(
            corrected_profs, prof_b, ncols),
        "CORRECTED_doubled_profile_2B": span_status(
            corrected_profs, prof_2b, ncols),
        "two_torsion_summary": {
            "B_in_corrected_lattice": bool(in_generated_lattice(
                corrected_profs, list(prof_b))),
            "2B_in_corrected_lattice": bool(in_generated_lattice(
                corrected_profs, prof_2b)),
        },
        "saturation_quotient_corrected_lane": saturation_quotient(
            d, corrected_profs),
        "saturation_quotient_after_adjoining_B_orbit":
            saturation_quotient(d, corrected_profs + orbit_profs),
        "galois_orbit_profile_count": len(orbit_profs),
        "decomposition_witness_for_2B": decomposition_witness(
            corrected, prof_2b),
        "stabilized_carrier_B_star_epsilon": sorted(b + [d // 2]),
        "stabilized_note": (
            "odd tuples are stabilized by adjoining "
            "epsilon_m = (m/2) (MMRV Def. 3.9): B * epsilon is "
            "a length-8 (3,3) character on the Fermat sixfold "
            "of the lifted degree - the genuine geometric "
            "target, not a fivefold middle class as previously "
            "phrased"),
        "lane_note": (
            "Sd lane = prime-standard profiles lifted from all "
            "divisor degrees (adds no rank over the same-degree "
            "lane here); surface lane adds length-4 Hodge word "
            "profiles (algebraic by Lefschetz (1,1) as tuples, "
            "via the tuple extension) and spans the full odd "
            "kernel rationally in all three cases, while Gate 2 "
            "integral membership of B itself fails"),
        "fourfold_threshold": (
            "length 7 > 6: fivefold character, outside this "
            "lab's fourfold carrier geometry (weighted quotient "
            "+ Conte-Murre); a length-6 representative or a "
            "genuinely fivefold construction is required"),
    }
    if case["xi_at_q"] is not None:
        q = case["q"]
        factor = d // q
        lift = [factor * a for a in case["xi_at_q"]]
        diff = tuple(x - y for x, y in zip(
            prof_b, signed_profile(d, lift)))
        out["xi_at_q"] = case["xi_at_q"]
        out["xi_hodge_tuple_at_q"] = hodge_tuple_check(q, case["xi_at_q"])
        out["lift_of_xi"] = lift
        out["difference_B_minus_lift_prime_lane"] = span_status(
            [w["profile"] for w in prime_dist], diff, ncols)
        out["difference_B_minus_lift_all_distribution"] = span_status(
            [w["profile"] for w in all_dist], diff, ncols)
        out["difference_B_minus_lift_Sd_lane"] = span_status(
            sd_profs, diff, ncols)
        out["difference_B_minus_lift_Sd_plus_surface"] = span_status(
            [list(p) for p in sd_profs] + surf_profs, diff, ncols)
    return out


def build_report():
    cases = [probe_case(c) for c in CASES]
    return {
        "schema": "wst-exceptional-degrees-44-51-52-probe/v1",
        "source": ("MMRV arXiv:2609.27301 Tables 2 and 4 "
                   "(representatives only; their generation "
                   "claims are preprint inputs)"),
        "cases": cases,
        "engine_state": (
            "CORRECTED at the eleventh checkpoint: the "
            "odd-only standard lane omitted the p=2 family "
            "(distribution_words enumerates odd p only), so "
            "the earlier Gate-1 obstruction claim was wrong. "
            "With p=2 standards and divisor lifts included, "
            "every B lies in the rational standard span (full "
            "odd-kernel rank 45/34/53), but integrally B is an "
            "exact order-2 class: B notin L_std, 2B in L_std "
            "(explicit verified decomposition witnesses). "
            "Smith saturation quotients: (Z/2)^3 (132), Z/2 "
            "(102), (Z/2)^3 (156); adjoining the full Galois "
            "orbit of B reduces them to (Z/2)^2, trivial, "
            "(Z/2)^2 - at degree 51 the carrier orbit alone "
            "saturates the lattice, making the stabilized "
            "sixfold character (7,19,25,51,60,68,87,91) the "
            "preferred next geometric target. 2B in L_std "
            "does NOT imply B algebraic (doubling is "
            "concatenation, not cycle scaling). Superseded "
            "odd-only lane fields are retained for the "
            "correction record"),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json-out", type=Path)
    args = parser.parse_args()
    report = build_report()
    text = json.dumps(report, indent=2, default=str)
    if args.json_out:
        args.json_out.write_text(text + "\n")
    print(text)


if __name__ == "__main__":
    main()
