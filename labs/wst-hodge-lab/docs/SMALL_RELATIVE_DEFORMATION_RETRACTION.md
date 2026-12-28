# Small-to-full comparison by explicit deformation retraction

**Status (2026-12-28 UTC):** classical chain-level reduction designed
for the actual relative singular-chain and small-quotient modules,
without depending on an unavailable categorical long exact sequence
import. No additional Lean qualification is claimed.

Let \(C=C_*(X;\mathbb Z)/C_*(A;\mathbb Z)\) and
\(L=(C_*(A)+C_*(U)+C_*(V))/C_*(A)\) be the actual small
relative subcomplex of \(C\). The quotient is
\(Q=C_*(X)/(C_*(A)+C_*(U)+C_*(V))\).
Write the degreewise exact sequence
\[
0\longrightarrow L\xrightarrow{i}C\xrightarrow{q}Q\longrightarrow0.
\]
The genuine singular-simplex basis gives a degreewise integral-linear
section \(s_n:Q_n\to C_n\) of \(q_n\), by lifting complementary
basis simplices. The section is **not** assumed to commute with
differentials. The actual quotient free basis is qualified in
[HodgeSmallQuotientFreeCore](../lean/HodgeSmallQuotientFreeCore.lean);
the exact small-subcomplex restriction and section maps must be
connected to it, not replaced by an abstract dimension equality.

Suppose the actual quotient contraction \(h_n:Q_n\to Q_{n+1}\)
has \(d_Qh+hd_Q=1_Q\). There are two routes to this premise:
the qualified [actual projective contraction](../lean/HodgeActualSmallQuotientContraction.lean)
at actual exactness, and the [direct locally nilpotent subdivision
contraction](LOCALLY_NILPOTENT_SUBDIVISION_CONTRACTION.md)
at the still-open pointwise subdivision bound.

## 1. Lift a homotopy, not a chain map

Define \(H_n:C_n\to C_{n+1}\) by
\[
H_n=s_{n+1}h_nq_n,\quad H_{-1}=0,
\qquad R_n=1_{C_n}-d_CH_n-H_{n-1}d_C .
\]
Since \(q s=1\), \(qH=hq\), so
\[
qR=q-(d_Qh+hd_Q)q=0.
\]
This uses that \(q\) is a chain map but does not require the section
\(s\) to be a chain map. Also, \(R\) is a chain map because
\[
d_CR=d_C-d_CHd_C=Rd_C
\]
by the chain differential square-zero identity. The degree-zero
formula is included by taking the absent negative maps as zero.

By actual degreewise exactness, the image of \(R_n\) is contained
in the actual image of \(i_n\). Since \(i_n\) is injective,
there is a unique integral-linear \(r_n:C_n\to L_n\) with
\(i_nr_n=R_n\). One may construct \(r_n\) by corestricting \(R_n\)
to the image and using the inverse of the linear equivalence of
\(L_n\) with that image. Thus \(i_{n-1}(d_Lr-rd_C)=d_CR-Rd_C=0\)
gives \(d_Lr=rd_C\).

Finally, \(q i=0\), hence \(H i=0\), and \(H d_C i=H i d_L=0\).
It follows that \(R i=i\). Injectivity of \(i\) gives \(r i=1_L\).
We have constructed an actual chain deformation retraction:
\[
\boxed{ri=1_L,\qquad 1_C-ir=d_CH+Hd_C .}
\]
This is stronger than a bare homology isomorphism and supplies the
comparison without a categorical long exact sequence.

## 2. Dual integral cochain comparison

Taking integral Hom into \(\mathbb Z\), precomposition with \(i\)
is the actual restriction on cochains \(i^*\). Precomposition
with \(r\) is a chain-compatible extension \(r^*\). The identities
above give \(i^*r^*=1\) on cochains and \(r^*i^*\simeq1\).
In detail, if \(\phi:C_n\to\mathbb Z\) is a cocycle, then
\[
\phi-\phi i_n r_n
=\phi d_{n+1}H_n+\phi H_{n-1}d_n
=(\phi H_{n-1})\,d_n,
\]
since \(\phi d_{n+1}=0\). Hence the two classes differ by an
actual integral coboundary; the same formula applies to any
additive coefficient group. The other composition is the identity
already on representatives. This avoids deriving integral
cohomology equivalence from a homology isomorphism alone.

## 3. Formal task boundary

The actual morphisms \(i,q\), their kernel/image relations and section
\(s\) must be assembled using the actual small-relative quotient
chain complex and basis. The displayed construction then uses only
preadditive composition, a degreewise section, and the actual
contracting homotopy. It does not require categorical LES machinery,
the universal coefficient theorem, or an all-rank PID subgroup theorem.
It yields homology and dual cohomology comparison by the actual maps,
not by a comparison of ranks.

The map \(s\) need not be natural in covers. Naturality of the
induced comparison follows from the actual restriction/inclusion map
being natural and an isomorphism; a chosen inverse to an isomorphism
is unique, even if the auxiliary deformation retraction is not
canonical. A chain-level natural choice of \(s\) is not asserted.

The remaining two-open Mayer–Vietoris boundary maps can then be
constructed explicitly by lifting cycles/cochains in the actual
degreewise split small-cover short exact sequence, rather than
requiring the whole abstract long exact sequence upfront. That
comparison, the pointwise smallness theorem and actual relative
local orientation and supported Thom generators are still formal
obligations. No geometric fundamental class, Chow/Betti,
rank certificate or Hodge conclusion follows merely from this
classical reduction.
