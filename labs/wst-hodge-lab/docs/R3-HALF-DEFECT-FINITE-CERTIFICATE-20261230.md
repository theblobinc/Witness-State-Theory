# R3 half-defect estimate — finite-certificate attack on the smallest Tate host

Work_id: wcas-r3-half-defect-finite-certificate-20261230. Date: Dec 30, 2026.
Cross-references (not edited): docs/R3-HALF-DEFECT-BOUND-20261230.md,
docs/CHATGPT-R3-GEOMETRIC-ATTACK-QUALIFICATION-20261230.md,
docs/R3-TATE-MATRIX-UNITS-20261230.md,
docs/R3-FERMAT-CUBIC-GRID-EQUATION-FAMILY-20261230.md, and the Tate
correspondences qualification record. All arithmetic in this note is exact
integer arithmetic, recomputed for this record.

## 1. The instance

The half-defect estimate is hypothesis H1 of the reduction
wp-hodge-conjecture.R3.H2.R1.H3.R2: for every t ≥ 1 and every smooth
projective Y of dimension 2t inside the Segre power of the Fermat cubic
elliptic curve E^{4t+1}, some positive power m must satisfy
2f_m + c_m < h_m. The qualified geometric-attack record gives the equivalent
sufficient finite certificate: one exact instance of

    2(h_m − R_m − s_m) + c_m < h_m,   equivalently   h_m + c_m < 2(R_m + s_m),

where h_m counts the period-annihilated smooth cycles on Y^m modulo
boundaries, R_m is the ambient (relative) part, s_m is a certified lower
bound on the algebraic span, and c_m is the central-weight correction
c_m = Σ_l C(m,l)·C(l,⌊l/2⌋)·u_{m−l} with u the nonnegative sequence,
u_0 = 1, reproducing the h_j through the binomial recurrence.

The smallest meaningful instance is forced, not chosen. H1 starts at
t = 1, and the Tate grid construction has no free parameters at fixed t:
the ambient is E^{4t+1}; the grid restricts the last 3t+1 elliptic factors
to the three points of Z = 0 and leaves the first t factors free; the
sections are those of the product bundle (3θ) vanishing on the grid; the
number of cuts is 2t+1, so that Y has dimension (4t+1) − (2t+1) = 2t; and
the pullback by multiplication-by-two on every factor gives the divisor
class 12θ and the lifted grid. At t = 1:

- Ambient A = E^5. The grid is 3^4 = 81 disjoint copies of E (the last
  four factors restricted, the first free).
- The grid-vanishing section space has dimension
  3^5 − 3^1·2^4 = 243 − 48 = 195. Y is cut out by 2t+1 = 3 generic
  sections of it: a smooth surface, with 3 × 195 = 585 coefficients in
  total.
- After the multiplication-by-two pullback, the grid lifts to
  12^4 = 20,736 disjoint translates of E. Their differences give
  n = 20,735 independent ambient-null classes, with positive common
  self-intersection s = C(3,1)·12^1·1! = 36.

These scaling formulas were validated against the qualified t = 2 record
before use: at t = 2 they return the section-space dimension 18,531, the
coefficient total 92,655, the translate count 35,831,808, the class count
n = 35,831,807, and the self-intersection 4,320 — every headline number of
the qualified Tate package, exactly.

Term definitions at this instance, for each m ≥ 1. h_m is the dimension of
the span of the period-annihilated smooth surface classes on Y^m (for
t = 1 the H1 cycles are surfaces, so their classes live in
H_2(Y^m; ℚ)). R_m is the ambient relative count of the formalism, a
nonnegative integer. s_m is any certified lower bound on the algebraic
span; the Tate matrix-unit algebra on this host certifies
S′_m = Σ_l C(m,l)^2 · n^{2l} · g_{m−l}(R), and since every term is
nonnegative and the l = m term is n^{2m}·g_0(R) with g_0(R) = 1, one has
s_m ≥ n^{2m} = 20,735^{2m}. c_m is as above.

## 2. The h_m bound — the datum the Tate package said was missing

The Tate qualification recorded that the package "supplies no bound on the
actual h_m" and that Betti/Hodge upper bounds "may be too conservative".
For this instance the datum is determined by the construction itself,
because the divisor class of the cuts is explicit. Each cut has class
D = 3(θ_1 + … + θ_5) on E^5, where θ_i is the point class of the i-th
factor. Since θ_i^2 = 0 and θ_1···θ_5 = 1, one gets
∫_{E^5} D^5 = 3^5 · 5! = 29,160. The tangent bundle of an abelian variety
is trivial, so c(TY) = (1+D)^{−3} restricted to Y, giving
c_2(TY) = 6D^2 and

    χ(Y) = ∫_Y c_2(TY) = 6 ∫_{E^5} D^5 = 174,960.

