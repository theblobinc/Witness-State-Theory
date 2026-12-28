# Effective fields for the degree-114 Fermat orbit classes

This note specifies number fields via class field theory and reduces their
common defining field to three explicit radicals and ONE quadratic
class-field factor. The latter has an explicit radical candidate tested at
many primes, but **not proved** to be its defining polynomial. The degree
and field descriptions below are statements about cohomology stabilizers
over K. Existence of algebraic representatives over those fields uses
the prior paper-level geometric proofs and Galois corestriction. We do
not claim to have found equations for the exceptional cycles themselves.

## 1. Normalization for the all-plus Fermat hypersurface

Let m=114, K=Q(zeta_m)=Q(zeta_57), [K:Q]=36. If P is a prime of K
away from m, let q=N(P), and chi_P:F_q^* -> mu_m be the power residue
symbol, defined by chi_P(x) mod P = x^((q-1)/m). Here q is always 1 mod m.
Let psi be a nontrivial additive character and G(a) the ordinary
Gauss sum sum_{x != 0} chi_P(x)^a psi(x). In particular G(0)=-1.

For a length-(2k+2) character word w having all entries nonzero,
sum of entries zero mod m, and Hodge age k+1 at every unit, the
normalized Jacobi character at P is

    j_w(P) = product_{a in w} G(a) / q^(k+1).

Why this sign and denominator? The all-plus projective equation on
the diagonal quotient torus is t_1+...+t_N=0. Put t_N=1 and use additive
Fourier orthogonality on t_1+...+t_(N-1)=-1. The weighted sum is
(q^-1) product_{a in w} G(a); the zero Fourier term vanishes and the
nonzero terms give the last Gauss sum because sum(w)=0 mod m. The
middle cohomology Frobenius eigenvalue has the trace-formula sign
(-1)^n with dimension n=N-2; here n=2k is even. The Tate twist divides
by q^k. Interchanging the convention for action versus pullback or
Frobenius versus its inverse conjugates/inverts the character (and
does not alter the kernel or its degree). There is no unexplained
extra minus sign. For the carrier interpreted on the product of two
threefolds, each odd middle trace sign is negative but their product
is positive, with q^-2 in the product before its Tate twist by q^-3;
the same normalized formula results.

Weil's Jacobi-sum Hecke character theorem gives a character on ideals
of K prime to m with conductor dividing the ideal (m^2), and infinity
type given by the unit ages minus one. The balanced Hodge condition
makes this infinity type constant k, canceled by the norm twist q^-k.
Thus j_w is a finite-order class-field character of ray modulus
(m^2)=(12996) in O_K. Its values are roots of unity in K, hence in mu_114.
This describes an actual G_K representation, not a character Galois
orbit permutation. For an eigenspace decomposition one can use coefficients
Q_l(zeta_m), l away from m; the characters at all embeddings are
conjugate, so their kernels coincide. The Frobenius and Hecke
character formulas agree (up to inversion convention) by the
classical Fermat diagonal-eigenspace calculation and Chebotarev.
The one-dimensional eigenspaces have no ambient Tate summand.

References:
- A. Weil, Jacobi Sums as Groessencharaktere, Trans. AMS 73 (1952), 487--495,
  https://www.jstor.org/stable/1990804.
- H. Miki, On the conductor of the Jacobi sum Hecke character, Compositio
  Math. 92 (1994), 23--40, p. 24 explicitly recalls Weil's m^2 bound,
  https://www.numdam.org/item/CM_1994__92_1_23_0.pdf.
- M. Watkins, Jacobi sums and Groessencharacters, Publ. Math. Besancon
  (2018), 111--122, section 4.3,
  https://www.numdam.org/article/PMB_2018____111_0.pdf.
- T. Shioda and T. Katsura, On Fermat varieties, Tohoku Math. J. 31
  (1979), 97--115, https://doi.org/10.2748/TMJ/1178229881.

## 2. Exact order and minimal field over K

The replay calculates j_w at split primes via exact integer
arithmetic in Z[X]/Phi_114. At p=229, g=6 primitive root, choose
P=(p,zeta-g^2). The exponents of zeta in j_w are:

                  beta    carrier   seed1    seed2   seed3    rho
    p=229           85         61       7       31      43     41
    p=457           64         58      16       22      82    110
    p=571           64         22     106       52      40      2

