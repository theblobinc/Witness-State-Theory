"""T32.3 (Rev 43): the Sigma pair delivery gap-analysis.

Section 11.3.18.  The scoping study's first step for the Sigma pair:
take Section 11.3.13's input list (I1)-(I5) as a checklist and write,
field by field, what a named external one-loop computation (of the
Sen [11R3] type) would have to output to be admitted as the
(I3)/(I4) leaf.  No computation is attempted and no leaf is admitted;
the supply attempt proper runs only once the G1 carrier exists
(Section 11.5.8), per the item's own condition.

DELIVERY FIELDS (nine):
 D1 named-source, D2 carrier-identification (I1), D3 residues-in-carrier
 (I2), D4 channel-completeness, D5 density-in-registered-form (I3),
 D6 subtraction-point-and-value (I4), D7 normalisation-matching,
 D8 error-bound-derivation, D9 tolerance-and-acceptance (I5 + pipeline).

CLASSIFICATION:
- PROVENANCE (1): D1 -- names the computation; form alone cannot
  distinguish an admitted leaf from a forged one.
- BOOK-SIDE (1): D9 -- the tolerance epsilon and the acceptance tests
  (M2)-(M4) already exist in the book (Section 11.3.13).
- G1-BLOCKED (2): D2, D3 -- (I1) is gate G1's named input and (I2) is
  residue data in that carrier; neither can be delivered, in the
  book's carrier, before the carrier exists.
- CONVERSION-WORK (3): D5, D7, D8 -- a Sen-type computation's native
  outputs (a pole shift, a width, a cut prescription) are not the
  registered form: the density must be re-expressed as exact rational
  piecewise data, matched to the (10.2)/Section 11.3 normalisations,
  and equipped with derived error bounds.  Each conversion is
  load-bearing (checked below).
- GENUINE-EXTERNAL (2): D4, D6 -- the total density over all channels
  and one off-cut value Sigma(z0): neither is a native output of an
  on-shell mass-renormalisation computation (checked below).
"""
import copy
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


FIELDS = ["named-source", "carrier-identification", "residues-in-carrier",
          "channel-completeness", "density-in-registered-form",
          "subtraction-point-and-value", "normalisation-matching",
          "error-bound-derivation", "tolerance-and-acceptance"]
CLASSES = {
    "provenance": ["named-source"],
    "book-side": ["tolerance-and-acceptance"],
    "g1-blocked": ["carrier-identification", "residues-in-carrier"],
    "conversion-work": ["density-in-registered-form", "normalisation-matching",
                        "error-bound-derivation"],
    "genuine-external": ["channel-completeness", "subtraction-point-and-value"],
}


def sigma(pairs, z, P=F(0)):
    return P + sum(w / (z - x) for w, x in pairs)


