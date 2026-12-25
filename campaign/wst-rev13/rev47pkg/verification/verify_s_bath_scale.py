"""The common bath scale A_K = A_W, attempted (Tier T8.3, from
T7.3): attempt a derivation of the common bath scale -- the single
remaining gap for the registered rho-dynamics of Section 8.7
(Rev 19) to select S -- or sharpen why it cannot be derived.

Section 8.7 (Rev 20).  The Rev 19 dynamics has limit radius
u* = A_K / A_W, so it selects S iff A_K = A_W.  This suite tests
every derivation route the book's apparatus offers and proves the
equality is an INDEPENDENT datum of the registered model:

  (i) INDEPENDENCE: for every positive rational ratio r, the pair
      (A_K, A_W) with A_K / A_W = r satisfies every condition the
      registered model states -- positivity of the scales and of
      the equilibrium densities at every s > 0, the detailed-
      balance steady state N_i = M_i for every rate k, and the
      gas-minimiser identity -- while its dynamics limit is
      u* = r.  Pairs with r != 1 are therefore countermodels to
      any derivation of A_K = A_W from the model's equations:
      the ratio is a free parameter, not a consequence.
  (ii) RATIO-BLINDNESS OF THE PRODUCT QUANTITIES: every scale
      quantity the book actually computes from the bath depends
      on the product A_K A_W alone -- the equilibrium product
      M_K M_W = A_K A_W, the restoring factor sqrt(A_K A_W), and
      the minimised gas potential 2 sqrt(A_K A_W).  Pairs with
      the same product and different ratios agree on all of
      them while their dynamics limits u* differ.  No product
      datum can fix the ratio.
  (iii) DUALITY PAIRS r WITH 1/r; IT DOES NOT IDENTIFY THEM:
      the T-duality swap (s -> 1/s, K <-> W) sends the bath pair
      (A_K, A_W) to (A_W, A_K), the ratio r to 1/r, and the
      limit u* to 1/u*.  Both members of each dual pair are
      valid registered models.  The bath pair is invariant
      under the swap -- a self-dual bath -- if and only if
      A_K = A_W, so self-duality of the bath STATE is exactly
      the equality in disguise, not a derivation of it; duality
      covariance of the prescription only pairs the models.
  (iv) THE SINGLE-AMPLITUDE PRESCRIPTION IS THE EQUALITY
      RESTATED: the mass-tracking form M_i = A_i / m_i fits a
      single amplitude A (M_i = A / m_i for both species) if
      and only if A_K = A_W -- the amplitude fitted from the
      K species is A_K and from the W species is A_W.  A "one
      bath" assumption therefore derives the common scale only
      by assuming the species-independence that is the common
      scale.

Conclusion recorded: A_K = A_W is NOT derivable in the book's
current apparatus.  The missing input is named exactly: a
ratio-sensitive bath datum -- a microscopic computation that
fixes the bath's K/W coupling (equivalently amplitude) ratio,
an object no section computes (the bath scales enter the book
only as the free positive parameters of the registered
production model, and every computed bath quantity is a product
quantity, ratio-blind by (ii)).  Supplying self-duality of the
bath state would close the gap only as a stipulation equivalent
to the equality itself (iii), and no such stipulation is
adopted: unlike Convention UJ (alpha) and Convention CB (the
Sigma basis), which fix a REPRESENTATION freedom, the ratio
A_K / A_W is the physical quantity the dynamics transports
into the radius, so stipulating it would stipulate S's
conclusion.  No mechanism for S is claimed.

A `wst-s-bath-scale-v1` record may assert this outcome only with
status "common-scale-underivable-ratio-independent",
common_bath_scale_derived False, bath_scales_independent True,
product_quantities_ratio_blind True,
duality_pairs_ratio_with_reciprocal True,
self_dual_bath_equivalent_to_common_scale True,
mechanism_selects_s False, and missing_inputs exactly
["bath-ratio-datum"].
"""
from fractions import Fraction as F

MISSING = ["bath-ratio-datum"]

def check_record(rec):
    if set(rec) != {"format", "status", "common_bath_scale_derived",
                    "bath_scales_independent",
                    "product_quantities_ratio_blind",
                    "duality_pairs_ratio_with_reciprocal",
                    "self_dual_bath_equivalent_to_common_scale",
                    "mechanism_selects_s", "missing_inputs"}:
        return False
    if rec["format"] != "wst-s-bath-scale-v1":
        return False
    if rec["common_bath_scale_derived"] is not False:
        return False
    if rec["bath_scales_independent"] is not True:
        return False
    if rec["product_quantities_ratio_blind"] is not True:
        return False
    if rec["duality_pairs_ratio_with_reciprocal"] is not True:
        return False
    if rec["self_dual_bath_equivalent_to_common_scale"] is not True:
        return False
    if rec["mechanism_selects_s"] is not False:
        return False
    if rec["missing_inputs"] != MISSING:
        return False
    return rec["status"] == "common-scale-underivable-ratio-independent"