Every exponent at 229 is prime to 114. The representation's image
is therefore the ENTIRE mu_114 for each listed word, not a proper
subgroup. The unique fixed field of its kernel within the ray class
field K_(12996) is a cyclic extension E_w of degree 114 over K, degree
4104 over Q. This is an exact (algorithmically specified) field,
not a minimal polynomial. Distinctness of the five E_w for beta,
carrier, seed1, seed2, seed3 follows already from three rows:
equal kernels would imply j_v=j_w^u for one unit u mod 114;
the finite check rules out all such u for each pair.

The rational orbit has dimension 36. The rational projector defined by
the orbit sum of diagonal graph projectors is defined over K. A nonzero
projected rational vector has all its embedding components nonzero
because they are permuted transitively by coefficient Galois.
Under G_K, each component has the character or one of its conjugates,
and each has the same kernel. In particular NO nonzero vector in the
projected Tate-twisted orbit is fixed by all of G_K. A nonzero algebraic
cycle class in that rational orbit (over a field containing K) requires
the field to contain E_w; this is a constraint on the projected class,
not on the individual defining equations of a particular cycle.
It does not rule out fields not containing K whose compositum with K
contains E_w.

## 3. Reduce the joint field to three explicit radicals and one quadratic character

Write beta=(39,80,109,5,108,1,43,103,82,25,32,57).
For d=2,3,19 define S_d(a) to have progression a+j*m/d (0<=j<d),
last entry -d*a mod m, and an additional entry 57 when d=2. Only
admissible nonzero entries are included. All these are balanced.

The Davenport--Hasse **product** relation (as distinguished from the
lifting relation) for ordinary Gauss sums with phi of exact order d is

    prod_{i=0}^{d-1} G(chi^a phi^i)
      = G(chi^(da)) chi^(-da)(d) prod_{i=1}^{d-1}G(phi^i).

The omitted trivial Gauss sum is -1 and cancels the conventional
leading minus sign in the full formula. Combined with
G(a)G(-a)=q*chi^a(-1), this gives
j_{S_d(a)}=chi(d)^(-da)*chi(-1)^(da) for odd d and
j_{S_2(a)}=chi(2)^(-2a)*chi(-1)^57. For a cancelled complementary
pair (x,m-x) the multiplier is chi(-1)^x in the normalized product.
All identities hold at every prime P away from m and use the same
multiplicative character. Hence they are identities of Hecke
characters, not guesses from finitely many Frobenius values.

The exact solver-independent replay finds/checks that 2 beta has the
same antisymmetric residue multiset as the sum of 18 standard words:

    S_2(a) for a=1,3,13,15,25,30,37,43,46,49,51,52;
    S_3(a) for a=1,4,5,25,27;
    S_19(2).

The receipt supplies the signed complementary-pair differences,
including the half-residue correction. The sign exponent is even;
the net exponents of 2,3,19 are -730,-186,-38 modulo 114.
Consequently

    j_beta^2 = chi(2)^68 chi(3)^42 chi(19)^76.

Let R_beta = 2^34 * 3^78 * 19^38. This is a rational square;
j_beta / chi(R_beta) is quadratic, and chi(R_beta) has odd order,
so the quadratic character is exactly Theta=j_beta^57. It is nontrivial
by p=229. Let E_Theta be the unique quadratic subfield of K_(12996)
cut out by Theta. This is an exact effective class-field definition
of the ONE outstanding quadratic polynomial, rather than an
unspecified number field.

For the direct carrier and seed bridges from the preceding pass,
all the supplemental surface words are S_2(a) or S_3(a).
The replay checks their literal multiset relations and computes

    j_w = Theta * chi(R_w)

where R_w=(-1)^s 2^a 3^b 19^c with the following exact exponents:

    word      s     a     b     c
    beta      0    34    78    38
    carrier   0    22    78    38
    seed1     1   100     3    38
    seed2     1    22    51    38
    seed3     1    22    39    38
    rho       1    32    99    76

Every R_w is a square in K: the exponents of 2 and 19 are even,
and the odd exponent of 3 comes with a minus, while sqrt(-3) is in K.
Thus chi(R_w) has order dividing 57. It has exact order 57 by
the primitive values above. Since the quadratic and odd-order
factors have coprime orders, the kernel field is **exactly**

    E_w = E_Theta * K(R_w^(1/57)).

Why exponent 1/57? If R_w=r_w^2 in K, its 114th-root Kummer field
equals the 57th-root field of r_w; the latter equals the 57th-root
field of R_w since gcd(2,57)=1. Hence this is not a claim that the
full order-114 radical is rational. The table supplies explicit
polynomial X^57 - R_w for the odd factor.

