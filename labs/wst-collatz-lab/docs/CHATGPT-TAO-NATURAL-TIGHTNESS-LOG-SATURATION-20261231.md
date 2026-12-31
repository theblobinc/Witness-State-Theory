# Tao + ordinary basin densities: natural tightness and logarithmic saturation
2026-12-31 | independent follow-up to events 228843 and 228862 | conditional mathematics, not a qualification.

## 1. Eliminate Mazur from the component-density argument
Let T be ordinary Collatz, m(n)=min_{j>=0}T^j(n), B(a)={n:T^j(n)=a for some j>=0}, E_M={n:m(n)>=M}. Assume only the ordinary-map natural density existence conclusion reported by Valbuena, for every target a. (The natural density positivity and uniform numerical lower bound are separate conclusions.) The primary source for Tao is "Almost all orbits of the Collatz map attain almost bounded values", Forum of Mathematics, Pi (2022), https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/almost-all-orbits-of-the-collatz-map-attain-almost-bounded-values/1008CC2DF91AF87F66D190C5E01C907F ; it proves for every f(n)->infinity that {n:m(n)>f(n)} has logarithmic density zero.

Each E_M is the complement of the finite union of B(a), a<M. Intersecting basins are nested, so after choosing distinct maximal basins the union is disjoint. Thus E_M has natural density q(M). Whenever natural density exists, its logarithmic density is the same, by partial summation. The function q(M) decreases.

Suppose lim_M q(M)=ell>0. Take strictly increasing integers X_j->infinity such that the logarithmic mass of E_{j+1} in [1,X_j], normalized by H_{X_j}, is >=ell/2. This is possible by its logarithmic density >=ell. Define f(n)=j on X_{j-1}<n<=X_j, X_0=0. Then f(n)->infinity, but E_{j+1} intersect [1,X_j] is contained in {m(n)>f(n)} intersect [1,X_j]. The latter has logarithmic mass >=ell/2 along the subsequence X_j, contradicting Tao. Hence q(M)->0.

Consequences:
- All component-density existence and mass conservation results in CHATGPT-DENSITY-COMPONENT-RECIPROCAL-20261231.md follow with Tao + Valbuena ordinary natural density existence; Mazur is redundant. The reciprocal lower bound still needs Valbuena's uniform bound, but no Mazur.
- More broadly, Tao + existence of natural density of every finite bounded-hit set imply the natural-density almost-bounded statement: for arbitrary f(n)->infinity and fixed M, outside finitely many n the exception {m(n)>f(n)} is contained in E_M; upper natural density <=q(M)->0. This is a conditional implication, NOT an independent qualification of Mazur or Valbuena.
- Only natural density of the finite unions is needed, not full single-basin existence. This could be investigated as a weaker replacement input.

## 2. Logarithmic saturation
Let S be shortcut Collatz, F={n:never reaches 1}, C a residue modulo D=2^k, and H_X=sum_{n<=X}1/n. Use upper logarithmic density bar_l(U)=limsup_X H_X^{-1} sum_{n<=X,n in U}1/n. For any U, the even S-preimages contribute <=(1/2) sum_{y<=X/2,y in U}1/y. The odd preimages n=(2y-1)/3 give weight 3/(2y-1)=3/(2y)+O(1/y^2) and y<=(3X+1)/2. Since H_{cX}/H_X->1 for fixed c>0 and the error sum is bounded, bar_l(S^-1 U)<=2 bar_l(U). This iterates.

The exact periodic avoidance identity from the dyadic-saturation document gives logarithmic density (1-1/D)^m as well, since periodic sets have equal natural and logarithmic densities. Invariance of F implies
bar_l(F) <= (1-1/D)^m + ((D^m-1)/(D-1))*bar_l(F intersect C).
Thus one pure cylinder in logarithmic density suffices to imply bar_l(F)=0. A counterexample's predecessor basin has positive natural density by the reported ordinary positivity proposition (choose the counterexample or its successor 3n+1 if divisible by 3), hence the same positive log density, contradiction. No K_seed, no Mazur, no use of natural-density almost-all convergence. Logarithmic purity is a weaker premise, still not proved by Tao's almost-bounded theorem.

## 3. Finite certificates and actual bottleneck
Previous lower-density saturation lemma implies that a nonempty F has positive lower natural density intersection with EVERY fixed dyadic cylinder. Accordingly, for any fixed C, the following *unbounded family* of finite certificates suffices (assuming Valbuena positivity):
for every integer j>=1 there exist integers X>=j and t>=0 such that
# {n<=X : n in C and S^i(n) !=1 for all 0<=i<=t} <= X/j.
Indeed F intersect C is contained in every such residual, so lower density <=0 along X_j->infinity, contrary to the lower-density lemma. Conversely Collatz implies the family exists (take t large enough for a finite prefix). Use this as a precise finite-certificate target, not a finite proof. If the actual finite verified range is bounded by B, all certificates within that range merely replay known convergence and cannot demonstrate the unbounded quantifier.

For fixed t, the set that hits 1 by t is finite, because S(n)>=n/2 implies n<=2^t if S^i(n)=1 with i<=t. Hence natural AND logarithmic density of the fixed-window residual inside C equals 1/D, not zero. A limit over t after X->infinity gives a false diagnostic; the limits cannot be interchanged. Any numerical periodic-approximation score computed entirely below a verified cutoff is degenerate. Track censored first hit at t=t(X) explicitly; proving asymptotic control of this censored remainder (for an unbounded sequence) is still a genuine new global obligation. Tao's full-orbit almost-boundedness does not supply that control or convergence to 1.

## 4. Qualification
This removes an independent unrefereed dependency from BOTH density branches; it does not establish universal convergence or the pure-cylinder premise. Independently check and formalize the finite union identity, partial summation, diagonal tightness, and harmonic pullback. Keep Valbuena's ordinary-map existence and positivity claims separately typed and unqualified until the port/replay succeeds.
