# Uniform chain-chart and covering-configuration verifier

This generalizes the exact degree-114 B and four-curve method to arbitrary
degree and base dimension. It is a sufficient certificate method, not
a uniform Hodge conjecture proof. See rStation report
[117](https://rstation.ai/problems/hodge_conjecture/papers/117), sections 2–4,
for the cyclic-cover construction; the extension below keeps the same
log-canonical and acyclic-root arguments in every dimension.

## 1. Chain chart for a diagonal quotient

Let m>=2, n>=1, and a=(a_1,...,a_{n+2}) be a residue word with every
entry nonzero, total sum divisible by m, and gcd(m,a_1,...,a_{n+2})=1.
Reorder a so partial sums S_j=a_1+...+a_j for j=1,...,n+1
are nonzero modulo m. This is a hypothesis, not asserted possible
for every word.

On the Fermat torus set z_i=x_i^m after normalizing x_{n+2}=1;
1+sum z_i=0. The invariant field under the kernel of a is generated
by z_i and t=prod x_i^{a_i}, with t^m=prod z_i^{a_i}.
Set A_j=z_1+...+z_j and u_j=-A_j/z_{j+1}, j=1,...,n.
Starting at A_{n+1}=-1, recover
z_{j+1}=A_{j+1}/(1-u_j), A_j=-u_j*z_{j+1}.
The rational inverse proves birationality of the base chart.

Substitution gives
    t^m=epsilon * prod_j u_j^{S_j}(1-u_j)^{-S_{j+1}},
    epsilon=(-1)^((n+1)*a_1+sum_{j=1}^n (n-j+1)*a_{j+1}).
The triple at zero,pole,one in factor j is
(S_j mod m,a_{j+1},-S_{j+1} mod m).
Permuting zero, pole, one by a Mobius map changes only the exponents
by multiples of m and the sign after reduction. The script records the
actual exponent differences and rational generator multiplier, keeping
the sign over Q (or absorb it over Q(zeta_{2m})).
No primitivity of each individual triple is necessary: total primitivity
makes the combined cover degree m. If the original word is imprimitive,
reduce to its conductor first and use the Fermat degree-pullback map.

## 2. Free configurations in arbitrary dimension

A row represents N distinct points and each factor is either not special
or a zero, pole or one of positive multiplicity. Require the three
totals at each factor i to equal d_i>0. In build order a row has at
most one one-entry of multiplicity one and no earlier factor is special
in that row. Rows without a one-entry are free data. Write W for the
weighted multiplicity sum, D=sum d_i and R=sum_rows N*gcd(m,W).

Choose distinct rational free points and set each function to c_i Z_i/P_i
with monic coprime prescribed root factors of degree d_i. Exclude
c_i=0,1 and finitely many scalars giving a critical one-value or a
one-point among previously placed points. Choose a rational scalar
outside these exclusions. Label the d_i simple roots of c_i Z_i-P_i;
taking successive splitting fields gives degree at most prod_i d_i!
over Q before Kummer sign extension, for the covering data ONLY.
On the finite etale labeling cover the evaluation Jacobian at a
nonspecial point has diagonal f_i(s)/c_i and is triangular.
This proves dominance and gives an effective construction algorithm.

The normalized cyclic pullback is connected iff gcd(m,all W)=1.
Its genus when connected is 1+((N_total-2)*m-R)/2.
Log Riemann-Hurwitz on a smooth toroidal resolution gives
K dot curve <= mD-R. Strict negativity and coverage imply uniruledness
by BDPP (https://arxiv.org/abs/math/0405285). The displayed higher-genus
curves themselves are not rational.

## 3. Dual shadow obstruction

Suppose some k, not necessarily a unit, has every least positive residue
of k*a nonzero and their sum is m. For any ordering, every proper
partial sum of these residues lies strictly between 0 and m. Consequently
every chain triple after multiplying by k has nonzero residues summing
to m. This works for any tree of proper nonempty subsets as well.

Use prices p_i,v = least positive residue of k times the triple weight.
For a row let C=sum multiplicity*p_i,v. C is positive and congruent
to k W mod m. Thus gcd(m,W) divides C, so C>=gcd(m,W). Balance makes
sum_rows N*C=mD. Therefore R<=mD for EVERY configuration, independently
of multiplicity and acyclicity. No negative canonical bound by this
method is possible. The script checks seven actual frontier controls.
This is a limitation of this diagonal quotient method, not an obstruction
to algebraic cycles, other quotients or stable embeddings.

## 4. New exact examples

A at m=114, word (80,39,63,103,57), build triples
(109,80,39),(5,63,46),(103,68,57): maps of degrees (3,3,4) over Q;
the first function's one-roots are 0,8/3,14/5. The connected cover
has genus 169, reward 1146, threshold 1140, bound -6. This gives
an independent non-toric uniruledness proof for A alongside B,
without A's weighted del Pezzo model.

At m=70, word (1,20,42,24,62,61) has all unit ages three.
Build triples (21,7,42),(63,24,53),(17,62,61),(1,49,20);
rational maps of degrees (4,2,2,3) give reward 788, threshold 770,
bound -18 on a connected genus-202 curve. This is an independent
route for the previously rescued degree-70 seed and its 140 pullback,
not a priority claim. Exact polynomial factorizations and good-prime
squarefreeness/coprimality plus modular Jacobian nonvanishing verify
both examples. The quotient chart, exponents and signs are recorded.

## 5. Geometry boundary

For a smooth uniruled fourfold the Conte-Murre proof gives algebraicity
of degree-four Hodge classes: resolve a generically finite map from P1
times a smooth projective threefold; use trace, hard Lefschetz, Lefschetz
(1,1) and the blowup formula. Finite quotient averaging and resolved graph
transfer recover the Fermat eigenspace classes. In dimension three the
analogous argument supplies weight-one support for H^3.
This cannot be extrapolated to arbitrary dimensions: P1 times an
arbitrary fourfold is uniruled but retains the fourfold's Hodge problem.
Additional coniveau or cycle constructions are needed.

Replay: python3 src/fermat_chain_covering.py
Optional --config path/to/config.json takes degree, triples (zero,pole,one),
rows [{count,pattern}]. Pattern entries are (0,0) or (v,multiplicity),
with v=1,2,3 for zero,pole,one. Config checking is independent of LP
discovery and does not by itself produce a Fermat cycle.
