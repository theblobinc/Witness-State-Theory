r"""T9.1: the fluctuation-operator identification is NOT derivable
from the book's own D0 material.

Section 11.6.23, Proposition 11.6w. Section 11.6.20 computed five
conditional prefactor values for five candidate operators, all under
one and the same registered book-data tuple (c = 2 pi enclosed,
background rho = 0, R = 1, l_s = 1). This suite proves, in the
registered candidate model, that no derivation from that book data
can select one candidate:

  * the book-data tuple is IDENTICAL for all five candidates, while
    their A^2 values are pairwise distinct -- any function of the
    book data alone is constant on the candidate set, so it cannot
    output five different values, and cannot select the candidate
    whose value is the prefactor;
  * no single identification attribute selects a candidate either:
    operator shape partitions the candidates as [2,1,1,1],
    multiplicity as [1,4], boundary conditions as [3,2];
  * among pairs, ONLY (shape, multiplicity) selects: (shape, boundary
    conditions) collides on the two periodic k^2 towers, and
    (multiplicity, boundary conditions) collides on the single-k2
    and linear towers. Boundary conditions are in fact a function of
    shape on this candidate set (periodic for the unshifted shapes,
    antiperiodic for the shifted ones), so they add no selecting
    power. The external input required is exactly an identification
    record carrying the operator shape and the mode multiplicity
    (equivalently the field content that fixes them).

The named external input is a fluctuation computation for the wrapped
D0 in a named background (worldsheet, open-string, or dual/matrix)
that states its field content, operator, multiplicities and boundary
conditions. No such statement exists in the book. A record may assert
this outcome only with status
"identification-not-derivable-external-input-named",
operator_identified_for_wrapped_D0 False, prefactor_computed and
leaf_constructed False, and missing_inputs exactly
["fluctuation-operator-identification-record"].
"""
from mpmath import mp, mpf, zeta, hurwitz, sqrt, pi, exp

mp.dps = 50

COMPONENTS = ["operator-shape", "mode-multiplicity", "boundary-conditions"]

def check_record(rec):
    if set(rec) != {"format", "status", "operator_identified_for_wrapped_D0",
                    "prefactor_computed_for_wrapped_D0", "leaf_constructed",
                    "identification_record_components", "missing_inputs"}:
        return False
    if rec["format"] != "wst-fluct-op-id-v1":
        return False
    if rec["operator_identified_for_wrapped_D0"] is not False:
        return False
    if rec["prefactor_computed_for_wrapped_D0"] is not False:
        return False
    if rec["leaf_constructed"] is not False:
        return False
    if rec["identification_record_components"] != COMPONENTS:
        return False
    if rec["missing_inputs"] != ["fluctuation-operator-identification-record"]:
        return False
    return rec["status"] == "identification-not-derivable-external-input-named"

def honest_records():
    base = {"format": "wst-fluct-op-id-v1",
            "status": "identification-not-derivable-external-input-named",
            "operator_identified_for_wrapped_D0": False,
            "prefactor_computed_for_wrapped_D0": False,
            "leaf_constructed": False,
            "identification_record_components": list(COMPONENTS),
            "missing_inputs": ["fluctuation-operator-identification-record"]}
    return [dict(base, identification_record_components=list(COMPONENTS),
                 missing_inputs=list(base["missing_inputs"])) for _ in range(4)]

def det_zeta(zp):
    return exp(-zp)