For the joint field, reduce the rational radicand exponents modulo 3
and 19, since the 57th-root field decomposes into the third- and
nineteenth-root fields. Modulo 3 they lie on the single line
generated by (1,0,2); modulo 19 they span the plane of (2,3) exponents
with 19 exponent zero. The sign is a 57th power and immaterial.
In particular the joint field is contained in
    F = E_Theta * K(722^(1/3), 2^(1/19), 3^(1/19)).
The three split-prime rows have vector rank 1,1,2 modulo 2,3,19;
therefore the common image has size at least 2*3*19^2=2166.
The stated compositum has degree at most that product over K,
so equality holds. Thus the degree of the joint field of the six
projected orbit classes over K is **2166**, and over Q is 77976.
These are exact, not merely a huge ray-class degree bound.

Reference for the product relation: H. Cohen, Number Theory I:
Elementary and Algebraic Methods, GTM 239 (2007), Theorem 3.7.3;
S. Lang, Cyclotomic Fields I and II, Davenport--Hasse distribution
section. The replay includes no reliance on floating approximation
to a root of unity or on integer optimizer output.

## 4. Candidate polynomial for the outstanding quadratic factor

Define
    delta = product_{a in {1,2,8,9,10,13,14,15,16,17,38}}(1-zeta^a).
The exact test at every one of the 36 embeddings over every rational
prime p=1 mod 114 below 10000 (32 primes; 1152 primes of K)
agrees with Theta: delta is square in F_p exactly when j_beta^57=1.

This is a **candidate**, not a proof E_Theta=K(sqrt(delta)). The
factorization shows delta is a unit away from 3,19 and at primes
above 2; each factor has norm either a prime supported at 3 or 19,
or 1, since none of the listed root orders is a power of 2.
At odd places a quadratic character has conductor exponent at
most 1; at primes over 2, K/Q is unramified, and a quadratic
extension obtained from a unit has conductor exponent at most 2.
Thus both quadratic characters are in the same ray class group of
modulus (12996). To prove/deny the candidate one can compute the
ray class group with certified number-field software, obtain exact
prime ideal generators, and compare the two signs on those generators
(using finite-field Gauss products also at nonsplit rational primes).
A finite set of test primes without generation proof does not suffice.
We did not execute that ray class group computation or compute an
absolute defining polynomial. The exact class-field definition of
E_Theta is independent of this candidate.

## 5. Rational cycle descent and remaining equation gap

Suppose the previous geometric argument proves the rational orbit
spanned by algebraic cycles over C. Spread the cycles out and
specialize to algebraic-number coefficients while preserving their
Betti classes. Apply the K-defined rational orbit graph projector,
so that the resulting cycle has class exactly in the orbit. It
can be taken over some finite L containing E_w (enlarge to a
normal extension of E_w if necessary). Its cycle class after the
Tate twist is fixed by G_(E_w) from the preceding calculation.
Then the normalized pushforward (1/[L:E_w]) Tr_{L/E_w}(Z)
is a rational cycle defined over E_w with exactly the same
class by comparison and corestriction. It is not necessary to
average over Gal(E_w/K); that WOULD kill the projected classes.
This also works for all six target classes over F.

Consequently these fields suffice for algebraic cycle classes
conditional on the algebraicity theorem, even though no geometric
representative was explicitly enumerated in this work. A trace
may have rational coefficients and reducible support, so no claim
is made that an irreducible representative itself descends to E_w.

An effective but extremely expensive fallback equation search is now
well-specified: enumerate homogeneous ideals over E_w (after computing
its exact defining polynomial), filter pure middle-dimensional
cycles in the Fermat variety by Groebner/Hilbert methods, project
their classes using the rational diagonal graph cycle, and use the
intersection degree of the primitive projected class with itself.
The rational projector is orthogonal for the cup pairing (inversion
of characters preserves the rational orbit), and the primitive
(p,p) pairing is sign definite by Hodge--Riemann, so a nonzero
self-intersection is equivalent to nonzero projected class.
Algebraicity and descent guarantee some term in this enumeration
works; no degree bound or actual enumerated witness is claimed.
This argument is not an algorithmic solution of Hodge in general:
termination depends on the previous proof of algebraicity.

Replay:
    python3 src/fermat_114_jacobi_fields.py
