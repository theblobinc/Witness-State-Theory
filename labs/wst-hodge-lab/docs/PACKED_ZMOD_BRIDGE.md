# Ordered-list kernel and finite-field determinant bridge

27 December 2026. This reduces formal proof dependencies. It does not
establish a geometric theorem or qualify the complete numerical minor.

## 1. Ordered input binding (Lean core)

Let $R=[(i_0,r_0),\ldots,(i_{n-1},r_{n-1})]$ be the literal list of
packed rows emitted by the existing exporter. The two premises are

- R.map Prod.fst = List.ofFn (fun i : Fin n => i);
- R.all (fun ir => rowCheck p trace ir.1 ir.2) = true.

The first ensures that the entry at each position is present and has
its correct index; the second guarantees that each such entry passes
the actual checker. Thus the family constructed using indexed lookup
satisfies the row-check theorem for every index. No matrix rank premise,
assumed index completeness or checksum replaces either exact list
equality.

HodgePackedListAssembly.checked_family proves the first bridge in Lean
core. HodgePackedListKernel.checked_list_zero_kernel combines this
argument with the existing general trace soundness theorem. The
natural-kernel endpoint needs these core modules and the actual
compiled RowTraceAssembly.

[Endpoint generator](../src/export_row_kernel_endpoint.py) produces
the natural-kernel endpoint from an unchanged published manifest.
It verifies the trace, assembly and all chunk source hashes, exact
coverage, and the prime. These checks are integrity controls, not
mathematical proof inputs. The generated endpoint must itself compile
with a clean axiom audit. The existing 220 chunk manifests and the two
pinned runner versions are unchanged.

## 2. Lift to the actual finite field (Mathlib draft)

Write $a_{ij}\in\{0,\ldots,p-1\}$ for the decoded row coefficient and
$M_p=(a_{ij}\bmod p)\in M_n(\mathbb F_p)$, with $p=2,3$.
For $x\in\mathbb F_p^n$, use the canonical natural representatives
$\tilde x_j=\operatorname{val}(x_j)\in[0,p-1]$.
Induction on the summation length shows

$$
\left(\sum_{j<k}a_{ij}\tilde x_j\right)\bmod p
=\sum_{j<k}(a_{ij}\bmod p)x_j
\quad\text{in }\mathbb F_p.
$$

If $M_px=0$, every natural dot product vanishes modulo $p$.
The qualified natural theorem forces $\tilde x_j\equiv0\pmod p$
for all $j$. Since these representatives are in range, each is zero
and $x=0$. Thus $M_p$ has zero kernel. For a square matrix over a
field this is equivalent to a nonzero determinant. The Mathlib-specific
proof is isolated in [HodgePackedZModBridge](../lean/drafts/HodgePackedZModBridge.lean)
(not yet qualified).

## 3. Integral determinant annihilators

Suppose $M$ is the integer evaluation matrix used by the geometric
construction, with rows indexed by actual cycle classes. The input
binding is the explicit statement

$$
(M_{ij}\bmod p)=(M_p)_{ij}.
$$

It must be proved, not replaced with a source hash. Determinant
commutes with the ring map $\mathbb Z\to\mathbb F_p$, so the above
nonzero determinant implies $p\nmid\det M$.

Let $A$ be the integral Hodge lattice, $L$ the algebraic image,
$B:\mathbb Z^n\to A$ send coefficients to the selected cycles,
and $e:A\to\mathbb Z^n$ select evaluations. If $e$ is injective,
$B$ lands in $L$, and $eB=M^t$, the adjugate gives

$$
e\bigl(B(\operatorname{adj}(M^t)e(x))\bigr)=\det(M)e(x).
$$

Injectivity proves $\det(M)A\subseteq L$ without computing the
determinant over the integers. Write $D_2,D_3$ for the two
evaluation-minor determinants. Nonzero residues imply $D_2=1-2t_2$
and $D_3=r-3t_3$, $r\in\{1,2\}$. In the second residue case replace
$D_3$ by $2D_3$, which is still an annihilator and is 1 modulo 3.
Given the separate Fourier premise $2^{10}3^9 A\subseteq L$,
the three annihilators force $L=A$. This is independent of any
exact value of $D_2,D_3$.

[HodgePackedIntegerEndpoint](../lean/drafts/HodgePackedIntegerEndpoint.lean)
connects modular determinant nonvanishing to integer residue witnesses
and the existing determinant-annihilator draft. Its conditional
endpoint allows distinct evaluation-coordinate selections at the
two primes. None of its Mathlib statements is yet qualified.

## 4. Remaining gates

1. Assemble all 220 literal row chunks and compile the generated
   natural-kernel endpoint.
2. Qualify both Mathlib drafts and the determinant-annihilator module.
3. Prove the decoded matrix equalities for actual integral Betti
   evaluations, and instantiate their injective projections.
4. Instantiate $A,L,B,e$ from singular integral Betti cohomology,
   algebraic cycles, rational equivalence and the actual cycle-class
   map, including correct torsion handling.
5. Qualify the Fourier annihilator on the same actual lattice.

The last two items are geometric, not discharged by arbitrary
subgroups or matrix certificates. The general conjecture remains open.
