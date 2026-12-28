# Ground-field translate assembly and exact input sharding

## Scope

This is the direct-sum bridge for the finite tame-character route, not an unconditional geometric theorem. It uses the full signed primitive profiles reconstructed in [INDEPENDENT_PRIMITIVE_AND_TAME_BINDING.md](INDEPENDENT_PRIMITIVE_AND_TAME_BINDING.md). The genuine cycle/Betti evaluation map and its compatibility with diagonal translates remain geometric premises. The source descriptors and ground matrix order are unchanged.

## Ground-field construction

Write the translation labels as $g=q w+p t$ modulo 6, with $q=6/p$, $w\in(\mathbb Z/p)^5$, $t\in(\mathbb Z/q)^5$. Set
$$
 P_a f(w)=q^{-5}\sum_t \omega^{-a\cdot t} f(qw+pt).
$$
For any shift $u$, the change of index $s=t+u$ gives $P_a(\tau_u f)=\omega^{a\cdot u}P_a f$, where $(\tau_u f)(g)=f(g+pu)$. Orthogonality follows by the product of five cyclic sums. These are linear identities on finite functions; they do not assert the actual geometric action.

For $p=3$, $q=2$, the character values are signs in F3 and $q^{-5}=2$. Use the actual ground-linear combination
$$
 v_{a,f}=q^{-5}\sum_u\omega^{-a\cdot u}\tau_u f.
$$
Its projection is zero away from $a$ and equals $P_a f$ there. The trivial F2 character is handled in F2 directly with coefficient 1, since $3^5=1$ in F2.

For a nontrivial F2 character, F4 has basis $e=(1,\omega)$, where $\omega^2+\omega+1=0$, and its trace-dual basis is $d=(\omega^2,1)$: $\operatorname{Tr}(d_i e_j)=\delta_{ij}$. In particular the original row-oriented multiplication block has entries
$$
 [x e_j]_i=\operatorname{Tr}(d_i e_j x).
$$
Construct two **ground** translate sums per selected row:
$$
 v_{a,f,i}=\sum_u\operatorname{Tr}(d_i\omega^{-a\cdot u})\tau_u f.
$$
Expanding the trace and applying orthogonality shows
$P_a v_{a,f,i}=d_iP_a f$ and $P_{2a}v_{a,f,i}=d_i^2P_{2a}f$; all other projections vanish. The ground probes $\operatorname{Tr}(e_jP_a v)$ yield exactly the existing multiplication-block entries, not their transposes. This is why no extension-field dimension assertion or division by a bad prime is needed.

The block separation proof uses linear evaluation probes into each finite coordinate space. A linear relation among all selected combinations restricts in each probe to the corresponding invertible square matrix. Its coefficient vector vanishes, so independence holds over the ground field. To adjoin the ambient class $h$, use a reference evaluation $r(h)=1$ with all primitive probes zero on $h$; replace each primitive vector $v$ by $v-r(v)h$ and adjoin $h$. All operations are ground-linear within the generated image. The six-plane ambient correction documented separately has exactly this required property.

## Exact replay

The checker builds literal translates by direct convolution on the CRT tame grid, tests the five norm relations, then evaluates **all** selected combinations against **all** ground probes, not merely the diagonal.

| Quantity | mod 2 | mod 3 |
| --- | ---: | ---: |
| Ground vectors | 1,751 | 1,751 |
| Full profile coordinates | 13,615,776 | 13,615,776 |
| Nonzero translate summands | 283,743 | 56,032 |
| Diagonal ground entries matched | 36,341 | 113,221 |
| Off-diagonal ground entries exactly zero | 3,029,660 | 2,952,780 |
| Computed primitive rank | 1,751 | 1,751 |

All diagonal determinants match the earlier certificates and are nonzero. Including the primitive-zero/reference-one ambient row gives rank 1,752 at both primes in the computational model, conditional on the geometric comparison. This verifies the block-separation claim at the entire ground-matrix level (6,132,002 entries), independently of abstract scalar extension. The compact witness records the exact profiles, matrices and coefficient-array digests, not huge matrices.

## Formal status