Weak Lefschetz for a complete intersection of ample divisors gives
b_1(Y) = b_1(E^5) = 10, and Poincaré duality gives b_3 = 10, b_0 = b_4 = 1,
so χ(Y) = b_2(Y) − 18 and

    b_2(Y) = 174,978,   total Betti number β(Y) = 175,000 exactly.

Two upper bounds on h_m follow. The sharp one is Künneth on the power:
h_m ≤ b_2(Y^m) = m·174,978 + C(m,2)·100, which is polynomial in m. The
crude one is the exponential bound used in the H1 formalism,
h_m ≤ β(Y)^m = 175,000^m. The certificate is tested against both, so the
verdict does not depend on which bookkeeping is adopted. (For comparison,
the ambient numbers the Tate note worried about are far smaller —
b_2(E^{5m}) = 45, 190, 435 for m = 1, 2, 3 — but h_m counts cycles on
Y^m, not on the ambient, so the honest bound is Y's own, and it is the
one used here.)

For c_m, the triangular nonnegativity of the defining recurrence gives
u_j ≤ h_j, hence, with w(m) = Σ_l C(m,l)·C(l,⌊l/2⌋) (so w(1) = 2,
w(2) = 5, w(3) = 13), one has c_m ≤ w(m) · max_{j≤m} h_j, evaluated below
against both h bounds. R_m ≥ 0 is used throughout, so dropping R_m from
the right-hand side only strengthens the test.

## 3. Per-m verdicts

- m = 1: s_1 ≥ 20,735^2 = 429,940,225, so 2(R_1 + s_1) ≥ 859,880,450.
  Against this, h_1 + c_1 ≤ 174,978 + 349,956 = 524,934 under the sharp
  bound, and ≤ 175,000 + 350,000 = 525,000 under the crude bound.
  CERTIFICATE CLOSES, by a factor of about 1,600.
- m = 2: s_2 ≥ 20,735^4 = 184,848,597,073,050,625. h_2 + c_2 ≤
  350,056 + 1,750,280 = 2,100,336 under the sharp bound, and ≤
  30,625,000,000 + 153,125,000,000 = 183,750,000,000 under the crude
  bound. CERTIFICATE CLOSES.
- m = 3: s_3 ≥ 20,735^6 = 79,473,847,416,521,727,148,890,625.
  h_3 + c_3 ≤ 525,234 + 6,828,042 = 7,353,276 under the sharp bound, and
  ≤ 5,359,375,000,000,000 + 69,671,875,000,000,000 =
  75,031,250,000,000,000 under the crude bound. CERTIFICATE CLOSES.