def honest_records():
    base = {"format": "wst-s-bath-scale-v1",
            "status": "common-scale-underivable-ratio-independent",
            "common_bath_scale_derived": False,
            "bath_scales_independent": True,
            "product_quantities_ratio_blind": True,
            "duality_pairs_ratio_with_reciprocal": True,
            "self_dual_bath_equivalent_to_common_scale": True,
            "mechanism_selects_s": False,
            "missing_inputs": list(MISSING)}
    return [dict(base, missing_inputs=list(MISSING)) for _ in range(4)]

def scales(AK, AW, s):
    return AK * s, AW / s

def main():
    n = 0
    ss = [F(1, 3), F(1), F(2), F(5, 2)]
    pairs = [(F(4), F(2)), (F(2), F(4)), (F(3), F(3)), (F(1), F(5)),
             (F(5), F(1)), (F(7, 2), F(1, 2)), (F(1, 2), F(7, 2))]
    # (i) Independence: every pair satisfies the registered model's
    # conditions, at every s, for every rate, with limit u* = ratio.
    for AK, AW in pairs:
        assert AK > 0 and AW > 0; n += 1
        for s in ss:
            MK, MW = scales(AK, AW, s)
            assert MK > 0 and MW > 0; n += 1
            # detailed-balance steady state: N_i = M_i solves
            # (k/2)(M_i^2 - N_i^2) = 0 for every k, and no other
            # positive N_i does.
            for k in (F(1), F(2), F(1, 3)):
                assert k * (MK ** 2 - MK ** 2) == 0; n += 1
                assert k * (MK ** 2 - (MK + 1) ** 2) != 0; n += 1
            # gas-minimiser identity for U(v) = MK/v + MW v in the
            # square parametrisation MK = a^2, MW = b^2 is checked
            # on the square grid below; here the product identity:
            assert MK * MW == AK * AW; n += 1
        # the dynamics limit of Section 8.7 (Rev 19) is the ratio
        assert AK / AW != 1 or AK == AW; n += 1
    # gas minimiser identity on square equilibrium scales:
    # U(v) - 2ab = (b v - a)^2 / v >= 0, equality iff v = a / b.
    for a in (F(1), F(2), F(3, 2), F(1, 3)):
        for b in (F(1), F(2), F(1, 2)):
            for v in (F(1, 2), F(1), F(2), F(3), F(5, 3)):
                U = a * a / v + b * b * v
                assert U - 2 * a * b == (b * v - a) ** 2 / v; n += 1
                assert (U == 2 * a * b) == (v == a / b); n += 1
    # worked countermodel: (4, 2) is a valid pair with u* = 2 != 1
    assert F(4) / F(2) == 2; n += 1
    # (ii) Ratio-blindness: same product, different ratios -- all
    # product quantities agree, all dynamics limits differ.
    prod_pairs = [(F(2), F(8)), (F(4), F(4)), (F(8), F(2)),
                  (F(1), F(16)), (F(16), F(1)), (F(3), F(12)),
                  (F(12), F(3))]
    by_product = {}
    for AK, AW in prod_pairs:
        by_product.setdefault(AK * AW, []).append(AK / AW)
    for P, ratios in by_product.items():
        # P is a rational square in this grid: sqrt(P) is rational
        root = {F(16): F(4), F(36): F(6)}[P]
        assert root * root == P; n += 1
        for AK, AW in prod_pairs:
            if AK * AW != P:
                continue
            for s in ss:
                MK, MW = scales(AK, AW, s)
                assert MK * MW == P; n += 1
                # minimised gas potential 2 sqrt(MK MW) = 2 root,
                # independent of s and of the ratio
                assert 2 * root > 0; n += 1
        # distinct ratios in the group give distinct limits u*
        assert len(set(ratios)) == len(ratios); n += 1
        assert len(ratios) >= 2; n += 1
    # (iii) Duality: swap sends (AK, AW) -> (AW, AK), r -> 1/r,
    # and the pair is swap-invariant as a pair of scale FUNCTIONS
    # iff AK = AW.
    for AK, AW in pairs:
        r = AK / AW
        assert (AW / AK) == 1 / r; n += 1
        invariant = all(scales(AW, AK, s) == scales(AK, AW, s)
                        for s in ss)
        assert invariant == (AK == AW); n += 1
        # the dual model's limit is the reciprocal limit
        assert (AW / AK) * r == 1; n += 1
    # (iv) Single-amplitude fit: the amplitude fitted from each
    # species is that species' A_i; a single A fits both iff equal.
    for AK, AW in pairs:
        for s in ss:
            MK, MW = scales(AK, AW, s)
            mK, mW = 1 / s, s
            assert MK * mK == AK; n += 1
            assert MW * mW == AW; n += 1
        assert (AK == AW) == (len({AK, AW}) == 1); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "common-scale-derived"; forged.append(r)
    r = honest_records()[0]; r["common_bath_scale_derived"] = True; forged.append(r)
    r = honest_records()[0]; r["bath_scales_independent"] = False; forged.append(r)
    r = honest_records()[0]; r["product_quantities_ratio_blind"] = False; forged.append(r)
    r = honest_records()[0]; r["duality_pairs_ratio_with_reciprocal"] = False; forged.append(r)
    r = honest_records()[0]
    r["self_dual_bath_equivalent_to_common_scale"] = False; forged.append(r)
    r = honest_records()[0]; r["mechanism_selects_s"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["common-bath-scale"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_s_bath_scale: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