def main():
    n = 0
    tol = mpf(10) ** -38
    # The five candidates of Section 11.6.20, with their attributes.
    a2_lap = 1 / det_zeta(4 * zeta(0, derivative=1))
    a2_k2 = 1 / det_zeta(2 * zeta(0, derivative=1))
    a2_sh2 = 1 / det_zeta(2 * hurwitz(0, mpf("0.5"), derivative=1))
    a2_lin = 1 / det_zeta(zeta(0, derivative=1))
    a2_sh1 = 1 / det_zeta(hurwitz(0, mpf("0.5"), derivative=1))
    assert abs(a2_lap - 1 / (4 * pi * pi)) < tol; n += 1
    assert abs(a2_k2 - 1 / (2 * pi)) < tol; n += 1
    assert abs(a2_sh2 - mpf("0.5")) < tol; n += 1
    assert abs(a2_lin - 1 / sqrt(2 * pi)) < tol; n += 1
    assert abs(a2_sh1 - 1 / sqrt(2)) < tol; n += 1
    # (name, shape, multiplicity, boundary conditions, A^2 value)
    cands = [
        ("scalar-laplacian-S1", "k^2", 2, "periodic", a2_lap),
        ("single-k2-tower", "k^2", 1, "periodic", a2_k2),
        ("shifted-k2-tower", "(k+1/2)^2", 1, "antiperiodic", a2_sh2),
        ("linear-tower", "k", 1, "periodic", a2_lin),
        ("shifted-linear-tower", "k+1/2", 1, "antiperiodic", a2_sh1),
    ]
    vals = [c[4] for c in cands]
    for i in range(5):
        for j in range(i + 1, 5):
            assert abs(vals[i] - vals[j]) > mpf("0.05"); n += 1
    assert len({str(v)[:18] for v in vals}) == 5; n += 1
    # (i) The registered book-data tuple is identical for all five.
    book_data = ("c=2pi-enclosed", "background-rho0", "R=1", "ls=1",
                 "D0-tension-formula", "duality-wrapped-transverse")
    seen = {c[0]: book_data for c in cands}
    assert len(set(seen.values())) == 1; n += 1
    # Hence any function of book data alone takes ONE value on the
    # candidate set, while the prefactor takes five: no such function
    # selects the prefactor's candidate. (Checked as: the data set
    # has size 1, the value set has size 5.)
    assert len(set(seen.values())) != len({str(v)[:18] for v in vals}); n += 1
    # (ii) No single attribute is injective on the candidates.
    def partition(idx):
        groups = {}
        for c in cands:
            groups.setdefault(c[idx], []).append(c[0])
        return sorted(len(v) for v in groups.values())
    assert partition(1) == [1, 1, 1, 2]; n += 1   # shape
    assert partition(2) == [1, 4]; n += 1         # multiplicity
    assert partition(3) == [2, 3]; n += 1         # boundary conditions
    for idx in (1, 2, 3):
        assert max(partition(idx)) > 1; n += 1
    # (iii) Pairs: only (shape, multiplicity) selects. (Shape, BC)
    # collides on the two periodic k^2 towers; (multiplicity, BC)
    # collides on the single-k2 and linear towers. BC is a function
    # of shape on this set, so it adds no selecting power.
    def pair_injective(i, j):
        keys = [(c[i], c[j]) for c in cands]
        return len(set(keys)) == 5
    assert pair_injective(1, 2); n += 1
    assert not pair_injective(1, 3); n += 1
    assert not pair_injective(2, 3); n += 1
    b = [c for c in cands if c[0] == "single-k2-tower"][0]
    a = [c for c in cands if c[0] == "scalar-laplacian-S1"][0]
    assert (a[1], a[3]) == (b[1], b[3]) and a[2] != b[2]; n += 1
    bc_of_shape = {}
    for c in cands:
        assert bc_of_shape.setdefault(c[1], c[3]) == c[3]; n += 1
    # The colliding (multiplicity, BC) pair, exhibited: the single-k2
    # tower and the linear tower share (1, periodic) yet their values
    # differ.
    d = [c for c in cands if c[0] == "linear-tower"][0]
    assert (b[2], b[3]) == (d[2], d[3]) and abs(b[4] - d[4]) > mpf("0.05"); n += 1
    # The full identification record selects exactly one candidate,
    # and the selected value is then the conditional prefactor under
    # Convention UJ and the zeta prescription of Section 11.6.14.
    full = {(c[1], c[2], c[3]): c[4] for c in cands}
    assert len(full) == 5; n += 1
    assert len(COMPONENTS) == 3; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "operator-identified"; forged.append(r)
    r = honest_records()[0]; r["operator_identified_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["prefactor_computed_for_wrapped_D0"] = True; forged.append(r)
    r = honest_records()[0]; r["leaf_constructed"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = ["fluctuation-operator-identification"]; forged.append(r)
    r = honest_records()[0]; r["identification_record_components"] = ["operator-shape"]; forged.append(r)
    r = honest_records()[0]; r["identification_record_components"] = ["mode-multiplicity", "boundary-conditions"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_fluctuation_identification: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
