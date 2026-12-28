# Prime and prime-power Hodge character classification

2026-12-28. Classical character-theoretic argument for the arithmetic
classification used by the Fermat fourfold lab. This is a paper proof
using an established analytic input, not a new Lean kernel qualification
or a novelty claim. The geometric interpretation is via the separate
classical complementary-pair and Aoki realization routes already
documented by the lab.

## Setup and analytic input

For m=p^k, p an odd prime, write G=(Z/mZ)^* and denote by [x]_m
the least positive residue of a nonzero residue. A word of even length
2r with entries in 1..m-1 is Hodge precisely when

    sum_i [u a_i]_m = r m   for every u in G.

Equivalently its centered sum, using f_m(x)=[x]_m-m/2, vanishes.
For every primitive odd Dirichlet character chi of conductor m,

    sum_{v in G} f_m(v) chi(v) = m B_{1,chi} != 0.

This is the classical nonvanishing of the first generalized Bernoulli
number for primitive odd characters, equivalently the functional
equation and nonvanishing at 1 of the associated Dirichlet L-function.
See H. Ichimura, *Nonvanishing of a certain Bernoulli number and a
related topic*, Acta Arithmetica 159.4 (2013), 375–386, introduction,
DOI 10.4064/aa159-4-6:
https://www.impan.pl/shop/publication/transaction/download/product/82820
(the reference also points to Washington, Cor. 4.4 and Thm. 4.9).
We use only this established nonvanishing, not Ichimura's stronger
special-case theorem.

## Fiber lemma

Let c(a) be the multiplicity of the unit residue a in the word,
and d(a)=c(a)-c(-a). For k>=2 let q=p^(k-1).
Every nonunit entry is divisible by p, so its centered residue
contribution as a function of u is periodic under reduction
G -> (Z/qZ)^*. Consequently the contribution

    H(u) = sum_{a in G} c(a) f_m(u a)

also factors through this reduction, since the total centered
sum is zero. If chi is a primitive odd character modulo m,
then its sum over each fiber of the reduction map vanishes. Hence

    0 = sum_{u in G} H(u) conjugate(chi(u))
      = (sum_{a in G} c(a) chi(a))
        (sum_{v in G} f_m(v) conjugate(chi(v))).

The second factor is nonzero by the analytic input. Thus the
chi-coefficient of c vanishes, and that of d vanishes as well
because chi(-1)=-1. For even characters the coefficient of d
vanishes by d(-a)=-d(a).

At prime-power modulus, the characters not factoring through
reduction modulo q are exactly the primitive characters of
conductor m. By character orthogonality and inversion, d itself
therefore factors modulo q: it is constant on each fiber.

For k=1 there are no nonunit nonzero residues. The same argument
with H(u)=0 eliminates every odd character (all are primitive
modulo p), and the even coefficients vanish by oddness. Therefore
d=0 at prime modulus, with no restriction on word length.

## Consequence 1: arbitrary prime degree, and all powers of p>=7

At prime modulus d=0 says exactly that the word is a multiset union
of complementary pairs (a,p-a). At prime-power modulus a nonzero
d on some unit fiber requires a positive fiber by oddness. Every
one of its p unit residues must occur at least once. Thus if
the entire word has fewer than p entries, d=0 on the units.

Remove all complementary unit pairs. Each removed pair contributes
m for every u, so the remainder is again Hodge. All remaining entries
are multiples of p; divide them and the degree by p. Surjectivity
of reduction of unit groups gives the Hodge condition at degree
q. Iterating proves the claim:

**Every Hodge word of even length less than p at degree p^k is
a union of complementary pairs. In particular, every six-word
at every p^k with p>=7 has this form.**

In dimension four these words are covered by the existing linear
cycle/complementary-pair construction. This is not a claim about
integral saturation or arbitrary composite moduli.

For odd m in this family, let n=(m-1)/2 be the number of
complementary pair types. The sorted six-word count is C(n+2,3);
the labelled count is

    720 C(n,3) + 180 n(n-1) + 20 n,

by considering three distinct pairs, one repeated pair, and one
pair repeated three times. These closed forms provide separate
checks of the prime and prime-power census.

## Consequence 2: powers of 5, complete six-word classification

At m=5^k, k>=2, let q=5^(k-1). If d is nonzero on the unit
residues, a positive fiber has 5 members. As there are only six
entries in total, its d-value must be 1 and no second distinct
positive fiber exists. Its five unit residues occur once each.
The sixth entry cannot be a unit: an additional unit would either
change one fiber coefficient or require an additional opposite
entry to preserve d. Equivalently the total number of unit entries
is 5 plus an even number, so it is exactly 5.

Take 1<=a<q with gcd(a,5)=1 to label that fiber. The five unit
entries are a+jq (j=0,...,4); the sixth is forced by the ordinary
sum modulo m to be [-5a]_m. Conversely, for a unit u, write r=[ua]_q.
The five transformed unit residues are r+jq in some order, with
sum 5r+10q; the last is 5q-5r. Their total is 15q=3m.
Thus this is exactly the grade-3 standard Aoki 5-word with its
sixth residue.

If d=0, remove complementary unit pairs and descend as before.
A word of length at most four cannot support a nonzero unit
fiber, so is fully paired by the fiber lemma. A remaining
six-word can be a standard word at a lower level, multiplied
by the appropriate power of 5. At prime level it is paired.
Hence every Hodge six-word at degree 5^k is either fully paired
or a coordinate-power scaling of a standard six-word at
degree 5^j, 2<=j<=k.

Such a standard word has neither a vanishing pair nor a
zero-sum triple: reducing the unit entries modulo q, pairs of
units have residue 2a, triples of units 3a, and triples
containing the sixth entry have residue -3a; all are nonzero
modulo q. A pair involving the single nonunit is also nonzero.
The unit group acts transitively on the set of admissible a,
and different effective degrees have different gcd with m.
Thus there are exactly k-1 indecomposable Galois-permutation
orbits at degree 5^k: one for each effective degree 5^j.

The orbit at effective degree 5^j has phi(5^(j-1)) sorted
multisets, each with six distinct entries. Summing yields

    indecomposable multisets = 5^(k-1)-1
    indecomposable labelled directions = 720(5^(k-1)-1).

The Aoki realization and coordinate-power descent cited in
the earlier lab note apply to these standard words; the above
is a character classification, not a new geometry theorem.

## Computation cross-checks and next work

The packed census independently found all 45 odd primes through 199
fully paired. It found zero indecomposables at 49, 121, 169, 289
and one at 25, two at 125. The closed forms agree with every relevant
available prime and prime-power census row. In particular the three
requested squares have 25,276,800, 69,861,120 and 354,597,120
labelled directions respectively, all complementary-pair directions.

The proof uses only primitive odd-character nonvanishing and finite
character orthogonality. It does not rely on the finite census.
It narrows the remaining six-word arithmetic problem away from
prime degrees and prime powers p>=5. Moduli having multiple prime
factors or powers of 2 and 3 require additional arguments.
