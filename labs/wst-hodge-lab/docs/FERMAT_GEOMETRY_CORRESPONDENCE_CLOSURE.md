# Classical geometric soundness of the Fermat certificate rules

2026-12-28. Follow-up to FERMAT_GEOMETRY_REALIZATION_BASE_CASES.md.
Paper-level proof conditional only on the stated classical geometric
theorems (Fermat character decomposition, smooth blow-up formula,
Lefschetz (1,1), and Aoki's prime-standard theorem). This is not a
Lean proof, nor a completeness result for IsAlgCert, nor a claim that
the frontier seeds have been represented. The proofs below are for
the actual constructor signatures at upstream blob
5f750ac06482e03e5363a1c6ac29f74afa48b5bb.

## 0. Correct the empty-character edge case

Upstream ValidChar permits length zero. Indeed cancelVP applied to
vp (m,x) proves IsAlgCert m []. Thus a realization predicate requiring
an actual X_m^(length-2) for EVERY certified list is ill-typed
mathematically. Define R(m,[]) to be the formal tensor unit for m>=2;
for nonempty lists use Realizes from the base-case note (valid Hodge
character, length>=2, nonzero projected rational cycle). No geometric
claim is attached to the empty tuple. One may instead expose a theorem
only for length>=2, with the formal unit in the induction invariant.
joinZero with an empty factor is identity; cancelVP to empty is unit.
This is a correction to the interpretation, not a modification of the
collaborator's combinatorial definitions.

## 1. A single geometric correspondence

Write X^r for the degree-m Fermat hypersurface. For r,s>=1 put
M=X^r x X^s and B=X^(r-1) x X^(s-1) cut out by x_last=y_last=0.
Blow up the smooth codimension-two center:
q: W=Bl_B M -> M, exceptional E, inclusion j:E->W, bundle p:E->B.
Choose eta^m=-1. The Shioda--Katsura map to X^(r+s) is

    (x,y) |-> [x_0 y_last : ... : x_r y_last :
                eta x_last y_0 : ... : eta x_last y_s].

The sums of mth powers of the two blocks cancel by the Fermat equations.
The base ideal is exactly (x_last,y_last) locally (some other coordinate
of each factor is nonzero at B), hence W resolves it to a morphism f.
On the dense open where both block sums are nonzero, choose x_last and
y_last equal to 1 and solve for the common scaling of the two target
blocks: one mth-root equation, m distinct choices. Thus f is generically
finite of degree m, so f_* f^*=m id on rational cohomology.

Let G_r,G_s be the diagonal groups. The map is equivariant for the
surjective homomorphism G_r x G_s -> G_(r+s) obtained by taking
representatives with last coordinate 1 and concatenating the remaining
coordinates. For target alpha=(beta,gamma), the pulled-back character is
(beta,b; gamma,-b), where b=-sum(beta) mod m. These are characters on the
two factors, not necessarily primitive individually.

The blow-up formula, with its algebraic maps, is

    H^n(W) = q^* H^n(M) + j_* p^* H^(n-2)(B)(-1),
    n=r+s.

Here the second summand carries a Tate shift; write (-1) to emphasize
bidegree (+1,+1), not an extra degree change. All maps respect the
diagonal actions. Nontrivial characters in a Fermat factor occur only
in its primitive middle cohomology with ALL coordinates nonzero.
Thus in our target character (all entries nonzero), the relevant
eigenspace of H^n(W) is exactly one-dimensional:
* b != 0: the Kunneth tensor product of the two primitive lines in M;
  the exceptional summand vanishes because scaling a last coordinate
  fixes B and acts trivially on the projective-bundle generator.
* b = 0: no character in the product summand, because the factors
  have one zero and at least one nonzero entry. In the exceptional
  summand the two primitive lines on B give exactly one dimension.

The pullback f^* of the target line is injective by the trace identity,
hence spans the corresponding line on W. Pushforward f_* is nonzero on
that line. For any cycle, equivariance identifies the projected
pushforward with the pushforward of its projected class (surjectivity
of the group homomorphism ensures the projector normalization).
These statements verify nonvanishing without assumptions about a
particular numerical period.

## 2. Three constructors via this map

glueNonzero: beta++[b] and gamma++[m-b] have lengths r+2 and s+2.
Take exterior product of rational realizing cycles of the inputs,
pull back by q, push forward by f. Its character projection is the
nonzero tensor product followed by the injective-on-line f_*. If
r=0 or s=0, the corresponding shortened block is a singleton and the
target is just the other input up to permutation; no rational map is
needed.

joinZero: for two nonempty input lists choose r=length(beta)-1,
s=length(gamma)-1. They are the primitive characters on B, with b=0.
Take exterior product on B and use f_* j_* p^* to realize the
concatenation. Codimension is increased by one by the exceptional
divisor Gysin map, exactly the required shift. Empty-list case in §0.

cancelVP: let alpha nonempty, beta=alpha, gamma=(x,m-x), so B is
X^(length(alpha)-2) x X^0. Pull back a rational realizing cycle for
alpha++gamma by f; apply -p_* j^*. This extracts the exceptional
summand since j^*j_* is multiplication by c1(O_E(-1)) and
p_* c1(O_E(1))=1. It vanishes on the q^* summand since p_*1=0.
The resulting rational cycle on B has nonzero alpha tensor gamma
component. Restrict its class to some point of X^0: at least one such
restriction has nonzero alpha projection, because the gamma character
projection of the tuple of all restrictions is nonzero. Thus an actual
cycle on the smaller Fermat variety realizes alpha. Empty alpha gives
the formal unit.

## 3. Zero-sum triple (zst)

After permutation split the length-six Hodge tuple into two triples
beta,gamma each of sum zero mod m. Take r=s=2, B=X^1 x X^1.
The b=0 exceptional line is the tensor of the two primitive curve
characters, shifted by (1,1). Since the target unit orbit is entirely
(2,2), f^* and the exceptional identification show that the entire
corresponding rational orbit on B is of type (1,1). Its rational
projector is the sum of the individual cyclotomic idempotents.
By Lefschetz (1,1), some rational divisor on B has nonzero projection
to that character: otherwise the complexification of its rational
Hodge subspace would have zero projection too. Push the divisor through
f_* j_* p^*. This is a codimension-two algebraic cycle on X^4 with
nonzero target projection. Does not assert explicit number-field
divisor equations.

## 4. Match Aoki's prime-standard theorem; composite factors

Notation: S_d(a) at fixed degree m is the upstream aokiStdOdd/Even:
the d residues a+jq mod m (q=m/d), one residue -da mod m, and one extra
m/2 iff d is even. Admit d|m and da != 0 mod m. All residues are nonzero.
Also put S_1(a)=[a,-a].

For d=p odd prime, let Q=m/p and reduce a to i=a mod Q. Permuting the
progression does not alter the tuple. Nonzero pa implies i!=0.
Aoki 1987 §1 defines the prime-standard characters with Q/gcd(i,Q)>2.
IMPORTANT: his Theorem 2-1 additionally assumes gcd(i,Q)=1 (explicitly
in §2 before the theorem). Set g=gcd(i,Q), M=m/g, Q'=Q/g, i'=i/g.
All tuple entries are multiples of g; dividing by g gives S_p(i')
at degree M, its progression step Q', and gcd(i',Q')=1. If Q'>2,
apply Theorem 2-1 at M and pull the nonzero cycle projection back
by the degree-change morphism from the base-case note. Thus the
noncoprime case is not silently attributed to Aoki. If Q'=2, the
original order-two progression is invariant under negation, with a
single self-opposite member m/2. The residue -pa=m/2 pairs with it.
Thus this omitted case is already realized by the linear-cycle
argument. Order 1 is excluded. For p=2 the tuple has length four,
so surface suffices (no need for an extension of Aoki's prime theorem).
d=1 is vp.

For composite d=pe, p prime, e>1, q=m/d, partition the progression by
j=i+ek, with 0<=i<e and 0<=k<p. Start with S_e(pa mod m). Its progression
contains the e connectors b_i=p(a+iq) mod m. They are nonzero since
e*b_i=da mod m !=0. Glue in S_p((a+iq) mod m), whose terminal residue is
-b_i, along each connector. Each such input is admissible and the
operation is the geometric glueNonzero above. One is free to permute
to select the desired occurrence of the connector even if duplicated.
The resulting multiset consists of the d original residues, -da, and
T=e*1_(p even)+1_(e even) copies of m/2 when m is even.
T has the same parity as 1_(d even); cancel excess half-residue pairs
by the actual cancelVP correspondence. In odd modulus there are no
such copies. The result is S_d(a). This is induction on d, with smaller
e and p, and does not attribute a composite-divisor theorem to Aoki.

The companion Python replay checks the exact multiset identities for all
admissible m<=200. The induction, not that finite replay, gives the
general arithmetic reduction. The finite replay is not a geometric
construction or Lean proof.

## 5. Status and limits

Combining this note with the previous six classical base cases supplies
a paper-level realization proof for all twelve constructor signatures,
using established Fermat geometry and the corrected unit interpretation.
This is a soundness claim for finite *given* derivations, not that every
Hodge character has such a derivation. No new geometric theorem of
Shioda, Ran or Aoki is claimed. No unresolved seed has been closed by
this note. The Lean draft remains conditional on an independently
formalized geometry and is not compiled here.

The Fermat conjecture in all dimensions still requires coverage of all
Hodge characters, not just standard types. The Hodge conjecture for
arbitrary smooth projective complex varieties has additional scope
beyond the Fermat family. A period residual or a K3 surface is not by
itself a cycle-class correspondence to an unresolved Fermat eigenspace.

Sources (primary):
- T. Shioda and T. Katsura, On Fermat varieties, Tohoku Math. J.
  31 (1979), 97-115, theorem I, https://doi.org/10.2748/tmj/1178229881
- T. Shioda, The Hodge conjecture for Fermat varieties, Math. Ann.
  245 (1979), 175-184, §2,
  https://gdz.sub.uni-goettingen.de/download/pdf/PPN235181684_0245/PPN235181684_0245.pdf
- N. Aoki, Some new algebraic cycles on Fermat varieties, J. Math.
  Soc. Japan 39 (1987), 385-396, §1 prime-standard definition,
  theorem 1-4 and theorem 2-1, https://doi.org/10.2969/jmsj/03930385
- Genival da Silva Jr., Notes on the Hodge conjecture for Fermat
  varieties, Experimental Results (2021), especially geometric
  decomposition theorem:
  https://www.cambridge.org/core/journals/experimental-results/article/notes-on-the-hodge-conjecture-for-fermat-varieties/214625A5A650A760059F9C06D92A196D
