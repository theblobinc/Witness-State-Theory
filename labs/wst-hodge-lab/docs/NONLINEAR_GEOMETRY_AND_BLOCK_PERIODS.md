# Nonlinear geometric reductions and block period evaluation

2026-12-27. Classical proof reductions and exact arithmetic experiments, not newly qualified Lean declarations.

## Scheme multiplicities in the nine nonlinear seed families

The nonlinear seed factors in cycle_certificates.py, contact_conic_cycles.py and cubic_pair_cycles.py can be written as

$$f_1=q(u),\quad f_2=p(v),\quad f_3=s(u)+it(v),$$

where $u,v$ are disjoint triples of variables, $q,p$ are irreducible rank-three quadrics (or one nonzero linear equation), and $s,t$ are cubic polynomials. For the cubic-triple-linear family the second triple is cyclically reordered. The complete intersection has degree six or twelve. The earlier regular sequence audit already proves purity and the correct fundamental-cycle multiplicities; the following gives multiplicity one.

The affine block cones have dimension two and are smooth outside their vertices (a linear block is smooth everywhere). The polynomials $s,t$ are nonzero modulo their respective first factors. For example, for the Aoki block take coordinates $(0,1,0)$; the diagonal block has $(1,1,\sqrt{-2})$; the weighted block has $b=1,c=0,a^2=-c_0^2$; the linear right block has its free coordinate nonzero. Here $c_0^3=2$. Consequently the product of these cones is integral of dimension four, and the final nonzero cubic cuts every component in dimension three. On the final zero scheme, the locus where either block vertex occurs or both $s$ and $t$ vanish has dimension at most two. At the generic point of each component both blocks are therefore smooth and $s\ne0$. The tangent derivative of $s+it$ along the first block's scaling vector is $3s\ne0$. The complete intersection is generically reduced; its Cohen–Macaulay coordinate ring has no embedded primes. Hence it is reduced, and each irreducible component has multiplicity one. Diagonal and permutation translates inherit these properties. This argument does not require irreducibility of the final cubic cut.

For the explicit degree-six divisor in [EXPLICIT_DIVISOR_CONSTRUCTION.md](EXPLICIT_DIVISOR_CONSTRUCTION.md), use the independent construction's notation: $a^3=2$, $u=a^2$, $R$ the binary quadratic, $P$ the binary cubic, $B=R+u t^2$, and $C=P+k t(aR+t^2)$ with $k=-\sqrt 3$. The cubic is monic up to a nonzero scalar in $t$. Its specialization at $x_0=1,x_3=0$ is proportional to $t^3-2at+3/k$, which has discriminant $32a^3-27(3/k)^2=64-81=-17$. Thus $C$ is squarefree. The rank-three quadratic $B$ is irreducible, and the remainder of $C$ modulo $B$ is $P+kR(a-1/u)t = P+kR\,t/u$, nonzero. Hence $B$ is coprime to $C$. The ring $\mathbb C[x_0,t,x_3]/(C)$ is reduced, and adjoining $x_1$ with the monic relation $x_1^2+B=0$ is finite free over it. The image in the product of generic fraction-field extensions is injective by freeness; these extensions are reduced because $B$ is nonzero in each field and characteristic is zero. The resulting ring is reduced. The cone is obtained by invertible coordinate substitution, eliminating the vertex linear equation and adjoining a free variable, preserving reducedness.

## Regular embedding in the actual Fermat fourfold

Let $F=\sum f_jg_j$ with $f_1,f_2,f_3$ a regular sequence in the ambient smooth projective space. At any point of their common zero scheme, $dF=\sum g_j\,df_j$ in the cotangent space. The Fermat hypersurface is smooth; therefore at least one $g_j$ is a unit in the local ring, since otherwise the differential would vanish. Replace the corresponding $f_j$ by $F$ by an invertible local change of generators. The resulting three-element sequence is regular (equivalently its Koszul complex is exact, and regular sequences can be permuted in the local Noetherian setting). Modulo $F$, the remaining two elements form a regular sequence. This proves the actual immersion of the complete-intersection cycle in $X$ is regular of codimension two, locally, with the same scheme multiplicities. It applies even before the reducedness check above.

