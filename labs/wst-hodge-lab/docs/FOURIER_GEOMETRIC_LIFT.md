# Integral Fourier orbit lifts and the hyperplane kernel

This note supplies the missing integral descent mechanism in the constructive Fourier
annihilator route. It is deliberately **relative** to the actual cycle-to-period
comparison and the finite character support calculation. It is not a formal proof of
the Hodge conjecture, nor a claim that cycles are defined over the rationals.

## 1. Reconstruct a cycle with integer coefficients, not a divided class

Let (C=Z^2(X)) be the free abelian group of codimension-two algebraic cycles
(on the smooth complex Fermat sextic (X)); let (A) be its integral Hodge lattice
and (mathrm{cl}:C	o A) its additive cycle class map. Let (e:A	omathbf Z^G)
be the actual primitive Pham evaluations, where (G=(mathbf Z/6)^5).
All physical vectors used in the certificate are primitive evaluations of
actual cycles (Z_j), and the diagonal orbit members (tZ_j) are themselves
actual algebraic cycles over the same field of definition. No rational
coefficients in (C) are permitted in this argument.

Use (S=mathbf Z[zeta]), (zeta^2=zeta-1); it is a rank-two free abelian
group with unique coordinates (u+vzeta). The map
[
  ho:Slongrightarrow mathbf Z,qquad ho(u+vzeta)=u
]
is an **additive** retraction of the usual integer embedding. It is not a ring
homomorphism: for example (ho(zeta)^2=0) while (ho(zeta^2)=-1).
For each actual integer period vector, however,
[
  ho(c n)=nho(c)qquad(cin S,ninmathbf Z).
]
Consequently a finite expression
[
 sum_{j,t} c_{jt}, e(mathrm{cl}(tZ_j))=m,e(a)
 quad	ext{in } S^G,qquad minmathbf Z, ain A
]
immediately produces the **actual integral algebraic cycle**
[
 W=sum_{j,t}ho(c_{jt}),tZ_jin C
]
with (e(mathrm{cl}(W))=m e(a)).

This is stronger than Galois averaging: there is no factor of two from taking
the trace, no division, and no assumption that a field automorphism commutes
with a geometric cycle-class map. For the integral Hodge statement over
(mathbf C), this suffices; rationality or arithmetic field of definition of
the resulting cycle would be a different problem. Diagonal automorphisms
still have to act on **genuine cycles** with the certified period-shift signs,
not only on computed vectors.

## 2. Explicit Fourier identity and multiplier

Write the unnormalized Fourier coefficient and orbit projection as
[
 C_chi(f)=sum_{tin G}chi(-t)f(t),quad
 U_chi(f)(g)=sum_{tin G}chi(-t)f(g+t).
]
Then (U_chi(f)=chi C_chi(f)) by a permutation of the finite sum, over
(S) itself. For each character in the middle Hodge support, take its
certified actual seed (f_chi=e(mathrm{cl}(Z_{j(chi)}))) and its
principal-ideal quotient (q_chiin S), so
(q_chi C_chi(f_chi)=2592). Let (f=e(a)) be an arbitrary actual
integral Hodge evaluation vector. Assuming its Fourier support is the
certified set, unnormalized dual orthogonality gives
[
 egin{split}
  2592,|G| f(g)
   &= sum_chi C_chi(f) q_chi U_chi(f_chi)(g) \\
   &= sum_{chi,t} C_chi(f)q_chichi(-t) f_chi(g+t).
 end{split}
]
All coefficients on the right are elements of (S). Applying (ho)
entrywise gives an explicit integer combination of actual translate cycles
with primitive evaluation (20,155,392,f), since (|G|=7776). This
uses precisely the already computed principal-ideal multiplier, and does
not double it. It also works if the projected arithmetic identity is
presented directly rather than recomputed by Fourier inversion.

The implementation separates: (a) finite Fourier algebra, (b) the actual
diagonal orbit/period shift identity, (c) the integer projection and cycle
representative. This update proves the general mechanism (c); (a)'s concrete
orthogonality and (b)'s genuine geometric binding are still required.
No new numerical principal-ideal coefficient checks are claimed here.

## 3. The hyperplane correction has no hidden divisibility

Let (h=h^2in A) be the class of the actual intersection of two hyperplanes.
With (Psubset X) a degree-one linear plane, (langle h,Pangle=1).
If the primitive evaluations of (xin A) vanish, the signed integral
Pham comparison and rational Poincare duality imply (x=q h) in rational
cohomology, for some (qinmathbf Q). Evaluating on (P) gives
(q=langle x,Pangleinmathbf Z). The integral lattice embeds in
rational cohomology (torsion-free in this case); hence the equality holds
integrally and
[
 ker e=mathbf Z h.
]
This needs no assertion of an orthogonal **integral** splitting.
When (e(m a-mathrm{cl}(W))=0), choose the integer
(k=langle ma-mathrm{cl}(W),Pangle) and obtain
[
  mathrm{cl}(W+kH^2)=m a.
]
The corrected cycle is in (C); pass to Chow only after proving
rational equivalence invariance. The geometric Fourier annihilator is
therefore the precise inclusion (20,155,392 Asubseteqmathrm{cl}(C))
under the four explicitly named geometric inputs:

1. actual integral cycle classes and primitive evaluation map;
2. the actual diagonal translate shift formula;
3. Fourier support for all rational Hodge classes and the certified
   concrete orthogonality/principal-ideal identities;
4. the primitive kernel comparison and degree-one plane evaluation.

## 4. Relation to projective gluing and purity

For this particular sextic explicit cone one can bypass a global blow-up
pushforward. In the homogeneous ambient polynomial ring, the cone is cut
by the linear embedding of its containing hyperplane and the two pulled-back
base equations. After imposing the linear relation the remaining polynomial
ring is the base homogeneous ring with one free vertex coordinate. Flat
polynomial extension preserves regular sequences; the hyperplane equation
is a nonzerodivisor and the two base equations form a regular sequence.
Thus the three homogeneous equations form a regular sequence, and their
projective zero scheme is a complete intersection. Its fundamental cycle
uses the actual scheme multiplicities. This classical argument is already
consistent with EXPLICIT_INTEGRAL_SPANNING; it does not assert that the
global relative Proj gluing is formalized. For this finite family the
residue comparison for complete-intersection type cycles is sufficient,
so the global blow-up/pushforward construction can proceed independently.

New Lean work: HodgeFourierGeometricLift formalizes additive coefficient
retraction, the representative profile and correction, and the conditional
primitive-kernel integrality statement. A source-bound successful
compilation receipt is required before these statements qualify. The
geometric identifications remain explicit hypotheses.
