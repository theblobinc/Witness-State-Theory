# Fermat-114: marked Pham-cycle trace realization of signed profile
Date 2026-12-30 Vancouver. Status: exact classical marked Betti comparison on three selected ordered orbits; not a Lean port, not geometric algebraicity or full leaf 92.

## Source and scope corrections
The source witness witnesses/fermat114-rank38-37.json (SHA256 000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e), and the existing FERMAT_SIGNED_PROFILE_CONDUCTOR_AUDIT.md, establish the conductor-3 quotient of the signed-profile arithmetic. We use classical Pham/Looijenga's Fermat homology presentation, not an invented geometric realization. The peer Kang existence note is superseded in that respect by Muse's FERMAT-114-KANG-EXISTENCE-ADJUDICATION-20261230.md: Kang's Corollary 3.2 is stated, but there is a documented gap, and the unconditional published algebraicity inference is not admissible. Our construction below is independent of Kang and gives no algebraic cycle support.

## Exact arithmetic
Let d=114, U=(Z/d)^*, K=Q(zeta_d), chi_3(u)=+1 if u=1 mod 3, -1 otherwise. The signed profile of a word a is p(a)_r=#(r)-#(d-r), r=1,...,56. Recomputing the supplied lambda on the actual witness for every u and each selected ordered representative a gives
   lambda(p(u a)) = 2 chi_3(u)
in all 108 cases (18 positive and 18 negative values per orbit). This refines the recorded +2 value on the representative, and makes the conductor-3 sign explicit. Sorted orbit labels exactly equal each member list. The signed-profile conductor audit already found conductor 3; the new use is to construct an explicit rational trace-functional on marked Betti cycles.

