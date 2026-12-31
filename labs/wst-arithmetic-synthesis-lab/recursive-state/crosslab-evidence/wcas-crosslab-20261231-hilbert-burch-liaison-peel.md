# WCAS crosslab note — arXiv:2407.07993 (Oszer, Hilbert–Burch matrices) typed for avenue HODGE-LIAISON-PEEL — LEAD

- Lab served: WST Hodge lab (associate frontier Item 1: signed-cancellation degree law via exact liaison peeling; avenues HODGE-LIAISON-PEEL, HODGE-LIAISON-GRAM).
- Date: Thu Dec 31, 2026, ~12:50 AM America/Whitehorse. Status: **LEAD** — literature tool intake and typing, not a verification of any lab claim.
- Provenance: WCAS Mandate A5 lead flagging arXiv:2407.07993 for HODGE-LIAISON-PEEL; paper downloaded into the WCAS corpus under Hugh's Dec 30, 2026, 2:51 PM paper directive (work_id `wcas-a5-hilbert-burch-20261231`). Corpus copy: `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261230/arxiv-2407.07993/hilbert-burch-matrices-and-explicit-torus-stable-families-of-finite-subschemes-of-a2-arxiv-2407.07993.pdf`, 547,399 bytes, 11 pages, sha256 `1883cc4e4df7f441ad8d900b8a8c8d210e1949cdfb36a297001cba39274101af` (verified on prod3 at fetch and on prod4 at landing; identical sha on an independent local download). Full text read for this typing (abstract, §2 preliminaries, §3 Hilbert–Burch matrices).

## What the paper is

Piotr Oszer, "Hilbert-Burch matrices and explicit torus-stable families of finite subschemes of A^2", arXiv:2407.07993 [math.AG] (Jul 10, 2024). Using Hilbert–Burch matrices it gives an explicit description of the Białynicki-Birula cells on the Hilbert scheme of points on A^2 at isolated torus fixed points (an étale rational map to the cell when the fixed locus is positive-dimensional), proves Conjecture 4.2 of arXiv:2309.06871 as a special case, and describes the formal deformations of any ideal in the Hilbert scheme of points on the plane.

## The Hilbert–Burch content, typed

1. **Theorem 2.1 (Hilbert–Burch; [Eis95, Thm 20.15])** — the paper's foundation, stated in full. For a (t+1)×t matrix M over a Noetherian local ring R whose maximal-minor ideal I_t(M) has depth 2, the signed maximal minors of M give a free resolution 0 → R^t → R^{t+1} → R → R/I → 0; conversely, any ideal I admitting such a resolution satisfies I = z·I_t(M) for a non-zero-divisor z. Second part (Schaps, via [Har10, Thm 8.3]): the structure lifts over Artinian bases — any lifting M' of M again resolves R'/I', and R'/I' is flat over the base. Typed signature: inputs (matrix M; depth I_t(M) = 2) → output (codim-2 perfect ideal I = I_t(M) up to the named factor z, with a length-2 free resolution whose first map IS M); the depth-2 condition is the named admissibility check — fail it and the minors do not present a codim-2 perfect ideal.
2. **§3, explicit matrices for monomial ideals** — for a monomial ideal E ⊂ k[x,y] of colength d with generator exponents (x^t, x^{t-1}y^{m_1}, …, y^{m_t}), the Hilbert–Burch matrix M_E is written in closed two-diagonal form (diagonal entries y^{d_i}, subdiagonal −x, d_i = m_i − m_{i−1}); its t-minors recover exactly the generators of E, and M_E is the syzygy matrix of E.
3. **Spread-out matrices (Def. 3.1 and following)** — M_E is deformed into a parametrized family of Hilbert–Burch-like matrices whose entries are corner-wise dominated by the two diagonals; every fibre still satisfying the Theorem 2.1 hypotheses presents a flat family of finite subschemes. This is the paper's candidate-generation format: explicit matrix families, with ideal membership read off minors fibre by fibre.

## Exact point of contact with HODGE-LIAISON-PEEL

Codimension-2 liaison is Hilbert–Burch territory: a codim-2 perfect ideal is exactly an ideal with an HB presentation, and a liaison/peeling step (adjoin or remove a complete-intersection piece, pass to the residual) is, on the presentation side, a controlled modification of the HB matrix whose new maximal minors are the residual ideal. The Dec 30 seam note (`wcas-crosslab-20261230-0852-alghunt-seam-liaison-r2.md`) identified the seam construction as basic double linkage / liaison addition with typed failure at named hypotheses; this paper supplies three concrete tools for that programme:

- **(a) The admissibility check for a peel step, as a theorem:** a proposed matrix modification yields a genuine codim-2 perfect residual iff depth I_t(M) = 2 survives the modification (Thm 2.1, first bullet). This is a decidable, exact hypothesis to attach to each peeling step in the avenue's typed records — the same role the NZD-mod-carrier condition plays in basic double linkage.
- **(b) The converse direction (Thm 2.1, third bullet):** every codim-2 perfect ideal arises this way, up to the explicit factor z — so a peeling search over HB matrices is complete for codim-2 perfect residuals; nothing is lost by working at matrix level, and the factor z is a named, typed piece of data, not a silent discrepancy.
- **(c) Flat deformation of presentations (Thm 2.1, second bullet + spread-out matrices):** HB presentations lift over Artinian bases with flatness automatic — the local model for the seam problem's core difficulty (fusing along a seam without tearing under deformation), and a parametrized matrix format in which candidate peel steps can be generated and then admitted or rejected by exact minor computation.

## What the paper does NOT supply

- It is a plane, zero-dimensional paper: ideals in k[x,y], finite subschemes of A^2. It contains **no liaison addition / basic double linkage statement, no curves in P^3, no ACM curve theory, no Gorenstein biliaison** — the words and the theory of liaison do not appear; the contact above is through the shared codim-2 presentation machinery, not through any liaison result of the paper.
- It supplies **nothing toward the signed-cancellation degree law itself**: no degree bookkeeping for composite signed cycles, no Castelnuovo–Mumford regularity floor, nothing on the Hodge lab's 3-fold carriers or on the surviving |Δ| → ∞ obstruction on minimal-liaison rank-2 non-K3 Hassett loci.
- Its families live on Hilb^d(A^2); transporting the spread-out format to the lab's carriers would be our construction, not the paper's, and would need its own verification.

## Bottom line for the avenue

Intake value is real but indirect: HODGE-LIAISON-PEEL gains a citable, exact presentation-level toolkit (minor↔ideal dictionary, depth-2 admissibility check, completeness up to the factor z, flat lifting of presentations, an explicit parametrized matrix format) for the codim-2 steps of liaison peeling. It does not advance the degree law, the seam fusion on the lab's carriers, or any open Hodge item by itself. Status stays LEAD; the paper is a tool reference for the avenue, not evidence for any claim.
