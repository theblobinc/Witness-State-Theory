# Sextic replication and open frontier (V2 historical baseline)

**Current scope note (27 December 2026).** This document describes the original rational replication, not the current integral-spanning frontier. The runner screens 22 degree/dimension combinations total, including the sextic fourfold baseline (21 additional cases). For the newer conditional integral arguments and current formal gates, see [principal-ideal and kernel replay](PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md), [geometry frontier](GEOMETRY_FRONTIER.md) and [proof obligations](proof-obligations.md).

The rational Hodge conjecture for the Fermat sextic fourfold is a known theorem, not an open special case. See Shioda, *The Hodge Conjecture for Fermat Varieties*, Math. Ann. 245 (1979), and *More on G-flux and general Hodge cycles on the Fermat sextic*, JHEP 06 (2024) 046, DOI https://doi.org/10.1007/JHEP06(2024)046, sections 2–3. Also https://www.cambridge.org/core/journals/experimental-results/article/notes-on-the-hodge-conjecture-for-fermat-varieties/214625A5A650A760059F9C06D92A196D.
The code independently builds the equations as factorizations F=sum(f_i g_i) using mu^6=-1 and c^3=2; it differentiates all six factors, computes the determinant modulo the Fermat Jacobian ideal (x_i^5), and verifies the self-pairings 125/6, 60 and 96. The cited complete-intersection residue comparison identifies these polynomials with primitive cohomology classes, with intersection pairing -[x_0^4...x_5^4](PQ)/6^7 for the determinant normalization. The diagonal automorphism group acts algebraically, so its rational Galois-trace projectors act via rational correspondences on algebraic cycles; the Fourier eigencoordinates and pairing are justified by the cited residue/character theory. The code verifies full support under coordinate permutations, and constructs 876 rational orbit blocks with determinants nonzero. Each rational 2-dimensional block uses the projector applied to a cycle and to a diagonal translate; the trace is ±1 and the determinant is 3q², where q is the complementary-coordinate pairing. The one self-complementary character has a nonzero 1-dimensional block. Distinct orbits pair trivially. This yields rank 1751 over Q under the cited geometric results, not a formal proof from foundations and not an integral basis. The ambient hyperplane square is separate.
The three partially paired symmetry types are covered by the Aoki-Shioda family, and the unpaired type by type-3 cycles. No claimed novel solution. For other Fermat degrees and dimensions, the multiset census lists screening targets; prime degrees, prime squares and all degrees through 20 have known results, and each subsequent candidate requires literature screening. The 2026 preprint https://arxiv.org/abs/2608.18134 also reports extensive odd-degree fourfold results; qualification of that work is a separate task. Character counts alone do not show algebraicity or failure.

## Screened cases and literature scope

The 22 cases from `src/frontier.py` are classified below by **established sufficient literature criteria**, not by an assertion that the remaining cases are open.

| Cases (degree, dimension) | Classical rational Hodge status from cited criteria |
|---|---|
| d=3,4,5,6,7,8,9,10,12,15 at n=4; d=6 at n=2,6 (12 cases) | Known by Shioda's degree ≤20 theorem (surface also Lefschetz) |
| d=23,29 at n=4 (2 cases) | Known prime degree (Ran/Shioda) |
| d=25 at n=4 (1 case) | Known prime-square degree (Aoki) |
| d=21 at n=4 (1 case) | Known by Shioda's [1979 short paper](https://doi.org/10.3792/pjaa.55.111), §2, degree 21 and dimension ≤10 |
| d=22,24,26,27,28,30 at n=4 (6 cases) | Not classified by the above criteria; literature screening still required, not labeled open based on this census |

The stated known rational results do not establish an integral Hodge result. See [classical premise map](CLASSICAL_PREMISE_MAP.md) and [linear-plane vertical slice](LINEAR_PLANE_VERTICAL_SLICE.md).
