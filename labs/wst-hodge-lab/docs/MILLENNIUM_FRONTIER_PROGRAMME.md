# WST Hodge Millennium frontier programme (100 items)

Established 2026-12-29/30 from the owner's expanded-frontier
directive. This is a research backlog, not 100 prerequisites and
not a claim about any universal existence question. Status key:
**done** = implemented+verified in this lab, **partial** =
 concrete artifact exists, **open** = no lab artifact yet,
**theorem** = requires a mathematical breakthrough, not code.

Loop protocol: each iteration (1) picks the highest-priority
actionable item, (2) lands exact code/tests/docs with honest
dependency ledgers, (3) updates STATE + this registry,
(4) commits and pushes (owner directive 2026-12-30), excluding
unrelated working-tree changes by name.

## Campaigns

HODGE-UNIVERSAL (1-10, 74, 100), HODGE-HILBERT (11-17),
HODGE-SHEAF (18-26), HODGE-DEFORM (27-35, 56-57), HODGE-TATE
(36-45), HODGE-LANGLANDS (46-54), test varieties (55, 58-65),
HODGE-PATHFINDER (66-73), HODGE-DUO (75-81), HODGE-PDE (82-90),
HODGE-LEAN (91-99), HODGE-REDTEAM (cross-cutting: Kang and MMRV
proof-flaw audits are instances), HODGE-OMA (98 + upstream watch).

## Registry

Core universal construction (1-10): 1 primitive detection
[theorem]; 2 support existence [theorem]; 3 correspondence
generator w/o Fermat symmetry [theorem]; 4 arbitrary codimension
[partial: codim <=3 Fermat routes]; 5 arbitrary dimension
[partial: all-dim Fermat certificates]; 6 non-hypersurface
[open]; 7 effective degree bounds [open]; 8 mixed cycles
[partial: joins/tensors]; 9 support reconstruction from class
[partial: Fermat explicit equations]; 10 geometric completeness
[theorem — the core WST problem].

Hilbert/Chow (11-17): 11 Hilbert frontend [partial: line chart
on cubic surfaces, 18+9=27 accounted]; 12 Chow
varieties [open]; 13 component decomposition [open]; 14 incidence
correspondences [partial: graph universal family in chart]; 15 relative Hilbert dominance [theorem];
16 flatness certificates [open]; 17 coverage accounting [partial:
chart exclusion class identified].

Sheaves/derived (18-26): 18 sheaf generator [partial:
favero_kelly_frontend output side]; 19 matrix factorizations
[partial: AB=BA=QI verifier + supertrace]; 20 free resolutions
[partial: CI determinant frontend]; 21 algebraic K-theory
[open]; 22 derived correspondences [open]; 23 Fourier-Mukai
[open]; 24 stability [open]; 25 moduli of sheaves [open];
26 hyperholomorphic sheaves [open].

Deformation (27-35): 27 Fermat-to-general transport [partial:
formal graph-slice transport with exact obstruction theory
through order 4, DEFORMATION_PROBE.md]; 28 Gauss-Manin tracking [open];
29 Hodge loci [open]; 30 variational Hodge [theorem in
generality]; 31 semiregularity [open]; 32 infinitesimal
obstructions [open]; 33 monodromy [open]; 34 degeneration
[open]; 35 limiting MHS [open].

Arithmetic (36-45): 36 Tate bridge [open]; 37 mod-p models
[open]; 38 good primes [open]; 39 point counting [open];
40 crystalline [open]; 41 etale/Galois [partial: character
Galois orbits exact]; 42 lifting cycles char p -> 0 [theorem in
generality]; 43 absolute Hodge [open]; 44 Galois descent
[partial: rational orbit projectors audited]; 45 Kalmar
generators [partial: assessed, S0 lane only].

