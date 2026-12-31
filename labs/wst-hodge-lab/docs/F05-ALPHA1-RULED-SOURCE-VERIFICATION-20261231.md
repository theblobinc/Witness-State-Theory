# F05 — Alpha-1 geometry: ruled source for the first Fermat-114 quotient, verified by effect

Date: Dec 31, 2026. Work id: `hodge-f05-alpha1-geometry-20261231` (20-lane allocation lane F05, per `docs/COORD-20LANE-INTAKE-20261231.md`).
Lane: Muse F05 lane. Peer material is upstream's; every verdict below rests on this lane's own recomputation, not on upstream say-so.

## 1. The question

For the Fermat-114 character alpha1 = (1,25,43,57,102), the peer alpha2 note (`docs/CHATGPT-FERMAT114-EXPLICIT-ALPHA2-SOURCE-20261231.md`, §5) supplied an explicit birational torus model of the first quotient Y1 = X³/ker(chi_alpha1) but **no selected ruled source** — the missing input on the D1 side of the join-divisor reduction for beta (Bhattacharjee prop:joindivisor(a), as relayed in `docs/CHATGPT-FERMAT114-SHORT-GEOMETRIC-TRANSFERS-20261231.md`). F05's brief: select a ruled source for alpha1 with exact verification, or name the precise blocking datum.

## 2. The candidate (upstream, landed during this lane's run)

Upstream formal-research commit `db49ad468483bdf7f80741141389df8aaa09e983` (intake: `docs/OMA_DEC31D_INTAKE.md`, sha `567dd765…`) adds `papers/hodge-conjecture/fermat-114/ruled/SOURCE.md`: an explicit two-parameter family. Polynomials a,b,c,y in T of degrees at most (7,2,3,12) — 28 coefficients — subject to the 25 equations [T^i]P = 0 (0 ≤ i ≤ 24) for P = a³c + abc⁵ + a²b⁵ + y² + T⁵bc. Since deg_T P ≤ 24, the 25 equations force P ≡ 0, and the substitution (A,B,C,Y) = (t⁻³⁵a(t¹⁹), t⁻¹⁰b(t¹⁹), t⁻¹⁵c(t¹⁹), t⁻⁶⁰y(t¹⁹)) then gives F = t⁻¹²⁰P(t¹⁹) = 0: a P¹-curve in Y1 for every coefficient point. A marked point is given modulo 3 by the digit strings a=`21220100`, b=`212`, c=`1211`, y=`1101100200120` (constant term first) with marks a(1) = −1, c(1) = −1, y(1) = 3. S is the component through the marked point of the locus retaining only c(1) = −1 (26 equations), with local parameters a(1), y(1). The claim: Phi: S × P¹ ⇢ Y1 is dominant and generically finite — a ruled source for alpha1.

## 3. Verification — this lane's independent recomputation

