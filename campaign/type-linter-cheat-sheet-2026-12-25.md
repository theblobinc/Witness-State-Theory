# Red-Flag Cheat Sheet — WST Type Linter (v0.1, Dec 25, 2026)

Static audit grammar: tag every compressed symbol, then check every `=` / `↔` /
cancellation / division for type preservation. A tag change across a step without an
explicit transport map = branch point (dropped metadata = the parameter that splits the
theory). A flag means **witness owed**, not "step disproved" — supplying the dropped
metadata rehabilitates the step.

Audit classes (working mapping; Rev 59 reconciliation pins exact semantics against the
manuscript): **B** = bijective, transport-exact. **D** = lossy many-to-one quotient.
**C** = conditional on a stated hypothesis/witness. **F** = fenced: valid only inside a
stated boundary/supply context.

## 1. Zero types (collapsed vanishings)
| Mismatch | Flag | Class | Witness owed |
|---|---|---|---|
| Two different zero types divided / cancelled (0/0) | Vanishing rates conflated | C | Laurent datum of each side (order + residue + finite part) |
| Typed zero replaced by bare 0 mid-derivation | Metadata dropped silently | D | The zero-type record itself |

## 2. Infinitesimal types (pre-collapse germs)
Tags: INF_NILPOTENT(k), INF_ASYMPTOTIC(s), INF_REGULATOR(Λ), INF_MODULI(q),
INF_SCALE(α'), INF_COHOMOLOGY(Q).
| Mismatch | Flag | Class | Witness owed |
|---|---|---|---|
| NILPOTENT equated to ASYMPTOTIC | Jet ring vs trans-series | D (claimed as B) | Non-perturbative sector map — none exists in general |
| REGULATOR cancelled vs COHOMOLOGY | Cutoff vs gauge artifact | C | Zero-mode insertion record |
| SCALE treated as invertible | α'→0 inverted without tower | D (claimed as B) | Massive-tower witness (spectral data) |
| MODULI × SCALE double limit swapped | Non-commuting limits | F/C | Vanishing-commutator proof for the two limits |

## 3. Infinity types
Tags: INF_UV_CUTOFF, INF_IR_VOLUME, INF_SUM_ZETA, INF_MODULI_BOUNDARY.
| Mismatch | Flag | Class | Witness owed |
|---|---|---|---|
| UV_CUTOFF cancelled vs IR_VOLUME (∞−∞) | UV/IR mixing | C | Duality bijection or explicit subtraction scheme |
| SUM_ZETA replaced by its ζ-value | Analytic continuation hidden | C | Laurent/residue datum at the pole |
| MODULI_BOUNDARY read as UV divergence | Wrong divergence species | D | Factorization/pinching data |

## 4. Equality types
Tags: EQ_IDENTICAL (≡), EQ_ISO (≅), EQ_COHOMOLOGY (~_Q), EQ_ASYMPTOTIC (~),
EQ_ON_SHELL.
| Mismatch | Flag | Class | Witness owed |
|---|---|---|---|
| ON_SHELL or COHOMOLOGY result substituted off-shell | Illegal lift | D (claimed as B) | Off-shell extension / boundary inner-product check |
| ASYMPTOTIC chained as IDENTICAL | e^{−1/g} terms dropped | D | Non-perturbative correction bound |
| ISO claimed where only COHOMOLOGY shown | Quotient mistaken for bijection | D (claimed as B) | Exact-term accounting (the Qψ itself) |

## 5. Unity / measure types
Tags: ONE_DIMENSIONLESS, ONE_UNIT_CHOICE, ONE_GAUGE_VOLUME, ONE_PROJECTOR.
| Mismatch | Flag | Class | Witness owed |
|---|---|---|---|
| PROJECTOR multiplied as DIMENSIONLESS | Sectors silently discarded | D | Sector inventory (what the projector kills) |
| GAUGE_VOLUME divided without FP determinant | Zero modes dropped | C | Faddeev–Popov determinant + zero-mode moduli |
| UNIT_CHOICE hidden inside a limit | Wrong parameter is small | C | Dimensionful restatement of the limit |

## 6. Branch / phase types
Tags: BRANCH_PRINCIPAL, BRANCH_MONODROMY(k), PHASE_GAUGE.
| Mismatch | Flag | Class | Witness owed |
|---|---|---|---|
| log(ab) split / squaring without sheet index | Monodromy dropped | C | Sheet index k and cut placement |
| Relative phase treated as PHASE_GAUGE | Measurable phase discarded | D | Phase reference frame |

## 7. Index / carrier types
Tags: IDX_FINITE(D), IDX_TOWER(∞), IDX_GAUGE_ORBIT.
| Mismatch | Flag | Class | Witness owed |
|---|---|---|---|
| Sum order swapped, one side IDX_TOWER | Fubini without convergence | C | Absolute-convergence witness |
| GAUGE_ORBIT summed unquotiented | Overcounting | D | Orbit-volume / quotient map |

## 8. Context / epistemic types
Tags: CTX_BOUNDARY_TERM, CTX_COMMUTATOR_ORDER, CTX_EXISTENCE_ONLY, CTX_CONSTRUCTIVE.
| Mismatch | Flag | Class | Witness owed |
|---|---|---|---|
| ∫∂X = 0 assumed on open/non-compact space | Boundary term dropped | F | Boundary data (branes, falloff conditions) |
| Ordering swapped (:AB: vs radial vs time) | Anomaly generated silently | C | Commutator/central-charge computation |
| EXISTENCE_ONLY used where construction is consumed | Witness never supplied | C | The explicit construction (or a named gap) |

## Composition rule
Scan order: tag → check each bridge symbol → any unmapped tag change is a branch point →
the dropped metadata names the branch parameter. Static only: no algebra evaluated, no
limit taken. Flags feed the labs as *named obstructions* (the type-matching pass in the
wg-faiss signature schema; WCAS partial-match rule: a partial match names the
supplementary witness needed — here, the "Witness owed" column).

## Positive direction — congruence mining (Hugh, Dec 25, 2026, 1:59 AM)
The tags run both ways. A mismatch disqualifies a step; a MATCH across two domains is a
discovery: two objects carrying the same typed signature are candidates for a functional
bijection in DUO-math — a transport that proves once and applies in both places. The
linter's tag set is therefore also the signature vocabulary for the wg-faiss signature
atlas: mine recurring typed patterns across labs and corpus, propose the bijection,
verify the transport exactly (computation or Lean) before it counts — same discipline as
WCAS type matching (match = hypothesis, verified transport = result). Disqualification
prunes the search tree; congruence grows it.

Provenance: tag families proposed by Hugh Dec 25, 2026 (developed with another AI
session); cross-references and growth figures in the source text are unverified against
our tree. Reconciliation with S54.1 five-axis vanishing + the manuscript's audit labels
is queued as a Rev 59 frontier item — see
`infinitesimal-type-matching-2026-12-25.md` in this folder (to be renamed/merged as the
general type-linter note during that pass).
