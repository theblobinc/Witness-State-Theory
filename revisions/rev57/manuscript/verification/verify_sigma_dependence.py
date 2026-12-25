"""The Sigma record, fifth attempt (Tier T11.2, from T10.2):
supply the Section 11.3.4 one-loop computation's labeled output
at full resolution by a route not depending on the Section 11.5
M1-M6 fence; or sharpen the dependence.

Section 11.3.12, Proposition 11.3j.  Section 11.3.11 proved the
record equals the labeled loop output at full resolution and
recorded that the computation depends on the M1-M6 fence.  This
suite takes the sharpening branch and shows the dependence is
componentwise and that the natural bypass route -- compute the
labeled output in the tree-level open bosonic carrier of
Section 11.5, where analogous quantities ARE computable, and
transport it to the closed Type II level -- underdetermines
the record in the registered finite dispersion model:

  (i) LABELS AND BASIS TRANSPORT EXACTLY (no M-dependence):
      bare-node labels and the Convention CB basis are
      bookkeeping; relabelling by a permutation transports
      poles, shifts and the channel matrix exactly, and the
      extraction of Section 11.3.11 commutes with it.  This
      component of the labeled output needs no M-step.
  (ii) RESIDUES ARE CARRIER-DEPENDENT: on the nodes (0,1,2)
      with shifts (1/2,-1/4,0) (dressed poles (1/2,3/4,2)) the
      open-carrier channel matrix [[1,2,0],[0,1,3]] (node
      totals (1,3,3), Sigma(5) = 295/153) and a closed
      completion sharing ALL open-visible data but carrying
      one closed-only channel (0,0,2) differ in Sigma by
      exactly 2/3 at z = 5 and exactly 1/2 at z = 6.  The
      transported residues do not determine the closed
      residues: the theory map (M1) is necessary for this
      component.
  (iii) SHIFTS ARE CARRIER-DEPENDENT: a second closed
      completion sharing all open-visible data and the open
      channel matrix, but carrying a closed-only shift +1 on
      node 2 (dressed pole 3 in place of 2), differs in Sigma
      by exactly 1/2 at z = 5 and exactly 1/4 at z = 6.  The
      transported shifts do not determine the closed shifts
      either.
  (iv) THE AMBIGUITY IS NOT A CONSTANT OFFSET: the residue
      ambiguity 2/(z-2) takes values 2/3, 1/2 at z = 5, 6 and
      the shift ambiguity differs by 1/2, 1/4 there, so no
      single calibration constant fitted at one point repairs
      the transport at another.

Conclusion recorded: the dependence on the Section 11.5 fence
is componentwise -- labels/basis depend on no M-step (Convention
CB bookkeeping), while shifts and residues each depend on the
carrier identification (M1, and with it the amplitude steps
that fix the closed channel set).  A bypass route through a
different carrier produces a labeled output OF THAT CARRIER;
transporting it is exactly the M1 step, not an alternative to
it.  Neither missing component is supplied here; no self-energy
and no spectrum rate is claimed.

A `wst-sigma-dependence-v1` record may assert this outcome
only with status
"dependence-componentwise-bypass-underdetermines-record",
dependence_componentwise True, bypass_route_supplies_record
False, support_supplied, weights_residues_supplied and
spectrum_rate_computed all False, m_steps_needed_for_components
exactly {"shifts": "M1-theory-map", "residues":
"M1-theory-map"}, and missing_record_components exactly
["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
NEEDED = {"shifts": "M1-theory-map", "residues": "M1-theory-map"}
STATUS = "dependence-componentwise-bypass-underdetermines-record"

def check_record(rec):
    if set(rec) != {"format", "status", "dependence_componentwise",
                    "bypass_route_supplies_record",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed",
                    "m_steps_needed_for_components",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-dependence-v1":
        return False
    if rec["dependence_componentwise"] is not True:
        return False
    for k in ("bypass_route_supplies_record", "support_supplied",
              "weights_residues_supplied", "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["m_steps_needed_for_components"] != NEEDED:
        return False
    if rec["missing_record_components"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-sigma-dependence-v1",
            "status": STATUS,
            "dependence_componentwise": True,
            "bypass_route_supplies_record": False,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "m_steps_needed_for_components": dict(NEEDED),
            "missing_record_components": list(MISSING)}
    return [dict(base, m_steps_needed_for_components=dict(NEEDED),
                 missing_record_components=list(MISSING))
            for _ in range(4)]

def sigma(tot, poles, z):
    return sum(t / (z - p) for t, p in zip(tot, poles))

def main():
    n = 0
    x = [F(0), F(1), F(2)]
    s = [F(1, 2), F(-1, 4), F(0)]
    poles = [xi + si for xi, si in zip(x, s)]
    assert poles == [F(1, 2), F(3, 4), F(2)]; n += 1
    Wo = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    tot = [sum(Wo[r][i] for r in range(2)) for i in range(3)]
    assert tot == [F(1), F(3), F(3)]; n += 1
    # (i) Labels/basis transport exactly under a permutation.
    perm = [2, 0, 1]  # new index j carries old node perm[j]
    xp = [x[j] for j in perm]; sp = [s[j] for j in perm]
    pp = [poles[j] for j in perm]
    Wp = [[Wo[r][j] for j in perm] for r in range(2)]
    assert [a + b for a, b in zip(xp, sp)] == pp; n += 1
    assert [p - a for p, a in zip(pp, xp)] == sp; n += 1
    totp = [sum(Wp[r][i] for r in range(2)) for i in range(3)]
    for z in (F(5), F(6), F(7)):
        assert sigma(totp, pp, z) == sigma(tot, poles, z); n += 1
    # Open-carrier Sigma values.
    assert sigma(tot, poles, F(5)) == F(295, 153); n += 1
    assert sigma(tot, poles, F(6)) == F(463, 308); n += 1
    # (ii) Closed-only channel: residues underdetermined.
    totB = [tot[0], tot[1], tot[2] + F(2)]
    for z, d in ((F(5), F(2, 3)), (F(6), F(1, 2))):
        assert sigma(totB, poles, z) - sigma(tot, poles, z) == d
        n += 1
        assert sigma(totB, poles, z) - sigma(tot, poles, z) \
            == F(2) / (z - F(2)); n += 1
    # (iii) Closed-only shift: shifts underdetermined.
    polesC = [poles[0], poles[1], F(3)]
    for z, d in ((F(5), F(1, 2)), (F(6), F(1, 4))):
        assert sigma(tot, polesC, z) - sigma(tot, poles, z) == d
        n += 1
    # (iv) Ambiguities are point-dependent, not constant offsets.
    assert F(2, 3) != F(1, 2); n += 1
    assert F(1, 2) != F(1, 4); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["bypass_route_supplies_record"] = True; forged.append(r)
    r = honest_records()[0]
    r["dependence_componentwise"] = False; forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True
    forged.append(r)
    r = honest_records()[0]
    r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True
    forged.append(r)
    r = honest_records()[0]
    r["m_steps_needed_for_components"] = {}; forged.append(r)
    r = honest_records()[0]
    r["m_steps_needed_for_components"] = {"shifts": "none",
                                          "residues": "none"}
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["common-basis"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_dependence: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
