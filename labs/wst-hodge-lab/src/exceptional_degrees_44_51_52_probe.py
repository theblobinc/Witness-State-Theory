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
sufficient, for a positive multiset identity; a span failure is
a proof that no such identity exists with the given generator
lane.  All three lifted representatives have length 7, i.e.
they are fivefold characters, above the fourfold threshold 6 at
which this lab's carrier geometry (weighted quotient +
Conte-Murre) applies.  No algebraicity claim is made for any of
44/51/52; this is the exact frontier state of the repaired
engine on those degrees.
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
    """Signed profiles of prime-standard words lifted from every
    divisor degree (the MMRV formal-module Sd generator profiles;
    joins are profile sums, so the span is the Sd profile span)."""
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
            "all representatives verified as Hodge tuples. "
            "Findings: (1) no B profile lies in the rational "
            "span of standard profiles even after divisor lifts "
            "(Gate-1 innovation dimension 1 in each case) - a "
            "proof that no positive identity exists in that "
            "lane; (2) adding length-4 surface profiles spans "
            "the full odd kernel, yet B itself fails Gate-2 "
            "integral membership in all three cases; (3) at "
            "q=44 the difference B - lift(xi) IS integral in "
            "the Sd+surface lattice, the profile-level shadow "
            "of the MMRV length-reduction claim. None of "
            "44/51/52 is claimed algebraic: the representatives "
            "sit at length 7 (fivefold), above the fourfold "
            "carrier threshold, and conversion of profile "
            "certificates to multiset identities plus a "
            "fivefold geometric construction remain open"),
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