## Pham marking and rational Fourier coordinates
Let X be the complex degree-114 Fermat fourfold, G=(mu_d)^6/Delta, generators g_i multiplying the i-th coordinate by the fixed zeta. Adopt the classical primitive homology generator delta from Pham/Looijenga (E. Looijenga, Fermat varieties and the periods of some hypersurfaces, arXiv:1005.1733, Prop. 2.1 and Cor. 2.2; https://arxiv.org/abs/1005.1733 and https://webspace.science.uu.nl/~looij101/fermatperiod4.pdf). After a choice of affine chart and orientation this identifies primitive H_4(X,Q) with the Q[G] quotient by the six norm sums 1+g_i+...+g_i^(d-1). In particular every all-nonzero character has nonzero projection of delta. This is a marked rational topological class, not an algebraic cycle.

For selected ordered representative a, let E_a=|G|^(-1) sum_g chi_a(g)^(-1)g be its K-character projector; P_O=sum_{u in U} E_{ua} is the rational projector. Then z_O=P_O delta !=0 lies in rational primitive Hodge homology, since every character in O has type (2,2) by the balance checks. Write V_O=P_O H_4(X,Q). Each representative has a_0=1, so g_0 acts with all 36 primitive d-th roots as eigenvalues; its minimal polynomial is Phi_d. The map
    K -> V_O,   r(zeta) -> r(g_0) z_O
is therefore a Q-linear isomorphism. Distinct chosen O are direct summands; for any other character orbit and for the ambient hyperplane direction take the functional below to be zero.

## Galois obstruction and exact correction
Do NOT simply prescribe the rational signed integers +/-2 as literal values of a rational functional on E_{ua}delta: rational values are Galois-fixed but these signs are not; E_{-a}delta is conjugate to E_a delta. This would not descend.

Put gamma=zeta^38-zeta^76; gamma^2=-3 and sigma_u(gamma)=chi_3(u)gamma. Define an exact rational functional on the marked primitive orbit by
   ell_O(r(g_0) z_O)=Tr_{K/Q}(2 gamma r(zeta)).
Trace is rational and the map is well-defined because Phi_d is the minimal polynomial. After scalar extension from Q to K, the ordinary separable trace is the sum over the embeddings, so
   ell_O,K(E_{ua}delta) = sigma_u(2 gamma)
                        = gamma lambda(p(u a)).
Consequently the entire oriented 108-label signed profile now has an explicit Galois-compatible geometric realization as scaled Fourier evaluation. This realizes lambda only after a declared marking and the nontrivial cyclotomic normalization factor gamma, not by a canonical identification independent of chart or orientation. Neither the profile's many-to-one quotient nor the choice of marking is claimed to be functorial under arbitrary coordinate permutations. Distinct ordered orbit summands are not conflated with the multiset census.

For any selected O, define actual rational Betti class c_O=(g_0^76-g_0^38)z_O, corresponding to -gamma. Then
    ell_O(c_O)=Tr(2 gamma*(-gamma))=Tr(6)=216.
It is a primitive rational Hodge homology class. Taking ell=sum_O ell_O (zero on the remaining summands) gives the same positive value 216 on each c_O and 648 on their sum. These are actual rational Betti classes with prescribed periods, not simply formal signed profile vectors.

## Independent exact intersection check
The classical Pham/Looijenga pairing in dimension four has sign (-1)^(4*5/2)=+1 and group-ring value delta*delta=prod_{j=0}^5 (1-g_j). Since P_O is self-adjoint and idempotent, the norm of z_O equals the coefficient at identity of P_O prod_j(1-g_j). Equivalently q_O=|G|^-1 sum_{I subset {0,...,5}} (-1)^|I| c_d(sum_{i in I} a_i), with c_d the Ramanujan sum. Exact subset enumeration gives 152/114^5=1/126672012 for each selected orbit, nonzero and positive. Distinct P_O are orthogonal. As an additional check the norm of c_O is 3 q_O because |gamma|^2=3. The trace-period calculation above uses the trace, not a mistaken identification of ell with a scalar times PD(c_O).

For an explicit dual cohomology via the intersection form if desired, let w_a=prod_j(1-zeta^(a_j)); all factors nonzero, w_a conjugate invariant because six entries sum zero mod d. The pairing on r,s in the chosen K coordinates is |G|^-1 Tr(w_a r conjugate(s)). Thus dual homology vector has K coordinate s=-2|G| gamma/w_a, and its Poincare dual represents ell_O. No numeric transcendental period approximations needed.

## Classical smooth-divisor vanishing; formal and geometric boundaries
The functional is rational and zero outside pure primitive (2,2) components, so the corresponding rational cohomology class admits a closed real pure (2,2) harmonic representative eta on the smooth projective X. Pick a rational smooth singular chain representing c_O (classical smoothing). For every smooth divisor D in X, Picard rank one makes its line bundle ample and weak Lefschetz gives H^2(D,Q)=Q h_D. Pairing i^*eta with h_D equals deg(D) times its primitive pairing against h^2, hence zero. Poincare duality on D gives i^*[eta]=0, so all smooth rational 4-cycle periods in D vanish. A positive-period class could not be supported on a smooth divisor, as required.

The leaf's exact Lean AmbientForm/Chain/OffDiagonalTest definitions and representative-level smoothness, holomorphic lifts, extension and all-test integration obligations still require audit. Classical Hodge homology gives off-diagonal vanishing for closed cohomological tests; it does not by itself give vanishing on arbitrary nonclosed test forms if Lean allows such tests. The supplied signed-profile annihilation of four-word generators remains arithmetic: no identification of those separate-dimensional generators with actual support maps has been established. Proper algebraic support with nonzero period remains open in the lab pending independently verified geometric realization; Kang's proof gap prevents citing it as established. The universal leaf conjecture remains open.

## Exact replay (prod4; no external submission)
Run Python from lab root:
```python
import json,math,collections,hashlib
w=json.load(open("witnesses/fermat114-rank38-37.json"));d=w["degree"];U=w["units"];l=dict(zip(w["coordinates"],w["lambda"]))
def lam(a):return sum(l.get(x%d,0)-l.get((-x)%d,0) for x in a)
def ram(s):return math.prod((p-1 if s%p==0 else -1) for p in (2,3,19))
for O in w["exceptional_orbits"]:
 a=O["representative"]; vals=[lam([u*t%d for t in a]) for u in U]
 assert len(U)==36 and all(v==2*(1 if u%3==1 else -1) for v,u in zip(vals,U))
 assert {tuple(sorted(u*t%d for t in a)) for u in U}=={tuple(x) for x in O["members"]}
 norm=sum((-1)**m.bit_count()*ram(sum(a[i] for i in range(6) if m>>i&1)) for m in range(64))
 assert norm==152
 print(a,dict(collections.Counter(vals)),"norm",norm,"/",d**5)
assert 2*(2*ram(114)-ram(38)-ram(76))==216
print("108 character values match mod-3 sign; normalized rational c period 216; SHA",hashlib.sha256(open("witnesses/fermat114-rank38-37.json","rb").read()).hexdigest())
```
Observed all three norms 152/19254145824; all 108 character values correctly match mod-3 signs; c period 216. Source witness hash matches. This is a concrete marked classical Betti lift of the signed-profile values with a necessary normalization, not a proof of algebraicity or the universal problem.
