# Actual projective permutation action and cross-chart Pham naturality

**Status (2026-12-28 UTC):** a classical deduction from explicitly named
geometric comparison theorems, plus an **unqualified** Lean draft of actual
coordinate-permutation maps. No peer-owned geometry drafts or rank jobs
were changed. None of the following is a new kernel qualification.

## Actual homogeneous maps

Let (X\subset\mathbb P^5_\mathbb C) be the smooth sextic
(F(x)=\sum_i x_i^6=0). For an index permutation (p\) define

~~~text
P_p(x)_i = x_{p(i)}
D_s(x)_i = zeta^(s_i) x_i
~~~

They preserve (F), the nonzero homogeneous locus, and scalar-orbit
equivalence, so they descend to holomorphic automorphisms of (X).
Their inverses are (P_{p^{-1}}) and (D_{-s}). The maps are continuous
on the actual projective quotient, not assumed abstract automorphisms.
For the displayed indexing convention (P_q P_p=P_{p\circ q});
in category-theoretic order (P_p\mathbin{;}P_q=P_{q.\mathrm{trans}\,p}).
They are complex-orientation preserving, independently of the sign of
the coordinate permutation. The permutation sign below comes from
the residue volume form and the orientation of the Pham generator,
not from reversing the real orientation of (X).

The standalone [HodgeFermatPermutationAction draft](../lean/drafts/HodgeFermatPermutationAction.lean)
imports only the actual projective-space/singular-homology construction
HodgeFermatSingularBetti. It implements the maps, composition and inverse
and their induced integral homology and evaluation-dual maps; it does
not implement the residue theorem or the Pham classes. No source-bound
terminal compile receipt is available, so its inventory contribution
is zero.

## Cross-chart action on the actual integral Pham classes

Let (S_g) be the oriented inverse-action Pham generator (S_-)
translated by (g\in G=(\mathbb Z/6)^6/\mathrm{diag}), with last
coordinate rebased to zero. This is the orientation convention
established for the linear signed comparison, rather than the earlier
positive-action word. The following route avoids assuming that a
permutation moving the distinguished affine chart preserves that
chart's particular polyhedron.

Use the **full primitive residue basis**, not just the middle-Hodge
characters. For (0\le e_i\le4), set (a_i=e_i+1), and assume
(\sum_i a_i=0\pmod 6). These are the 2,605 primitive characters,
including all pole orders; the primitive middle cohomology over
\(\mathbb C\) is spanned by the corresponding Griffiths residues.

The classical period theorem, in the fixed orientation convention,
has the following form for these characters:

\[
\langle \omega_e,S_g\rangle
 = C(a)\,\zeta^{\sum_i a_i g_i}.
\]

