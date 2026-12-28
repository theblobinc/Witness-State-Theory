# Degree 114: explicit polarized abstract CM models

This note supplies an exact CM lattice model and algebraic line bundle on a
product of abstract abelian varieties for the two carrier types. It does not
assert that the models have been explicitly mapped into the given Fermat
quotient surfaces, and does not replace the missing geometric correspondence.

## 1. Data and polarized CM models

Put \(m=114\), \(\zeta=\exp(2\pi i/m)\), \(K=\mathbf Q(\zeta)\), \(O=\mathbf
Z[\zeta]=\mathcal O_K\). The embeddings \(\sigma_u(\zeta)=\zeta^u\) are indexed
by the 36 units \(u\) modulo 114. For the tuples

\[
 A=(39,57,63,80,103),\qquad B=(1,25,43,57,102),
\]

define \(\Phi_C=\{u:\sum_i [uc_i]_{114}=228\}\), where the brackets
denote least positive residues. Exact integer arithmetic gives complementary
CM types of size 18: \(\Phi_B=-\Phi_A\). Every unit age for these tuples is 2
or 3; multiplication by \(-1\) exchanges the two ages. The associated
rational Hodge structures after the weight-one Tate shift are therefore
realized by

\[
 T_C=\mathbf C^{18}/\{(\sigma_u(x))_{u\in\Phi_C}:x\in O\}.
\]

The lattice has rank 36, since \(K\otimes_{\mathbf Q}\mathbf R\simeq
\mathbf C^{18}\) via either CM type and \(O\) is a full integral lattice in
\(K\). The \(K\)-action on holomorphic one-forms has exactly the displayed CM
type (multiplication pullback acts on \(dz_u\) by \(\sigma_u\)).

Write \(d_j=\zeta^j-\zeta^{-j}\) and set

\[
 \xi=-d_6-d_7+d_9+d_{12}-d_{13}-d_{16}+d_{18}.
\]

The accompanying certificate proves \(\bar\xi=-\xi\),
\(\Im\sigma_u(\xi)>0\) exactly for \(u\in\Phi_A\), and none vanish.
With the convention \(E(x,Ix)>0\) for the complex structure \(I\), the
Riemann forms are

\[
 E_A(x,y)=\operatorname{Tr}_{K/\mathbf Q}(\xi x\bar y),\qquad E_B=-E_A.
\]

They are integral by integrality of \(\xi,x,y\), alternating by conjugation,
and nondegenerate by the trace pairing and \(\xi\ne0\). At the \(u\)-th
complex coordinate the contribution to \(E_A(x,Ix)\) is
\(2\Im\sigma_u(\xi)|x_u|^2\), and similarly for \(E_B\). Thus Riemann's
bilinear relations make these projective complex tori into polarized
abelian varieties. This uses the standard complex-analytic algebraization
theorem, not a Lean-proved geometric theorem.

The arithmetic certificate represents \(E_A,E_B\) as explicit integral
\(36\times36\) matrices in the power basis. It computes

\[
 N_{K/\mathbf Q}(\xi)=51104479969,\qquad
 \det E_A=594653515467258192953142098173071423616736213916468243848321361.
\]

It also verifies the determinant via the cyclotomic discriminant and the
field norm. The positivity check is independent of numerical approximations:
if \(t=\zeta+\zeta^{-1}\), then
\(\xi=(\zeta-\zeta^{-1})h(t)\), with \(h(t)=\sum_j c_j U_{j-1}(t/2)\)
and \(c_j\) the seven signed coefficients above. The real subfield polynomial
has 18 disjoint rational sign-change brackets; its degree is 18, so each
contains precisely one root. Cosine monotonicity pairs the roots with the
18 units below 57. Rational bisection and interval Horner evaluation of
\(h\) prove the signs; conjugation gives the remaining 18.

## 2. Explicit polarized isomorphism and cross divisor

Conjugation \(x\mapsto\bar x\) sends the \(O\)-lattice in the \(\Phi_A\)
model to the \(O\)-lattice in the \(\Phi_B\) model. In complex coordinates
this simply reindexes without conjugating coordinates:
\(\sigma_v(\bar x)=\sigma_{-v}(x)\). It extends complex-linearly to

\[
 f:T_A\xrightarrow{\sim} T_B .
\]

The integral conjugation matrix \(J\) satisfies
\(J^2=1\), \(|\det J|=1\), \(J^T(-E_A)J=E_A\), verified by the
certificate. This is a polarized isomorphism of these particular lattice
models. It intertwines the \(K\)-actions through complex conjugation on
\(K\), not by the identity on \(K\).

By Appell–Humbert choose an ample line bundle \(L\) on \(T_A\) whose
alternating form is \(E_A\) in our convention. Put
\(m_f:T_A\times T_B\to T_A,\ (x,y)\mapsto x+f^{-1}y\). Then the line
bundle

\[
 \mathcal P_f=m_f^*L\otimes\operatorname{pr}_A^*L^{-1}\otimes
 (f^{-1}\circ\operatorname{pr}_B)^*L^{-1}
\]

is algebraic and its first Chern class is entirely cross-Künneth.
On the mixed homology lattice its alternating form is

\[
 E_{\rm cross}(x,y)=E_A(x,f^{-1}y)
 =\operatorname{Tr}_{K/\mathbf Q}(\xi xy).
\]

In the power basis its cross matrix is \(N=E_AJ\); the script verifies
that it is symmetric and nondegenerate. Splitting \(K\otimes\mathbf C\)
by idempotents yields

\[
 E_{\rm cross}(x,y)=\sum_u \sigma_u(\xi)\,x_u y_u.
\]

This proves nonzero mixed coefficients for every matched embedding.
In cohomology the dual coordinate index may instead be described via
the inverse-character convention; the nonvanishing statement is unchanged.

This first Chern class is represented by a divisor on the projective
product of these canonical models. No equations for a chosen algebraic
model or rational divisor sections have been computed. The general theory
of CM abelian varieties permits a model over some number field, but neither
the field of definition nor equations are certified here.

## 3. Exact geometric boundary

If an explicit geometric construction realizes the carrier weight-one
pieces as rational Hodge substructures of \(H^1\) of relevant algebraic
curves or abelian varieties, the equivalence between polarized rational
Hodge structures of type \((1,0)+(0,1)\) and complex abelian varieties up
to isogeny identifies their factors with these models up to isogeny. In
that setting the preceding divisor class can be transported by the
corresponding rational algebraic homomorphisms (using the full faithfulness
of \(H^1\) for abelian varieties up to isogeny). This is an existence
argument conditional on the geometric realizations, not a construction
of those homomorphisms or the carrier-support maps.

In particular, this certificate DOES NOT:

- select or contract the seven exceptional curves on either given quotient;
- produce rational parameter maps or incidence equations for its ruled support;
- locate the abstract CM factors inside the actual geometrically realized
  Fermat cohomology;
- prove a nonzero pushforward projection onto the original Fermat fourfold;
- discharge the algebraic-geometric assumptions in Lean.

It does remove the need to find an unspecified CM polarization, and gives
explicit cross-pairing coefficients for the abstract type once actual
geometric realizations and their eigenspace maps have been established.

## 4. Replay

    python3 fermat_114_explicit_cm_polarization.py > fermat-114-explicit-cm-polarization.json

Requires Python 3 and SymPy. Integer/rational arithmetic only for proof
checks; standard algebraic geometry is invoked mathematically in this
note, not established by the script. No network required.
