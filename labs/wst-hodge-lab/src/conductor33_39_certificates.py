#!/usr/bin/env python3
"""Degree-33 and degree-39 geometric certificates (Li, paper 104).

Source: Hongmin Li, "Residual Characters of Odd-Degree Fermat
Fourfolds", rStation paper 104 v8 (markdown sha256 29a340e05276...),
Sections 2.3 and 3.1-3.2.  Unrefereed research report; the degree-33
identity is also [8, Theorem 1.4] there (Jumagulov) and degree 39
[8, Theorem 1.2].

Degree 33 certificate:
  w33 = (1,4,16,22,25,31) at 33, a = 2*w33 at 66;
  surface tuples Q, beta, gamma at 66 (age 2, Lefschetz (1,1));
  SK contraction of beta,gamma at distinguished entries 33+33
  gives S; multiset identity a + (1,65,25,41) = Q + S with the
  padding two inverse pairs; inverse-pair cancellation
  (Aoki 1987 Theorem 1-4(ii), Shioda-Ran) gives a; finite-map
  descent along coordinate squaring F^4_66 -> F^4_33 (degree 32)
  gives w33.

Degree 39 certificates (both residual sextuples):
  splits into curve triples with total age 3 at every unit, so
  the tensor orbit on (Fermat curve)^2 is of type (1,1),
  algebraic by Lefschetz (1,1); the exceptional-term join
  J_{1,1} (Li Lemma 2.3) concatenates to the sextuple.

This module verifies every finite/arithmetic item and the lattice
roles (w33 and the first w39 are the order-two missing classes;
the second w39 has lambda=0 and lies in the standard lattice).
Geometric operations are recorded with their rule dependencies:
Lefschetz (1,1) [standard], WST-SHIODA-KATSURA-TRACE-1 for the
surface contraction, Aoki Thm 1-4(ii) inverse-pair cancellation
(our WST-JOIN-DEL-1 repair track), Li Lemma 2.3 split join for
concatenation.  No algebraicity is claimed beyond those rules.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json
from collections import Counter
from fractions import Fraction
from math import gcd

from conductor_saturation_census import profiles_of
from exceptional_degrees_44_51_52_probe import (
    CASES, corrected_standard_generators, saturation_quotient)
from fermat_stickelberger_certificates import (
    in_generated_lattice, is_hodge_word, signed_profile)

W33 = (1, 4, 16, 22, 25, 31)
W39A = (1, 7, 16, 22, 34, 37)
W39B = (1, 14, 16, 22, 29, 35)
R33 = (2, 5, 8, 11, 23, 26, 27, 30)
R39 = (2, 3, 5, 12, 29, 32, 35, 38)


def _units(m):
    return [e for e in range(1, m) if gcd(e, m) == 1]


def _age(m, e, tup):
    return Fraction(sum((e * a) % m for a in tup), m)


def _ages_all(m, tup, expected):
    return all(_age(m, e, tup) == expected for e in _units(m))


def _lattice_status(degree, word):
    gens = profiles_of(degree)
    prof = list(signed_profile(degree, list(word)))
    return {
        "is_hodge_word": bool(is_hodge_word(degree, list(word))),
        "in_corrected_lattice": bool(
            in_generated_lattice(gens, prof)),
        "double_in_corrected_lattice": bool(
            in_generated_lattice(gens, [2 * x for x in prof])),
    }


def degree33_certificate() -> dict:
    a = tuple(sorted(2 * x for x in W33))
    Q = (1, 25, 44, 62)
    beta = (2, 32, 33, 65)
    gamma = (8, 33, 41, 50)
    S = tuple(sorted(
        tuple(x for x in beta if x != 33)
        + tuple(x for x in gamma if x != 33)))
    padding = (1, 65, 25, 41)
    gens33 = profiles_of(33)
    prof_w = list(signed_profile(33, list(W33)))
    prof_r = list(signed_profile(33, list(R33)))
    diff = [x - y for x, y in zip(prof_w, prof_r)]
    return {
        "w33": list(W33),
        "lift_a_at_66": list(a),
        "surface_tuples_age_two": {
            "Q": _ages_all(66, Q, Fraction(2)),
            "beta": _ages_all(66, beta, Fraction(2)),
            "gamma": _ages_all(66, gamma, Fraction(2))},
        "fourfold_tuples_age_three": {
            "a": _ages_all(66, a, Fraction(3)),
            "S": _ages_all(66, S, Fraction(3))},
        "S_from_contraction": list(S),
        "distinguished_entries": [33, 33],
        "distinguished_sum_mod_66": (33 + 33) % 66,
        "multiset_identity":
            Counter(a + padding) == Counter(Q + S),
        "padding_is_two_inverse_pairs":
            padding[0] + padding[1] == 66
            and padding[2] + padding[3] == 66,
        "descent": {"map": "coordinate squaring F^4_66 -> F^4_33",
                    "degree": 2 ** 5,
                    "pullback_of_w33_is_a":
                        a == tuple(sorted(2 * x for x in W33))},
        "lattice_status_w33_at_33": _lattice_status(33, W33),
        "same_missing_class_as_R33":
            bool(in_generated_lattice(gens33, diff)),
        "geometric_rule_chain": [
            "Lefschetz (1,1) on F^2_66 for Q,beta,gamma [standard]",
            "WST-SHIODA-KATSURA-TRACE-1 contraction beta,gamma -> S",
            "exceptional-term joins for the multiset identity sides",
            "inverse-pair cancellation: Aoki 1987 Thm 1-4(ii) "
            "(WST-JOIN-DEL-1 dependency)",
            "finite-map descent p_*p^* = 32 (paper-proof pattern, "
            "cf. degree-35 Priority D)"],
    }


def degree39_certificate(word, split) -> dict:
    t1, t2 = split
    ages = [(_age(39, e, t1), _age(39, e, t2)) for e in _units(39)]
    return {
        "word": list(word),
        "split": [list(t1), list(t2)],
        "triple_sums_mod39": [sum(t1) % 39, sum(t2) % 39],
        "concatenation_equals_word":
            tuple(sorted(t1 + t2)) == tuple(sorted(word)),
        "total_age_three_all_units":
            all(x + y == 3 for x, y in ages),
        "each_age_in_one_two":
            all(x in (Fraction(1), Fraction(2)) for x, _ in ages)
            and all(y in (Fraction(1), Fraction(2)) for _, y in ages),
        "age_pair_counts": dict(Counter(
            f"{x}+{y}" for x, y in ages)),
        "tensor_orbit_type": "(1,1) on (Fermat curve)^2",
        "lattice_status_at_39": _lattice_status(39, word),
        "geometric_rule_chain": [
            "curve character lines on F^1_39 [Shioda eigenspaces]",
            "Lefschetz (1,1) for the (1,1) tensor orbit on C x C",
            "exceptional-term join J_{1,1} (Li Lemma 2.3)"],
    }


def saturation_with_geometric_reps() -> dict:
    by_q = {c["q"]: c for c in CASES}
    plans = {
        132: [("B44", list(signed_profile(
            132, by_q[44]["B_lifted"]))),
            ("lift_R12", list(signed_profile(
                132, [11 * x for x in (3, 4, 6, 11)]))),
            ("lift_w33", list(signed_profile(
                132, [4 * x for x in W33])))],
        156: [("B52", list(signed_profile(
            156, by_q[52]["B_lifted"]))),
            ("lift_R12", list(signed_profile(
                156, [13 * x for x in (3, 4, 6, 11)]))),
            ("lift_w39", list(signed_profile(
                156, [4 * x for x in W39A])))],
    }
    out = {}
    for degree, extras in plans.items():
        base = [g["profile"]
                for g in corrected_standard_generators(degree)]
        chain = [{"adjoined": [],
                  "index": saturation_quotient(degree, base)
                  ["lattice_index"]}]
        cur, names = list(base), []
        for name, prof in extras:
            cur = cur + [prof]
            names.append(name)
            chain.append({
                "adjoined": list(names),
                "index": saturation_quotient(degree, cur)
                ["lattice_index"]})
        out[str(degree)] = chain
    return out


def build_report() -> dict:
    return {
        "schema": "wst-hodge-conductor33-39-certificates/v1",
        "source": "Li, rStation paper 104 v8, Secs 2.3, 3.1-3.2",
        "degree33": degree33_certificate(),
        "degree39_first": degree39_certificate(
            W39A, ((1, 16, 22), (7, 34, 37))),
        "degree39_second": degree39_certificate(
            W39B, ((1, 16, 22), (14, 29, 35))),
        "saturation_chains_with_geometric_reps":
            saturation_with_geometric_reps(),
        "geometric_algebraicity_claimed": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))