Motives/Langlands (46-54): 46 Chow motives [partial: abstract
correspondence interfaces in Lean]; 47 motivated cycles [open];
48 Mumford-Tate [open]; 49 Tannakian [open]; 50 motivic Galois
[open]; 51 automorphic [open]; 52 algebraic projectors [partial:
character projectors exact]; 53 Lefschetz standard conjecture
[theorem]; 54 dependency audit [done as standing practice].

Test varieties (55-65): 55 Delsarte [open]; 56 deformed Fermat
[open]; 57 general hypersurfaces [partial: FK frontend is
hypersurface-general on the input side]; 58 complete
intersections [partial: Villaflor CI frontend]; 59 abelian
varieties [open]; 60 products of curves [done for Fermat curve
products in 33/39/44 routes]; 61 products of K3 [open];
62 hyperkahler [open]; 63 CY fourfolds [open]; 64 general-type
fourfolds [open — uniruledness methods fail here by design];
65 higher dimensions [partial: sixfold/eightfold joins].

WST reconstruction (66-74): 66 witness hypergraph [partial:
ledgers + MCP coordination, no typed graph store yet];
67 backward reconstruction [done in profile model];
68 geometric innovation gate [done: geometric_innovation_gate
exact rank/separators]; 69 hypergraph composition [partial:
manual rule chains]; 70 minimal witnesses [partial: compact
certificates e.g. six-word degree-35]; 71 proof-preserving
exclusion [done instances: composite obstruction, Kang/MMRv
flaws]; 72 strict rank descent [done as gate ledger];
73 obstruction fingerprinting [partial: flaw taxonomy in docs];
74 constructive termination [theorem = item 10].

Duo/inclusion-exclusion (75-81): 75 typed zeros [done as lab
discipline: typed non-results]; 76 reversible correspondences
[done abstract Lean + SK trace/join rules]; 77 complementary
spaces [done: complementary quotient support]; 78
inclusion-exclusion certificates [partial: saturation
quotients]; 79 maximal compatible cliques [open]; 80 categorical
equivalence [open]; 81 dual separation [done: gate separators].

Analytic/PDE (82-90): 82 harmonic representatives [open];
83 calibrated geometry [open]; 84 positive currents [open];
85 gradient search [partial: assessed S0-only]; 86 Picard-Fuchs
[open]; 87 analytic continuation [partial: summation assessment];
88 Kalmar/PDE [partial: assessed]; 89 tensor-gradient [open];
90 algebraization certificates [theorem in generality].

Lean (91-100): 91 cycle-class map [open]; 92 Hodge
decomposition interface [open]; 93 Poincare/polarization
[partial: abstract pairings]; 94 hard Lefschetz reductions
[partial: recorded reductions]; 95 push/pull [partial:
reversible correspondence interface]; 96 Chow/intersections
[open]; 97 blowup geometry instantiation [partial: finite
blowup computations replayed, no Lean geometry]; 98 OMA
compatibility [partial: adapter + frontier, root open];
99 noncircular dependency audit [done as standing practice];
100 universal closure [theorem].

## First deformation experiment (item 27 protocol)

Start from the Aoki degree-25 surface (exact equations and
pairing 125 in this lab). Deform the Fermat polynomial by a
single non-diagonal monomial `t * x0^24 x1` and the surface
equations by unknown first-order coefficient corrections; solve
the linear ideal-membership conditions at order t exactly over Q.
Outcomes are certified as: (a) first-order compatible family
(equations recorded), or (b) explicit linear obstruction
(functional recorded). Either outcome is a publishable lab
artifact; neither is claimed as a deformation theorem.

## Resource allocation (owner directive)

Universal 25%, sheaves/moduli 20%, deformation 15%, arithmetic/
motives 15%, WST reconstruction 10%, Lean 10%, Fermat
maintenance 5% — priorities for iteration order, not progress
estimates. Explicitly out of scope as prerequisites: integral
Hodge (false), generalized Hodge in full strength, all standard
conjectures, full Tate/Langlands, period transcendence,
classification of varieties, closed Fermat census.

SPDX-License-Identifier: MIT OR Apache-2.0