- `HodgeTameTraceDual.lean`: 15 audited declarations, rc 0 in 1.147 s, Production-4. Trace, dual-basis and multiplication-entry identities.
- `HodgeTameDirectSum.lean`: eight audited declarations, rc 0 in 2.431 s, VM1. Block-separated linear independence, determinant-to-local-kernel, span finrank and ambient correction/extension.
- Both use only standard Lean axioms. Source and olean hashes independently read back. [Qualification receipt](../witnesses/lean-tame-assembly-qualification.json).
- `lean/drafts/HodgeTamePackedAssembly.lean`: adapter from the qualified packed local determinant checker to the direct-sum lemma, with explicit row permutation and dimension upper bound. First compile failed at universe inference for the ambient summand; corrected source compiled rc 0 in 3.384 s on VM1, three standard-only declarations, source and artifact rehashed.
- The generic direct-sum lemma remains conditional on cross-block and diagonal probe equalities. It is not the formal assembly of all 154 concrete blocks. The symbolic group-action reindexing, ground sums and source binding must still be connected to these premises in Lean.

## Exact signed-list reuse and distributed binding

Independently of the other lane's factorized 421 local tables, exact tuple equality within a fixed character block avoids repeating an entire five-axis DFT on identical inputs. No hash equality and no congruence alone are used to group inputs.

| Prime | Selected field positions | Distinct exact signed lists per block | New classes after original pilot |
| --- | ---: | ---: | ---: |
| 2 | 9,086 | 2,878 | 2,873 |
| 3 | 113,221 | 4,098 | 4,094 |
| Total | 122,307 | 6,976 | 6,967 |

The original nine pilot proofs represent 281 field positions by exact-pattern reuse. That does **not** make all aliases kernel-certified: source aliases still require actual list equalities and geometric binding. This optimization can be combined with the 421 local-table route, but the two savings should not be multiplied without a new analysis.

A deterministic range exporter generates disjoint block ordinals, manifest source hashes and exact alias lists. Production-4 compiled mod-2 [2,4), two source shards with four declarations each, 33.043 and 36.808 seconds respectively. Both receipts and all dependency/source/olean hashes match the readback. Eight representative proofs cover 13 computationally identified positions; five alias equalities remain separate. They add eight source-input proofs, not two rank blocks or eight shared modules. Current concrete projection proof count is 17 (nine prior + eight new), rank qualification remains 4/154.

## Reproduction

From the lab directory (the full signed-profile reconstruction may be expensive):
```sh
PYTHONPATH=src python src/tame_ground_direct_sum.py witnesses src/nonlinear_cone_profiles_independent.mjs \
  witnesses/nonlinear-plane-intersections.json witnesses/tame-block-rank.json /tmp/tame-ground.json
PYTHONPATH=src python src/tame_input_dedup.py witnesses src/nonlinear_cone_profiles_independent.mjs \
  witnesses/nonlinear-plane-intersections.json witnesses/tame-block-rank.json /tmp/tame-dedup.json
PYTHONPATH=src python -m unittest discover -s tests -p test_tame_ground_direct_sum.py
```
Use `python src/export_tame_projection_shards.py --help` and `python src/qualify_tame_input_shards.py --help` for isolated disjoint ranges. The actual generated pilot source and manifest are preserved. Generated larger grids remain outside Git; audit exact source, dependency and toolchain provenance when assembling receipts.

## Next

Bind the exact list aliases and tame translate action symbolically; finish all local determinant receipts; instantiate the modular-lift endpoint with the true integral Betti Hodge lattice and cycle class map. Do not promote computational equality to the genuine Chow/Betti correspondence. General Hodge remains open.


## Weighted translate evaluation follow-up

HodgeTameWeightedProjection qualified on VM1 (rc0, 4.799 seconds, five standard-only declarations; artifact rehash verified). It derives extension-valued evaluation of a ground-weighted translate sum from R-linearity and character covariance, and diagonal/off-block evaluation from the trace expansion and orthogonality sums; no separate scalar extension dimension premise. This is a conditional symbolic adapter to the qualified packed direct-sum endpoint; actual five-axis orthogonality/algebra-instance and geometry binding still remain. The public source-bound shared inventory is now **55 modules / 366 declarations (43 axiom-free, 323 standard-only, zero unexpected)**. No new concrete rank or input counts are inferred. [Proof and receipt](TAME_WEIGHTED_PROJECTION.md).