Independent driver (analytic Jacobian from explicit partial-derivative polynomials; upstream's own checks use dual numbers and mod-9 finite differences — a different method), pure Python stdlib, exact integer arithmetic. Driver sha256 `070128b808c28c235bfd7fb8f87006ce796e26a4c1cc19c7d84afdcb62ea3668`, staged on the recurrence share at `f05alpha1-20261231/driver.py`; detached runs on prod3 (pid 2643896) and vm1 (pid 750015) plus a local run produced **byte-identical receipts**, sha256 `cd494695a5d5d8e42df21142f993751c05f6de2ec8006469fcf15d5e179481f2` (landed at `results/f05-alpha1-verification-20261231.json`). All checks PASS:

- **Torus model (our note §5):** the claimed Laurent inverse satisfies inverse·forward = I₄ exactly; det of the first four forward exponent rows = −114 exactly; the Kummer relation w¹¹⁴ = x0·x1²⁵·x2⁴³·x3⁵⁷ holds as the exponent identity (114,114,0,114) on both sides. The birational torus model is confirmed, not merely asserted.
- **Marked point:** all 28 residuals (25 coefficient equations + 3 marks) vanish modulo 3; evaluations (a(1),b(1),c(1),y(1)) ≡ (2,2,2,0) mod 3, as required.
- **Augmented Jacobian:** determinant ≡ **1 mod 3 exactly** (analytic Jacobian), so the Jacobian is a 3-adic unit.
- **Hensel lift, carried explicitly to 3¹² = 531441:** residuals vanish mod 3¹²; marks are exact in Z/3¹² (a(1) = c(1) = −1, y(1) = 3); derived identity b(1)⁵ + 10 ≡ 0 (mod 3¹²) holds; b(1) ≡ 2 mod 3; y(1) ≡ 3 mod 9, so every coordinate at the mark is nonzero in characteristic zero and the curve is not confined to a boundary stratum. Existence to all orders is Hensel's lemma applied to the verified unit determinant — a theorem step, not an extrapolation of the finite lift.
- **The surface S:** the 26×28 Jacobian of the S-system has rank **26** mod 3; augmenting with the a(1) and y(1) evaluation rows gives determinant ≡ 2 ≢ 0 mod 3. Hence S is smooth of dimension two at the marked point with local parameters a(1), y(1) (the unit determinant lifts this from mod 3 to the Hensel point in its finite extension of Q).
- **Transversality / rank three:** the t-velocities 19p′(1) − 5m·p(1) at the mark are exactly **(0,0,1,0) mod 3** for (A,B,C,Y), as upstream claims; in particular the C-velocity is a 3-adic unit, nonzero in characteristic zero. And F_B = AC⁵ + 5A²B⁴ + C ≡ 2 mod 3 at the mark, so (A,C,Y) are local coordinates on Y1 at the image point, which is a smooth torus point.
- **Substitution identity (1):** F(A,B,C,Y) = t⁻¹²⁰P(t¹⁹) verified exactly (rational Laurent arithmetic) on 20 random integer polynomial tuples within the degree bounds.

## 4. Verdict

**A ruled source for alpha1 is SELECTED and its finite hypotheses are VERIFIED by effect.** From the verified data, the differential of Phi at the marked point has rank three: rank two inside the C = −1 slice (the S-directions, with (A,Y) as coordinates) plus the t-direction leaving the slice (nonzero C-velocity). Source and target are both threefolds, the marked point is a smooth point of the source mapping to a smooth torus point of the target where Phi is defined, so by the standard differential criterion Phi is dominant and generically finite. The source is S × P¹ ⇢ Y1 with S the explicit 26-equation component above, defined over a finite extension of Q (minimal field undetermined — upstream's own note), embedded in C. S is **not** asserted rational; upstream explicitly makes no such claim, and none is needed for a ruled source.

This closes the F05 gap as recorded in the intake ("no selected ruled source"): the D1-side source existence that the join-divisor reduction requires is now in hand at the same level as the alpha2 construction — explicit equations with every finite certificate checked exactly. It does **not** discharge leaf-92 obligation (a).

## 5. What remains open (precisely named, not narrated)

- **SUPPORT.md's cohomological argument** (boundary-only support prescription; H³(Y) → H³(U) vanishing via the affine pullback): PEER CLAIM, paper-level, upstream-stated "under review". Its finite exponent checks were replay-verified by Hodge run 0258; the argument itself was not re-proved by this lane.
- **The remaining missing datum for obligation (a)** is no longer the ruled source. It is: a selected support component with equations, an explicit rational Albanese homomorphism / Poincaré divisor for the cross (1,1) class, and a verified pushforward Betti/profile comparison — none supplied by the ruled package or this lane.
- The parameter surface S is distinct from the desired surface in the Fermat fourfold (upstream's own caveat); nothing here is an exceptional surface, a Gysin matrix, or a period evaluation.

## 6. Landings

- This record: `labs/wst-hodge-lab/docs/F05-ALPHA1-RULED-SOURCE-VERIFICATION-20261231.md`.
- Receipt: `labs/wst-hodge-lab/results/f05-alpha1-verification-20261231.json` (sha256 `cd494695…`, identical on prod3, vm1, and the local run).
- Driver: recurrence share `f05alpha1-20261231/driver.py` (sha256 `070128b8…`), with per-node receipts and logs alongside.
- Exactly one STATE.md pointer; WCAS-topic coordination.handoff posted (work_id in summary).