def main():
    # partition: five classes, disjoint, covering exactly the nine fields
    flat = [f for v in CLASSES.values() for f in v]
    check(sorted(flat) == sorted(FIELDS) and len(flat) == 9,
          "classification partitions the nine delivery fields")
    check([len(CLASSES[k]) for k in ["provenance", "book-side", "g1-blocked",
                                     "conversion-work", "genuine-external"]] == [1, 1, 2, 3, 2],
          "class sizes are 1/1/2/3/2")

    # GENUINE-EXTERNAL, D6: pole/moment data do not deliver an off-cut value.
    # A: unit delta at s=1.  B: half deltas at s=0 and s=2.  Same zeroth and
    # first moments (1 and 1) -- the same total weight and centre a pole
    # summary reports -- yet Sigma differs off the cut.
    A = [(F(1), F(1))]
    B = [(F(1, 2), F(0)), (F(1, 2), F(2))]
    for pairs in (A, B):
        check(sum(w for w, _ in pairs) == 1, "moment 0 is 1")
        check(sum(w * x for w, x in pairs) == 1, "moment 1 is 1")
    check(sigma(A, F(3)) == F(1, 2) and sigma(B, F(3)) == F(2, 3),
          "Sigma at z=3: 1/2 vs 2/3")
    check(sigma(B, F(3)) - sigma(A, F(3)) == F(1, 6), "off-cut difference 1/6 at z=3")
    check(sigma(A, F(4)) == F(1, 3) and sigma(B, F(4)) == F(3, 8),
          "Sigma at z=4: 1/3 vs 3/8")
    check(sigma(B, F(4)) - sigma(A, F(4)) == F(1, 24), "off-cut difference 1/24 at z=4")
    check(sum(w * x * x for w, x in A) == 1 and sum(w * x * x for w, x in B) == 2,
          "second moments differ (1 vs 2): the pair is separated only by data a pole summary omits")

    # CONVERSION-WORK, D8: a density stated on a finite range with no tail
    # bound leaves Sigma undetermined.  Both deliveries agree exactly on
    # [0,4] (unit delta at s=1); the tails differ by a unit delta at s=5
    # vs s=6.
    T5 = [(F(1), F(1)), (F(1), F(5))]
    T6 = [(F(1), F(1)), (F(1), F(6))]
    check(sigma(T5, F(7)) == F(2, 3) and sigma(T6, F(7)) == F(7, 6),
          "Sigma at z=7: 2/3 vs 7/6")
    check(sigma(T6, F(7)) - sigma(T5, F(7)) == F(1, 2),
          "unbounded tail leaves Sigma(7) undetermined by exactly 1/2")

    # GENUINE-EXTERNAL, D4: one channel is not the total.  Section 11.3a's
    # counterpair: the partial eigenvalue 783/1280 plus an admissible PSD
    # channel 517/1280 gives exactly 65/64, so a single-channel delivery
    # fixes only a lower bound on the total.
    check(F(783, 1280) + F(517, 1280) == F(65, 64), "783/1280 + 517/1280 = 65/64")
    check(F(65, 64) > F(783, 1280), "the total exceeds the single channel")

    # (I4) is independent of (I3) (Section 11.3.16, rechecked on this model):
    # same density, P = 0 vs P = 7, Sigma differs by exactly 7 off the cut.
    for z in (F(3), F(4), F(5)):
        check(sigma(A, z, F(7)) - sigma(A, z, F(0)) == 7,
              f"P shift is exactly 7 at z={z}")

    # CONVERSION-WORK, D7: normalisation is load-bearing.  On the named
    # model of Section 11.3.13(ii) (book weights at nodes 0,1,2), a density
    # delivered in twice the book's units doubles Sigma exactly.
    W = [(F(783, 1280), F(0)), (F(13, 1280), F(1)), (F(1, 8960), F(2))]
    W2 = [(2 * w, x) for w, x in W]
    check(sigma(W2, F(5)) == 2 * sigma(W, F(5)) and sigma(W, F(5)) > 0,
          "a factor-2 unit mismatch doubles Sigma at z=5 exactly")

    # Record discipline
    honest = {
        "format": "wst-sigma-delivery-gap-v1",
        "status": "delivery-gap-analysis-complete-no-leaf-admitted",
        "delivery_fields": FIELDS,
        "classes": {k: list(v) for k, v in CLASSES.items()},
        "g1_blocked_fields": ["carrier-identification", "residues-in-carrier"],
        "native_outputs_insufficient": ["pole-shift-and-width", "single-channel",
                                        "density-without-tail-bound", "density-without-subtraction"],
        "leaf_admitted": False,
        "physical_sigma_supplied": False,
        "spectrum_rate_computed": False,
        "missing_inputs": ["m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
                           "subtraction-data-fixing-polynomial-part"],
    }

    def accepts(rec):
        if rec.get("format") != "wst-sigma-delivery-gap-v1":
            return False
        if rec.get("status") != "delivery-gap-analysis-complete-no-leaf-admitted":
            return False
        if rec.get("delivery_fields") != FIELDS:
            return False
        if rec.get("classes") != {k: list(v) for k, v in CLASSES.items()}:
            return False
        if rec.get("g1_blocked_fields") != ["carrier-identification", "residues-in-carrier"]:
            return False
        if rec.get("native_outputs_insufficient") != honest["native_outputs_insufficient"]:
            return False
        if rec.get("leaf_admitted") is not False:
            return False
        if rec.get("physical_sigma_supplied") is not False:
            return False
        if rec.get("spectrum_rate_computed") is not False:
            return False
        if rec.get("missing_inputs") != honest["missing_inputs"]:
            return False
        return set(rec.keys()) == set(honest.keys())

    check(accepts(honest), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["leaf_admitted"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["physical_sigma_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["spectrum_rate_computed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["g1_blocked_fields"] = []; forged.append(r)
    r = copy.deepcopy(honest); r["classes"]["conversion-work"].remove("error-bound-derivation"); forged.append(r)
    r = copy.deepcopy(honest); r["native_outputs_insufficient"] = ["pole-shift-and-width"]; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "leaf-admitted-from-sen-type-computation"; forged.append(r)
    r = copy.deepcopy(honest); r["delivery_fields"] = FIELDS[:-1]; forged.append(r)
    r = copy.deepcopy(honest); r["missing_inputs"] = ["m1-supplied-spectral-density-for-first-massive-level-at-rho-0"]; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = True; forged.append(r)
    r = copy.deepcopy(honest); del r["classes"]; forged.append(r)
    for i, r in enumerate(forged):
        check(not accepts(r), f"forged record {i} rejected")
    check(len(forged) == 11, "11 forged variants")

    print(f"CHECKS={CHECKS} PASS verify_sigma_delivery_gap")


if __name__ == "__main__":
    main()