This is the useful local purity and regular-embedding step for the actual cycle-class construction. It is not yet a formal construction of the global Chow group, and it does not dispense with proving rational-equivalence invariance.

## Block reduction of the primitive periods

For two disjoint triples with factor ordering $(q,g,p,h,s+it,s-it)$, the Jacobian determinant factors as

$$D=-2i\, J(q,g,s)(u)\,J(p,h,t)(v),$$

using $d(s+it)\wedge d(s-it)=-2i\,ds\wedge dt$ and the even permutation past $dp\wedge dh$. A scaled complementary factor with factor three gives $-6i$ instead. The Aoki linear pair can be reordered past one factor pair with even sign. Each block Jacobian is homogeneous of degree six, and after reduction by the fifth powers of the triple coordinates the character labels satisfy $a_1+a_2+a_3=9$ and $1\le a_i\le5$. Up to permutation there are five possible triples. From Gamma duplication and reflection, with $c_0^3=2$,

| Label triple | Gamma product divided by $\pi^{3/2}$ |
|---|---|
| 1,3,5 | 2 |
| 1,4,4 | $c_0^5/\sqrt3$ |
| 2,2,5 | $c_0^4/\sqrt3$ |
| 2,3,4 | $2/\sqrt3$ |
| 3,3,3 | 1 |

Multiplying each block Gamma factor by three gives integral coefficient-field coordinates. In the orientation and residue normalization of [SIGNED_PLANE_PHAM_BINDING.md](SIGNED_PLANE_PHAM_BINDING.md), the six-variable primitive evaluation is the product of the two corresponding 216-value block Fourier sums divided by $9\cdot24\cdot6^5=1,679,616$ (with a factor of three in the scaled pair case). The right block's coordinate cycle must be kept for the cubic-triple-linear family. This is a substantial reduction of the independent nonlinear replay, conditional on the cited geometric residue and period theorems.

An independent exact block-formula calculation produced 69,984 candidate signed values (9 families times 7,776 translates); each is integral and is 0 or ±1. A separate independently implemented check using the actual factor equations, full 720-permutation six-variable determinant expansion over the exact coefficient field, and the distinct block calculation matched all **69,984/69,984** signed entries with zero mismatches. Full determinant support sizes by family: Aoki 20, Type3 16, cubic-triple-linear 30, cubic-triple-pair 36, Aoki-diagonal 24, weighted-linear 20, Aoki-weighted 16, diagonal-weighted 24, weighted-weighted 16. The independent replay has now been published as [nonlinear_block_period_independent.mjs](../src/nonlinear_block_period_independent.mjs), with exact source readback. Run `node src/nonlinear_block_period_independent.mjs` from the lab directory. It is separate from the public Python engine; cluster execution of the staged Python source-comparison script was unavailable. The distributions are regression targets, not new kernel-verified signed input certificates:

| Family | Zero | +1 | −1 |
|---|---:|---:|---:|
| Aoki–Shioda | 6912 | 432 | 432 |
| Type3 | 6912 | 432 | 432 |
| Cubic-triple-linear | 7200 | 288 | 288 |
| Aoki-diagonal | 7200 | 288 | 288 |
| Cubic-triple-pair | 7392 | 192 | 192 |
| Weighted-linear | 6624 | 576 | 576 |
| Aoki-weighted | 6624 | 576 | 576 |
| Diagonal-weighted | 7008 | 384 | 384 |
| Weighted-weighted | 6240 | 768 | 768 |

See the separate [independent nonlinear plane intersection check](NONLINEAR_PLANE_INTERSECTION_CHECK.md) for the three degree-six seeds and degree-twelve Type3 nonlinear seed/linear-plane columns, already compared across 12,960 plane intersections.

## Qualification boundary

The exact block table and classical arguments do not formalize actual singular homology, integral Pham presentation, residue comparison, scheme cycle classes, Chow rational-equivalence invariance or the full combined rank certificate. No new Lean declaration or general Hodge claim is made.
