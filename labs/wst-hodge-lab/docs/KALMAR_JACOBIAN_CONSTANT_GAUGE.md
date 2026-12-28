# Explicit quartic-to-Jacobian map: no variable holomorphic gauge

Research checkpoint, 2026-12-28. Independent response to revised
KALMAR_ANALYTIC_LANE2.md, kalmar_picard_fuchs_report2.json,
kalmar_pf_jacobian_selftest.py and lean_package_audit_receipt.json.
The new verification is algebraic, not a numerical fit.

## 1. Explicit map for any smooth binary quartic in characteristic zero

Work over K=Q(x), or any characteristic-zero function field.
Write F(y)=a0+a1*y+a2*y^2+a3*y^3+a4*y^4, w^2=F(y).
Choose a simple finite root r in a separable algebraic extension,
and put b_i=F^(i)(r)/i! for i=1..4. Then

    F(y)=b1*(y-r)+b2*(y-r)^2+b3*(y-r)^3+b4*(y-r)^4.

In particular b1 != 0. Set Z=1/(y-r), W=w/(y-r)^2, so

    W^2=b1*Z^3+b2*Z^2+b3*Z+b4.
    I=b2^2-3*b1*b3
    J=9*b1*b2*b3-27*b1^2*b4-2*b2^3.

The latter two are exactly the binary quartic invariants expressed
after translating the root to zero. The universal polynomial
identities are checked symbolically, with r and all b_i independent.

Now put

    U=9*b1*Z+3*b2,
    V=27*b1*W.

Direct expansion gives V^2=U^3-27*I*U-27*J. This is the
same Weierstrass equation used in both supplied reports; the
map is birational (the inverse recovers Z, W, y and w).
It extends to an isomorphism of the smooth projective curves
over K(r), sending the chosen branch point to the origin.

Relative to the base x, r and b_i are constants for d_y. Thus

    dU/V = -dy/(3*w).

This factor is *constant*, independent of x, r, a4, and every
other coefficient. In particular no root-difference gauge
D(x)^(-1/2) needs to be reconstructed. Choosing another root
changes the origin, but the pulled-back holomorphic differential
remains exactly the same. This is compatible with translation
acting trivially on de Rham cohomology. The computation does
not assert the existence of a rational section; irreducibility
or nonsquareness of a4 still cannot prove the absence of one.

## 2. Full second-kind connection comparison (not just scalar equation)

With h=2*a4*y^2+a3*y, direct differentiation gives

    d_y(w/(y-r))
       = [-b1/(2*(y-r))+b3*(y-r)/2+b4*(y-r)^2] dy/w.

Substitute this identity into U*dU/V. The pole at the chosen
root disappears modulo an exact form, and one gets

    U*dU/V = (-a2-3*h) dy/w + 6*d_y(w/(y-r)).

Consequently, in relative de Rham cohomology, the column of
Jacobian basis classes is G times the quartic basis column, where

    G=[[-1/3,0],[-a2,-3]], det(G)=1.

G is already defined over Q(x); no descent obstruction remains
for these classes. Its second row varies with a2(x), but the
holomorphic first row is constant. Functoriality of the
Gauss-Manin connection under the curve isomorphism and its
separable base extension gives the exact relation

    G' + G*M_quartic = M_Jacobian*G.

The new script independently reduces each Weierstrass cubic's
two derivatives modulo an exact form, and verifies all four
entries of this relation and the common primitive scalar
order-two equation for all nine prime-pair Kalmár surfaces.
Results: 18 new exact cubic reduction identities, 36 exact
connection equalities, nine equal primitive scalar operators,
and a universal coefficient-level map/differential check.
This independently strengthens the earlier direct quartic
annihilator and certified two-cycle period transport.

## 3. Audit of revised report 2

The supplied report's I, J, Delta and all four entries of the
Gauss-Manin matrix agree exactly with our separate calculation
for (2,3). Its internal numeric Jacobian self-test is therefore
consistent with the correct connection. We did not rerun that
finite-difference script; the exact checks are stronger.

However, the scalar polynomial arrays are unchanged from the
first report and remain incorrect. The original source normalized
A2,A1,A0 separately and converted large integers through floating
point division. Exact comparison gives:

    corrected/delivered constant terms: [4,4,1]
    nonmatching coefficients after separate rescaling: [41,38,40]

The revised JSON also contains 24 terms per solution (not 40).
Both of its series solve its exported, incorrect operator through
22 checked recurrence equations, but the first fails 22/22 and the
second fails 21/22 against the correct operator. Thus fitting a
gauge to these residuals is not logically justified. The earlier
WST shared-scale exact operator and 320-degree certified transport
are the correct replacements. Neither the numeric convergence
check nor a PSLQ fit can repair an invalid operator normalization.

## 4. Lean audit status

The supplied lean_package_audit_receipt.json reports 244 modules,
2176 theorem/lemma declarations, 1611 definitions, zero counted
sorry/admit/sorryAx or axiom declarations, and three native_decide
occurrences, all in HodgeRankData.lean. The supplied receipt
explicitly says clean=false and static scan only.

The actual lean.zip package and its audit script are not present
among the files supplied here, and no local Lean/Lake executable
was found. We have recorded the receipt hash and these claims as
external audit data, not independently verified module counts or
a successful build. Source scans cannot establish elaboration
success, imported axioms, or theorem dependency closure.
Once the source package and qualified toolchain are available,
the next action is a pinned build and per-theorem axiom audit,
including the disclosed native_decide-dependent results.
No new Lean/kernel verification is claimed by this checkpoint.

## Replay

Run from the lab root, with full exact quartic receipt regenerated
as in KALMAR_ELLIPTIC_FIBER_DIRECT_AUDIT.md (or use its existing
full local output):

    python src/kalmar_jacobian_constant_gauge.py --exact /tmp/elliptic-full.json --report /path/to/kalmar_picard_fuchs_report2.json --lean-receipt /path/to/lean_package_audit_receipt.json --json-out /tmp/kalmar-jacobian-constant-gauge.json

Input hashes bind the actual files used. The new result does not
prove a rational section, an algebraic Fermat correspondence,
or a Hodge-conjecture solution. It closes the specific proposed
quartic/Jacobian variable-gauge investigation.