Here (C(a)) is a common chart-orientation factor times the
Gamma/root-difference product and the pole-order normalization.
In particular (C(a)) is invariant under permutations of the six
entries of (a); the pole order is determined by (\sum_i a_i).
This follows from Braun--Fortin--López García--Villaflor,
[JHEP 06 (2024) 046, §2.4 Eq. (2.27)](https://doi.org/10.1007/JHEP06%282024%29046),
with the residue basis in §2.1. The orientation of (S_-) is matched
to the linear intersection convention in
[Degtyarev--Shimada, Theorem 2.2](https://arxiv.org/abs/1405.4683);
the integral generation/primitive identification is the separate
Pham comparison in [Looijenga, §2](https://arxiv.org/abs/1005.1733).
A uniform shift in all six labels changes no period because
(6\mid\sum_i a_i).

For the above coordinate map the pullback is exactly

\[
P_p^*\omega_e
 = \operatorname{sgn}(p)\,\omega_{e\circ p^{-1}}.
\]

Indeed the homogeneous volume form changes by the determinant of the
permutation matrix, and (F) is invariant; the residue commutes with
automorphism pullback. Consequently, by evaluation naturality and
the symmetry of (C(a)),

\[
\begin{aligned}
\langle\omega_e,(P_p)_*S_g\rangle
 &= \langle P_p^*\omega_e,S_g\rangle\\
 &= \operatorname{sgn}(p) C(a)
    \zeta^{\sum_j a_{p^{-1}(j)}g_j}\\
 &= \operatorname{sgn}(p) C(a)
    \zeta^{\sum_i a_i g_{p(i)}}.
\end{aligned}
\]

Define (g'_i=g_{p(i)}-g_{p(5)}\pmod 6). Its last coordinate
is zero, and the last expression is precisely the period of
(\operatorname{sgn}(p)S_{g'}). The original Pham cycle is primitive,
so its evaluation against (h^2) vanishes; this remains true after
(P_p) because projective automorphisms preserve the hyperplane class.
The same vanishing holds for (S_{g'}).

The classical full primitive-residue basis together with (h^2)
spans (H^4(X,\mathbb C)). Perfect complex evaluation therefore
identifies the two homology classes after tensoring with (mathbb C).
The integral homology group (H_4(X,\mathbb Z)) is torsion-free
by the classical Lefschetz/Poincaré duality comparison, so the equality
holds in actual integral homology:

\[
\boxed{(P_p)_*S_g=\operatorname{sgn}(p)S_{(g\circ p)-g_{p(5)}}.}
\]

This proves the cross-chart action on homology, conditional on the
stated all-character period and homology comparison theorems. One
does not need to identify the cross-chart polyhedra as literal
singular chains. It would not suffice to test the 1,751 Hodge
characters alone, since those do not separate all primitive
homology. It is still not an internally formalized version of
the stated comparisons.

## Actual named algebraic cycles and the source descriptor

For a geometric automorphism (A), the inverse image of a pure
closed cycle (Z) has the same generic multiplicities (an
isomorphism identifies the generic local rings). Its cycle-class
naturality gives (\mathrm{cl}(A^{-1}Z)=A^*\mathrm{cl}(Z)).
Equivalently, evaluating on the actual singular class,

\[
\langle\mathrm{cl}(A^{-1}Z),S_g\rangle
 = \langle\mathrm{cl}(Z),A_*S_g\rangle.
\]

A cycle descriptor (p,s) in `fourfold_cold_replay.py` uses the
inverse-image map (A=P_{p^{-1}}\circ D_s). On the labels, first add
the phases, then undo the permutation and rebase the last coordinate.
The preceding theorem gives exactly:

~~~text
sign(p) * v_Z( ((g+s)_{p^{-1}(i)} - (g+s)_{p^{-1}(5)})_{i<5} )
~~~

for the primitive signed period. This is the convention in
`transform` and the source action in `bind_signed_profiles.py`.
The hyperplane degree is unchanged, but the reference-plane pairing
is **not** presumed invariant under moving the cycle alone; it is
checked independently in the reference-plane package.

There is also an equation-level compatibility with the actual
complete intersections. If the ordered six factors of (Z) are
(H=(f_1,g_1,f_2,g_2,f_3,g_3)) with (F=\sum f_i g_i), the
inverse-image scheme is cut by the pulled-back factors. Their
Jacobian determinant obeys the chain rule

\[
D_{A^{-1}Z}(x)=\det(A)D_Z(Ax).
\]

Since this (A) is a permutation of coordinates composed with
diagonal roots, the Jacobian ideal ((x_0^5,\ldots,x_5^5)) is
preserved, so reduction of this equality in the Jacobian ring
is legitimate. In the explicit exponent convention its coefficient
has the permutation determinant sign and the phase
\(\zeta^{\sum_i(e_{p(i)}+1)s_i}\) on the permuted exponent
\((e_{p(i)})_i\). This is the differential factor in
`coefficient_transform` (the (+1) is essential), not an arbitrary
signed numerical convention. The complete-intersection residue
interpretation still uses
[Villaflor Loyola, Theorems 1.1--1.2](https://arxiv.org/abs/1812.03964)
at their stated cycle hypotheses, including scheme multiplicities.

## Formal next gate

The draft constructs actual continuous projective automorphisms and
maps on integral singular homology and its evaluation dual. To turn
the boxed equality into a Lean theorem, the project needs the
actual (S_-) classes, the full primitive residue comparison, UCT /
Poincaré duality and injectivity of integral-to-complex evaluation.
To connect a genuine cycle class instead of its supplied residue
formula also requires actual Chow/Betti functoriality and orientation
fundamental classes. No Rank, purity, gluing, Chow surjectivity or
general Hodge obligation is declared discharged by this note.
