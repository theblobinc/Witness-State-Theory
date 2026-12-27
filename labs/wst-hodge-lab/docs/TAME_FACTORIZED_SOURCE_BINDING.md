# Factorized tame projection and complete literal source replay

2026-12-27. This develops the source-binding gate for the smaller [tame-block certificate](TAME_BLOCK_SPANNING.md). All 154 ground-field block matrices are independently reconstructed from the actual cycle descriptors; the formal Lean proof and remaining compiler qualifications are **not** supplied by this computation.

## 1. Exact integer profile factors remove bad-prime division

In [the independent nonlinear primitive replay](../src/nonlinear_block_period_independent.mjs), the four unnormalized three-variable Fourier profiles for the Aoki (A), diagonal (D), linear-contact (L), and weighted (W) blocks have an unexpectedly simple common normalization. Each of their 216 values is exactly one of $0,1296i,-1296i$, in the 12-coordinate exact coefficient field. Thus divide by $1296i$ **over the characteristic-zero coefficient field first**, obtaining signed integer functions $B_A,B_D,B_L,B_W$.

| Block | 0 | +1 | −1 |
|---|---:|---:|---:|
| A | 144 | 36 | 36 |
| D | 168 | 24 | 24 |
| L | 144 | 36 | 36 |
| W | 120 | 48 | 48 |

The independent script checks this exact identity and exposes the profiles via its optional integer-block output. The denominator of the former full block-period product is $9\cdot24\cdot6^5=1296^2$. Therefore every nonlinear seed's primitive signed evaluation is simply

$$v(g)=-B_L(g_{I})B_R(g_{J}),$$

where $I,J$ are its ordered three-coordinate blocks (the cubic-triple-linear right block is cyclically reordered). The sign follows from $i^2=-1$; the scaled cubic-pair complement is already absorbed into the two block determinants. The full six-variable determinant replay proves equality at every seed label. A uniform shift of all three labels changes each block by the corresponding common sign because its character sum is 9; their product is invariant under simultaneous six-label shift. Reduction modulo 2 or 3 applies to **integer functions**; no division by a bad-prime denominator is needed.

## 2. Factorized tame projection

A diagonal translate and permutation act on the ordered six labels by $x_j=g_{\pi(j)}+s_j$ modulo 6, where the coordinate permutation is the inverse of the residue descriptor and the determinant contributes its sign. Set $g_5=0$. For either bad prime use $g_i=q w_i+p t_i$, $q=6/p$, and let $\omega$ be the tame root in F4 or F3.

The tame coefficient at $(a,w)$ is

$$\sum_{t\in(\mathbb Z/q)^5}\omega^{-a\cdot t}\,v(qw+pt).$$

If $v=\varepsilon \prod_{j=1}^r f_j$ where the $f_j$ depend on disjoint groups of coordinates, the nonfixed coordinates partition into disjoint sets $K_j$. Finite distributivity gives the exact identity

$$\sum_t \omega^{-a\cdot t} v(qw+pt)=
\varepsilon \prod_j\left(\sum_{t_{K_j}}
\omega^{-\sum_{i\in K_j}a_it_i}\,f_j((qw+pt+s)_{K_j})\right).$$

The fixed sixth coordinate is substituted in its own block, not summed. This is just a reindexing from a product of finite coordinate sets and the product-of-sums identity. It applies to the two blocks of each nonlinear seed, the three signed first-difference factors of a linear plane, and the four-coordinate surface period times the two-coordinate linear factor of the explicit signed cone. For a cone orbit, the recorded word is applied in reverse to the label permutation and shifts; the surface factor uses the relative fixed base coordinate and its checked +1 shift. The cone base surface period used here is independently reconstructed and hash-bound by [the explicit cone replay](../src/explicit_cone_primitive_independent.mjs).

This proves that source binding does not need a separate 7,776-label DFT for each selected minor entry. A Lean implementation can expand at most the small disjoint local sums, and combine them by finite-sum distributivity. It also avoids using the signed reduced-basis source hash alone as a proof of the omitted affine coordinates: the input is the directly described full orbit function. Relating that function to actual singular-chain evaluation still requires the classical geometric comparison to be formalized.

## 3. Independent regression and all selected literal entries

The [factorized projection checker](../src/tame_factorized_seed_projection.mjs) compares direct finite sums with the products of the local sums for each of the nine nonlinear seed families, three shifted/permuted descriptors and both bad primes. It independently checks every coordinate norm relation in those examples.

- 54 family/descriptor/prime combinations
- 419,904/419,904 projected entries matched
- 349,920 direct coordinate norm sums equal zero

More importantly, [the selected source binding checker](../src/tame_selected_source_binding.mjs) reads the actual translate basis and enlargement descriptors, the explicit cone orbit words, the independent integer block function output and the published tame-block manifest. It reconstructs the source row order and independently computes the selected projected entries by the factorized formula, then performs the explicit F4-to-F2 multiplication matrix expansion where appropriate.

| Prime | Projected field entries | Ground-field literal entries matched |
|---|---:|---:|
| 2 | 9,086 | 36,341 |
| 3 | 113,221 | 113,221 |
| **Total** | **122,307** | **149,562** |

All **154/154** literal block matrices agree exactly, including cone contributions. By source family, ground entries counted: linear 92,622; Aoki–Shioda 25,380; Type3 1,440; weighted-linear 17,430; weighted-weighted 2,160; Aoki-weighted 1,080; Aoki-diagonal 3,150; diagonal-weighted 3,150; signed cone 3,150. This tests selected matrix entries in their actual manifest row and column order, not just aggregate ranks or hashes. The two JS checks were independently executed in memory with the exact public witness contents. They are reproducible:

~~~sh
node src/nonlinear_block_period_independent.mjs --integer-blocks
node src/tame_factorized_seed_projection.mjs
node src/explicit_cone_primitive_independent.mjs witnesses
node src/tame_selected_source_binding.mjs
~~~

## 4. Smaller formal ground-field rank bridge

For a nontrivial F4 tame orbit $\{a,2a\}$, choose independent projected vectors $z_i=P_a(v_i)$, with $v_i$ ground-field translate profiles. Frobenius sends $z_i$ to $P_{2a}(v_i)$. In the original F2 translate span construct

$$u_i=z_i+z_i^2,\qquad t_i=\omega z_i+\omega^2 z_i^2.$$

Indeed expanding the projectors on ground-field translates produces coefficients $c+c^2$ and $\omega c+\omega^2c^2$, both Frobenius-fixed and hence in F2. Projecting a linear dependence onto $P_a$ gives $\sum_i(\alpha_i+\omega\beta_i)z_i=0$; the selected invertible minor forces all $\alpha_i,\beta_i=0$. Projecting each distinct character isolates all the other orbit families, and the trivial character is already ground-field. This proves the weighted dimension lower bound without invoking a separate scalar-extension finrank theorem or formal direct-sum construction. A finite character-sum projector lemma and minor-injection theorem suffice. A separate exact finite regression checked 1,020 projector, Frobenius, ground-membership and trace identities; it is not a compiler result.

## 5. Remaining formal obligations

The full selected literal source comparison is now computationally bound, with the original full-width matrix route unchanged. The Lean bridge must instantiate the finite product identities, actual cycle evaluation functions and their translate action, character orthogonality, trace-ground construction, row-permutation and invertible-minor soundness, and kernel-check the remaining projected block modules. Current published pilot qualification remains 4/154 and 39/220 in the original rank route until separate terminal receipts are audited. The actual cohomology/Pham and Chow/Betti identifications remain essential; no unconditional sextic theorem or general Hodge result follows from these arithmetic comparisons alone.
