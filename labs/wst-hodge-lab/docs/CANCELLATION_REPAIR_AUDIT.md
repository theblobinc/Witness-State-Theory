# Cancellation repair audit: the zero denominator in MMRV Prop. 3.5

2026-12-29 (ninth checkpoint). Machine layer:
`src/join_deletion_repair_audit.py` (tests:
`src/test_join_deletion_repair_audit.py`) and the denominator
guard in `src/degree35_length_reduction.py`. Source text checked
directly: MMRV, arXiv:2609.27301 (fetched PDF SHA-256
`f59119cf4be93cb217c9b2acb8a8444b6d96332decd3e0e31dd90f16a563c2f9`),
Proposition 3.5 and its proof (printed pp. 23–24).

## The flaw, pinpointed

The converse direction of Prop. 3.5(ii) starts from
`c_alpha * omega_alpha = [Z]` — a cycle whose class lies in the
single character eigenspace `V_alpha` — and then uses

    [J(pt, delta)] = (1 / deg(Z cap Z)) [J(Z, delta) cap J(Z, X)]
                   = (-1 / deg(Z cap Z)) [W cap J(Z, X)].

No argument is given that `deg(Z cap Z) != 0`. It is in fact
usually zero. The intersection pairing `Q` on primitive middle
cohomology is invariant under the Fermat diagonal group, so for
`u in V_alpha`, `v in V_beta`, equivariance gives
`Q(u, v) = Q(g u, g v) = alpha(g) beta(g) Q(u, v)` for all `g`,
hence `Q(V_alpha, V_beta) = 0` unless `alpha * beta = 1` in the
character group. Self-pairing a pure character therefore needs
`alpha^2 = 1`, i.e. all doubled entries `2 a_i` congruent modulo
`d` (characters are tuples modulo the diagonal). Machine check
on this lab's certificate: **every** factor `B, A, D, W1..W6`
is non-self-dual, the joined `D` tuple is non-self-dual, and
15 of the 16 complementary pairs are non-self-dual (only
`(35, 35)` qualifies; `(1, 69)` is the review's example). So
the printed proof divides by zero on exactly the deletion this
lab performs. This refutes the proof step, not the statement of
Prop. 3.5/3.8 — the same distinction as the Kang audit.

## Repair (i): dual denominator (minimal)

Pair against a dual algebraic cycle `Z^vee` with class in
`V_{-alpha}`: `-alpha` is the Galois conjugate by the unit `-1`,
algebraic whenever `alpha` is (MMRV Remark 3.2), all dual words
here remain Hodge characters (machine-checked), and
`Q(Z, Z^vee) != 0` is available because Poincaré duality makes
`V_alpha x V_{-alpha} -> C` a perfect pairing of lines
(`dim V_alpha = 1`, Shioda — cited). The original paragraph
then needs its intersection identities rewritten with
`J(Z^vee, X)` in place of `J(Z, X)`; that rewrite has **not**
been line-by-line verified here, so this route is a proposed
minimal repair, not an audited proof.

## Repair (ii): blowup reconstruction RJ = -m id (calculations audited)

Split the coordinates of `T = X^{r+s+2}_m` into two groups
`(z | w)`. The geometric join of the two coordinate Fermat
factors is the divisor `D = T cap {F_r(z) = 0}`, because on `T`
the other block equation is redundant; as a divisor
`D ~ mH`. On `T`, `F_r(z) = -F_s(w)`, and every monomial of
`F_s(w)` has `w`-degree exactly `m`, so `D` vanishes to order
exactly `m` along each center (symbolic mechanism check in the
audit script). Blow up both disjoint centers
(`b: T~ -> T`, exceptional divisors `E1, E2`). For a joining
line `l` (strict transform, still a `P^1`):

    deg N = (b^*D - m E1 - m E2) . l = m - m*1 - m*1 = -m,

using `D . l = m` (`H . l = 1`) and `E_i . l = 1` (the line
meets each center transversally in one endpoint). With
`J = i_* p^*` and `R = p_* i^*` for the `P^1`-fibration
`p: E -> X^r_m x X^s_m` and divisor inclusion `i`, the
self-intersection formula `i^* i_* = c1(N) cup -` and the
projection formula give `RJ = -m * id`, i.e.
`u = -(1/m) RJ(u)`; at degree 70 the scalar is `-1/70`. All
numerical inputs of this computation are verified in the audit
script. Recovery of a factor then contracts against the dual
cycle: `(pi_2)_* (pi_1^* u^vee cup (u (x) v)) = Q(u^vee, u) v`
with nonzero scalar, so no self-pairing ever appears.

**Open substeps before admission** (itemized in the script
output): local-chart identification of the strict transform
with the incidence `P^1`-fibration (smoothness at the centers);
compatibility with the DFVL geometric-join class including its
nonzero constant; the blowup-formula identification of the
full-support eigenspace (character exclusion is machine-checked
— every factor entry is nonzero in both blocks while center
characters have a zero block — but the blowup formula and the
assembly of finite-group projectors as algebraic
correspondences are cited); the dual-denominator rewrite; and
the contraction assembled at rational Chow level.

## Rule status and verifier guard

`WST-JOIN-DEL-1` is downgraded to
`REPAIR_PROPOSED_NOT_FULLY_AUDITED`. It is no longer cited in
this lab as a settled published proof. Independently of the
paper status, the degree-35 verifier now enforces the
denominator discipline mechanically:
`verify_certificate(cancellation_method="self_intersection")`
raises on any non-self-dual deleted factor, so an exact
multiset identity can no longer smuggle in a vanishing
denominator; admitted methods are `dual_pairing` (default) and
`blowup_RJ`.

## Small corrections folded in at this checkpoint

- W1 and W2 both use Lefschetz (1,1) on the Fermat surface as
  the primary route (W1 is additionally Def. 3.7-qualifying),
  reducing Aoki-formula dependence from five words to four
  (W3–W6).
- W1 has `gcd(17, 70) = 1`: its `ell = 1`, so there is no lift
  reduction and its conductor stays 70. The earlier blanket
  "reduces to degree 35" phrasing is corrected (the `ell = 2`
  words do reduce to degree 35 with unit `j`).
- The degree-35 dependency ledger now labels superseded routes
  (Kang fourfolds; Prop. 3.5 as printed) separately from the
  current routes.

General note, recorded without new claims: a pair of algebraic
correspondences with `R o J = lambda * id`, `lambda != 0`, is
exactly the reversible-operation shape a certificate engine
needs; constructing such operators for arbitrary primitive
Hodge residuals on a general smooth projective variety is the
universal obstruction and is not addressed by this Fermat
computation.
