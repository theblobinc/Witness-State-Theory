# Arithmetic-guided isogeny graph generator and signed Kalmár compression

Scope: a concrete non-Fermat fourfold over Q, with actual algebraic surfaces and
exact nonzero primitive pairings. This is a special-family positive control,
not a universal detector or a claim that signed combinatorics implies
algebraicity.

## 1. An explicit correspondence defined over Q

Let E and E' be the nonsingular projective closures of
```
E:  y^2 = x(x^2+x+1)
E': Y^2 = X(X^2-2X-3).
```
For y^2=x(x^2+a x+b) smoothness follows from b != 0 and a^2-4b != 0.
Both pairs (1,1) and (-2,-3) satisfy this. The projective point at infinity
is the identity. The standard rational two-isogeny is
```
phi(x,y)=(x+1+1/x, y(1-1/x^2)).
```
See Washington, *Elliptic Curves: Number Theory and Cryptography*,
2nd ed., section 8.6 (formula for a rational two-torsion point), or
https://math.berkeley.edu/~ltomczak/notes/Lent2023/EC_Notes.pdf,
section 16.1. The script directly verifies the polynomial identity
Y^2 = X(X^2-2X-3) in Q(E). The rational map extends uniquely to a
morphism of smooth projective curves. The x-coordinate map has degree
2, and the induced morphism sends infinity to infinity, so it is a
two-isogeny.

Generate psi_m = phi o [m] for m >= 1 using the generic chord/tangent
addition law on E. If [m]P=(R(x), y S(x)) for P=(x,y), computations are
in Q(x). For doubling use
```
l=f'(x)/(2f(x)); R=f(x)l^2-1-2x; S=l(x-R)-1,
f(x)=x(x^2+x+1).
```
For the next multiple use l=(S-1)/(R-x), R_new=f(x)l^2-1-R-x,
S_new=l(x-R_new)-1. The coefficient records give exact rational
functions for the graph. The generic graph is cut out by
```
V_X(x) X - U_X(x) = 0,
V_Y(x) Y - y U_Y(x) = 0
```
on the open of E x E' where V_X V_Y != 0, with U and V the numerator
and denominator records. Take its reduced projective closure
(equivalently, saturate the affine ideal by V_X V_Y, then close).
This is the actual graph of the morphism, not an inferred class or
a naive unsaturated denominator-cleared zero locus. The verifier does
not compute a global homogeneous Gröbner basis. Its exact identities,
the standard addition law and the extension theorem establish the
construction. Every certificate checks the coprime coordinate degree
m^2 for [m], then 2m^2 for psi_m.

## 2. Actual algebraic primitive detectors on a fourfold

Set A=E x E', X4=A x P^1 x P^1. Write F1=E x {0}, F2={0} x E',
G=Gamma_phi and G_m=Gamma_psi_m. The rational map formulas above
construct these curves over Q. Their intersections follow from the
graph/fibre formulas: G_m.F1=2m^2, G_m.F2=1,
G.G_m=2(m-1)^2 for m != 1 (the kernel of psi_m-phi);
G.G=0, since graph translation yields a disjoint translate.
Thus
```
delta=G-F1-2F2,
delta.F1=delta.F2=0,
delta^2=-4,
delta.G_m=2(m-1)^2-2m^2-2=-4m.
```
Let u,v be the hyperplane classes of the two P^1 factors and
H=3(F1+F2)+u+v the product polarization from cubic embeddings and
P^1 embeddings (Segre). Then
```
r=delta*(u-v), H*r=0, integral_X4 r^2=8.
Z_m=G_m x P^1 x {pt}, integral_Z_m r=-4m != 0.
deg_H Z_m=6(2m^2+1).
```
The class r is genuinely primitive and middle Hodge, already algebraic
as a rational combination of explicit supports. Every Z_m is an
actual algebraic surface. These certificates are not numerical period
fits. All six candidates detect the same residual direction; this
does not give six independent Hodge generators. General varieties,
additional Hodge directions and the degree-114 Fermat carrier
are not solved by this example.

## 3. Signed Kalmár compression without false exclusions

For n>=1 let W(n) be all ordered factorizations into integers d>=2
(empty word for n=1). Assign w=-phi_Euler(d) to each factor and
multiply along a word. The signed sum K_-(n) satisfies K_-(1)=1,
K_-(n)=-sum_{d|n,d>1} phi_Euler(d) K_-(n/d). Dirichlet convolution
gives phi_Euler * K_-=epsilon. Since phi_Euler=id*mu, inversion
gives K_-=1*(mu id), namely product_{p|n}(1-p), nonzero.

The candidate scheduler interprets a word d1,...,dk as
phi o [d1] o ... o [dk]. The independent elliptic group law proves
all words of product n define the *same* map phi o [n]. Merging
signed weights is therefore legitimate only after grouping this
identified graph; parity alone does not identify any geometric
maps and cannot prune a distinct support. The net signed coefficient
can be used to compress repeated graph candidates, but is not an
intersection pairing or a proof of nonzero projection. The
intersection certificate in section 2 is a separate gate.

The finite implementation enumerates all 949 ordered factor words
for n<=100, verifies the signed recurrence and product formula
against independent enumeration, and emits six explicit graph maps
(m=1,...,6). The candidate map degrees are 2, 8, 18, 32, 50, 72;
surface degrees 18,54,114,198,306,438; pairings -4,-8,-12,-16,-20,-24.
The number 114 here is a surface degree in a different fourfold; it
is not evidence for the Fermat degree-114 carrier.

## Replay

From lab root:
```bash
python3 src/hodge_isogeny_kalmar_generator.py --json-out /tmp/isogeny-kalmar.json
cmp /tmp/isogeny-kalmar.json witnesses/hodge-isogeny-kalmar-generator.json
PYTHONPATH=src python3 -m unittest -v src/test_hodge_isogeny_kalmar_generator.py
```
The witness stores exact rational coefficients and checks serialization.
Three unit tests are passed: six map certificates, 100 signed parity
checks, and rejection of four tampered certificate fields.
