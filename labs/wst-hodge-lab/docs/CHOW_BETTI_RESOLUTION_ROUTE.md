# Chow–Betti by smooth resolutions: an integral construction route

Status: classical reduction, not a qualified Lean geometry theorem. This is a proposed
implementation path for the existing genuine Chow-to-Betti obligation, not a new
claim about the general Hodge conjecture. It does not discharge the residue–Pham
comparison or the concrete rank certificates.

## 1. Use ordinary homology only

Let X be the smooth complex projective Fermat sextic fourfold. Its analytic space
is a compact, complex-oriented real eight-manifold. For each integral closed
surface Z of X, choose a projective resolution r: T → Z, with T a smooth connected
projective complex surface. Define

    b(Z) = (i_Z ∘ r)_* [T] ∈ H_4(X; Z).

Here [T] is the ordinary integral orientation class and i_Z is the inclusion.
No denominator is involved. This replaces the need to first implement a general
Borel–Moore fundamental class of a singular space. Smooth fundamental classes,
proper maps on ordinary singular homology, resolution and degree lemmas are still
required. The choices are classical, not claimed algorithmic.

For two choices T1 and T2, resolve the component of their fibre product dominating
Z, obtaining a smooth projective surface U with proper birational maps p_j to T_j.
Each p_j has topological degree +1: choose a point in the nonempty open set
where the map is an isomorphism, and use the orientation-preserving holomorphic
local chart. Therefore (p_j)_*[U]=[T_j]. Functoriality gives equality of the two
definitions of b(Z). This argument proves independence without defining singular
fundamental classes in the library.

Extend b linearly to the free abelian group of integral surfaces. The cohomology
class is PD_X(b(Z)) in H^4(X; Z), using the complex orientation of X. It is integral
by construction. Under the de Rham comparison and Poincare pairing, integration
against an off-type degree-four form is zero: its pullback to T has type (p,q)
with p+q=4 and either p>2 or q>2. Hodge decomposition and nondegeneracy of the
pairing then locate the class in (2,2). This is a separate classical Hodge-type
comparison, not a consequence of the rank certificate.

## 2. Proper pushforward multiplicities without singular orientation classes

For a proper morphism Z → Y between integral projective varieties, with Z of
complex dimension k, choose smooth projective resolutions. If the image has
dimension k, resolve the graph of the induced rational map from a resolution of
Z to a resolution of its image. The resulting smooth varieties have a proper
generically finite map of degree d, where d is the function-field degree.
Characteristic zero makes it generically separable; over a dense open set the
map has d sheets, each preserving complex orientation. Its ordinary top
homology pushforward multiplies the fundamental class by d.