Hypotheses on which these verdicts rest, stated plainly. (H-a) A smooth
connected Y exists in the t = 1 family: this is the same
normal-jet/Bertini argument shape as the qualified t = 2 note; the t = 1
smoothness step has not been separately qualified. (H-b) h_m is the
dimension of the span described in §1 — the reading used throughout the
qualified R3 records. (H-c) u_j ≤ h_j, from the triangular nonnegativity
of the u recurrence. (H-d) The Tate matrix-unit span bound s_m ≥ S′_m
applies to this host with g_0(R) = 1 and g_j(R) ≥ 0, in the same form in
which the qualified geometric-attack record states the finite test
(whose Tate test is indexed at even powers; the inequality tested here is
the task's stated form at the same index m on both sides). (H-e) R_m ≥ 0.
Under H-a through H-e, the finite certificate holds for the smallest Tate
host at m = 1, 2, 3 — in fact already at m = 1, the smallest possible
power. This certifies the H1 inequality for this host. It does not
discharge H1, whose quantifier ranges over all hosts, and it does not
discharge any leaf.

## 4. The asymptotic reading — is the certificate route live or dead?

For large m the certificate h_m + c_m < 2(R_m + s_m) is decided by
exponential rates. The span side grows at least like n^{2m}. The h side
grows at most like B^m with B = β(Y) under the crude bookkeeping (and
only polynomially under the sharp Künneth bookkeeping, for any fixed Y).
The correction c_m contributes at most the weight growth
Σ_l C(m,l)·C(l,⌊l/2⌋), whose exponential rate is 3^m, times the h scale.
A clean sufficient condition for the route to close for all large m is
therefore

    n^2 > 3·β(Y),

and the necessary scale is n^2 against β(Y): if n^2 < β(Y), the crude
h bound outgrows the certified span and this route can never close from
these inputs. At the present instance n^2 = 429,940,225 against
3·β(Y) = 525,000 — the condition holds by a factor of about 819. The
ambient comparison also respects it: the ambient per-power Betti base is
β(E^5) = 3^5 = 243, far below n^2. The same check at the qualified
t = 2 scale gives β(Y) = 499,979,696,136 (from χ(Y) = 499,979,692,800,
computed by the same Chern-class route with c_4(TY) = 70·D^4) against
n^2 = 1,283,918,392,885,249 — the condition n^2 > 3β(Y) holds there too,
by a factor of about 856. The Tate hosts are, by construction, deep
inside the regime where the finite certificate closes.

Verdict on the route: PROMOTE for the engineered-host line — the
certificate is not merely asymptotic; it closes at m = 1 on the smallest
host, and the missing h_m datum turned out to be computable from the
construction's own divisor class rather than an obstruction. KILL as a
route to H1 in general, for a reason the numbers make precise: the
certificate's engine is the engineered matrix-unit span, whose growth
n^{2m} is a feature of the grid host's 20,736 lifted components. H1's
host is not the grid host; it is the host that the H3 transfer produces
from a hypothetical missing class on an arbitrary variety, and that host
carries no engineered span — its s_m is only what its own geometry
supplies, and the Tate span classes, as the Tate qualification recorded,
restrict trivially to the engineered centers and do not intersect the
missing class. The finite-certificate route therefore settles the
estimate exactly where the span was built in, and is silent exactly
where H1 needs it. The remaining content of H1 is unchanged: prove the
defect bound for the transferred host, or exhibit the certificate there.
No leaf is discharged by this record; the half-defect estimate, R3.H2,
and the root remain open.

## CORRECTION — appended Dec 30, 2026 (work_id r3-h1-index-rank-margin-audit-verify-20261230)

The positive verdicts of section 3 and the asymptotic verdict of section 4 of this note are WITHDRAWN. The peer audit docs/R3-H1-INDEX-RANK-MARGIN-AUDIT-20261230.md (sha256 c188816572b988dadd52e6f678224f7b7f0a93e4edcac46a220f5286140589a1) raised a dimensional objection; this lab verified the objection by exact recomputation (fleet python on prod3 and vm1, byte-identical outputs; result-block sha256 3d4558257a81b9e62874e98d48df6d8de6f0d8acc069ccc85d3e86b89b76c484; script results/r3-h1-auditverify-compute-20261230.py, output results/r3-h1-auditverify-20261230.json). Findings:

1. Degree/index error (fatal). H1 at source (upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.lean, the z(m) definition: z(m) uses d = m*(2*t), k = m*t on the Segre power sg N Y m) puts the cycles at power m in homological degree 2*m*t. Section 1 of this note defined h_m through H_2(Y^m) and section 2 bounded it by b_2(Y^m); for m >= 2 both are the wrong group (correct: H_{2m}(Y^m), bounded by b_{2m}(Y^m)). The Tate span bound S'_m is indexed at even powers in the qualified geometric-attack record; this note applied s_m >= n^{2m} at the same index m against h_m (its own hypothesis H-d recorded the indexing discrepancy). Correctly placed, matrix-unit classes give n^{2a} classes on Y^{2a} (the m = 2a group), and external products of the n component classes give s_m >= n^m.

2. Host/cover mismatch (fatal at m = 1). The n = 20,735 classes live on the multiplication-by-two pullback host Y' (divisor class 12*sum(theta_i)), while section 2's bound used the unpulled host Y (b_2 = 174,978). On the correct host, chi(Y') = 179,159,040 (= 1024 * 174,960, verified two independent ways) and b_2(Y') = 179,159,058; n^2 = 429,940,225 exceeds even b_2(Y'), so the claimed s_1 >= n^2 cannot be a span bound inside H_2 of either host.

3. Sign error (not by itself fatal). The common self-intersection of a grid component in Y' is -36, not +36: adjunction gives C^2 = -K_{Y'} . C with K_{Y'} . C = 36.

4. What survives. This note's internal arithmetic reproduces exactly under its own (mis-indexed) definitions; the host computations chi(Y) = 174,960, b_2(Y) = 174,978, beta(Y) = 175,000 are correct for the unpulled host, and the cover values chi(Y') = 179,159,040, b_2(Y') = 179,159,058, beta(Y') = 179,159,080 are now verified. The sufficient condition n^2 > 3*beta(Y) and the PROMOTE verdict for engineered hosts are withdrawn with section 4. Under every corrected reading tested (external-product span s_m >= n^m; matrix units at even index; sharp b_{2m} bounds or crude beta^m bounds, on Y'), the certificate inequality closes at NO m in {1, 2, 3}.

5. Replacement target (verified). The audit's exact central margin h_m - c_m = sum_{l=1}^m C(m,l) * (2^l - C(l, floor(l/2))) * u_{m-l} is an exact identity for m = 1..6 (verified symbolically over the integers), with simplifications m=1: h_1 - c_1 = 1, so the H1 inequality at m = 1 is equivalent to f_1 = 0 — a geometric requirement, not a consequence of the recurrence (the recurrence constrains h and c only); m=2: f_2 < h_1 - 1; m=3: 2*f_3 < 3*h_2 - 6*h_1 + 5. The finite-certificate target going forward is 2*f_m < h_m - c_m on the transferred host. H1, R3.H2 and the root remain OPEN; no leaf was or is discharged by this note.