If the image has dimension < k, the homology map factors through the image,
whose H_{2k} vanishes by the real dimension bound for triangulable complex
projective varieties. Hence the pushforward is zero. The algebraic proper
pushforward law is exactly the same degree/zero dichotomy
([Stacks, Tag 02R3](https://stacks.math.columbia.edu/tag/02R3)).
Together these establish functoriality of the construction on cycle groups.
The dimension-drop vanishing must be instantiated even though the *fundamental
class construction* no longer needs singular Borel–Moore theory.

## 3. Kill every principal divisor relation on X

Let W be an integral closed threefold in X and f ∈ C(W)^×. For constant f
the relation is zero. Otherwise form the closure of its graph over P^1 and
take a smooth projective resolution S of that graph. There are maps

    q: S → W  (proper birational),
    g: S → P^1 (nonconstant morphism),
    a = i_W ∘ q: S → X.

The two fibres D0=g^*(0), D∞=g^*(∞) are effective Cartier divisors with
their scheme multiplicities (not their reduced supports). On the smooth
threefold S the meromorphic function g has divisor D0−D∞. The proper
pushforward identity for principal divisors gives

    q_*(D0 − D∞) = div_W(f)

as integral cycles, including if W is nonnormal. This is the degree-one
case of the norm identity in [Stacks, Tag 02RS, Lemma 42.18.1](https://stacks.math.columbia.edu/tag/02RS).
Divisors contracted to a subset of dimension less than two contribute zero.

The single essential topological comparison is the Cartier-divisor class
formula on a smooth compact complex variety:

    b_S(D) = c1(O_S(D)) ∩ [S] ∈ H_4(S; Z).

On the left, resolve each prime surface of D and use the construction in §1,
with coefficients equal to the orders of vanishing. This formula is integral,
including for singular or nonreduced divisors. In a transverse complex disk
around a smooth point of each prime divisor away from other components, the
local degree of a section z^m times a unit is m. The global comparison requires
the integral Thom/Chern localization statement (or an equivalent relative
homology proof) including the lower-dimensional exceptional locus. **Do not**
replace it by the transverse reduced zero-set formula or assume a special fibre
is smooth.

Both O_S(D0) and O_S(D∞) are g^*O_P¹(1). Naturalness of c1 and the cap
formula yield b_S(D0)=b_S(D∞). Applying a_* and the degree/zero compatibility
of §2 yields b_X(div_W(f))=0 in ordinary integral H_4(X). Thus the free cycle
homomorphism kills the actual rational-equivalence subgroup, and PD_X ∘ b
descends to CH²(X) → H^4(X; Z).

Classical background: [Stacks, rational equivalence and functions](https://stacks.math.columbia.edu/tag/0AZH)
and [Topological Methods in Algebraic Geometry, Chapter 6](https://math.rice.edu/NewsEvents/Conferences/TAGS2017/ReadingTAGS2017/top_AG.pdf).
The construction above explicitly separates the divisor comparison from the
arithmetic closure; citing the usual Chow cycle-class theorem is not a kernel proof.

## 4. Diagonal equivariance and the cone

For an algebraic automorphism t of X, use the same resolution T with map
t ∘ i_Z ∘ r for t(Z). Then b(tZ)=t_* b(Z) by functoriality. Poincare duality
converts this to cl(tZ)=(t^{-1})^*cl(Z), with the inverse essential to the signed
action convention. This applies in particular to permutations and diagonal
sixth-root transformations.

For an explicit smooth degree-six divisor curve E on the Fermat sextic surface, a projective P¹-bundle
resolution of its cone is a smooth projective surface mapping generically
one-to-one to the cone. Its pushed fundamental class is already b(cone(E)).
An exceptional curve over the vertex contributes no dimension-two cycle.
For arbitrary signed combinations extend by integral additivity. This route
does not require dividing the cone by three. Identifying any of these pushed
classes with their signed primitive Pham period values is still required.

## 5. Reduce the formalization critical path

The cycle group and the Chow quotient should be kept separate. The geometric
spanning assertion can first target the image of the free cycle group (or the
explicit finite selected family) in integral Hodge cohomology. Surjectivity of
that map is already the assertion that every integral Hodge class is algebraic.
Once rational-equivalence invariance is formalized, the same surjectivity
passes to the Chow quotient by the quotient universal property. There is no need
to wait for the full Chow operations API before working on the primitive
evaluation comparison or the finite family spanning result.

Suggested Lean interfaces, each to be genuinely instantiated:

1. Smooth complex projective point space, compact oriented manifold and
   integral top orientation class. Top degree push for local-degree d.
2. Actual singular H_4 functor map, functoriality; resolution choices,
   common resolution, generically finite degree and dimension-drop vanishing.
3. Actual cycle group on integral closed surfaces, additive generator map b;
   independence of resolution; geometric automorphism covariance.
4. Integral Poincare duality, evaluation comparison, Hodge-type condition.
5. Actual divisor relations, graph resolution, fibre multiplicity and
   pushforward-by-norm theorem; integral c1/cap comparison from §3.
6. Quotient-lift to genuine Chow group, then instantiate the existing tame
   rank endpoint with actual signed evaluations and the actual Fourier
   annihilator. Verify every remaining rank block separately.

Items 1–5 use bona fide geometric objects and cannot be discharged by a record
of arbitrary groups and supplied equations. This route reduces required
infrastructure (no general singular Borel–Moore fundamental-class construction
is needed for this particular map), not the need for mathematical comparison.
The divisor cap comparison, singular dimension bound, resolutions, PD,
integral Betti identification and all signed residue comparisons remain open
in Lean. The sextic classical conditional result and the general conjecture
retain their previous status.


## Follow-up: integral divisor and finite evaluation proofs

The classical Cartier-divisor comparison (including singular supports and nonreduced fibre lengths) is now derived via localized Thom classes and supported Poincare–Alexander duality in [INTEGRAL_DIVISOR_THOM_COMPARISON.md](INTEGRAL_DIVISOR_THOM_COMPARISON.md). Its topology dependencies are still unqualified in Lean. A parallel [finite triangulation evaluation route](FINITE_TRIANGULATION_EVALUATION_ROUTE.md) replaces the arbitrary-rank PID subgroup step with finite projective splitting and actual chain comparison. These are reductions of the formalization burden, not claims that the genuine Chow map or signed Pham/residue comparison have been instantiated.
