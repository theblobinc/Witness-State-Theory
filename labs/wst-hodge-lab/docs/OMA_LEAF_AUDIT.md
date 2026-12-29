# OMA proof tree: reduction audit and pairing leaf (2026-12-29)

## Scope

The six exact inputs are listed in `OMA_SOURCE_MANIFEST.json`. The root states a chain-level formulation of the rational Hodge conjecture. No proof of equivalence of this encoding (including smooth projective models, periods of off-diagonal forms and small algebraic supports) with a standard algebraic geometry implementation is supplied. Its theorem `OMA.S_wp_hodge_conjecture.main` ends with `sorry`. Accordingly, nothing here certifies the conjecture.

## Build observations

On production-4, with project `/datastore2/xavi-wg/math/Witness-State-Theory/campaign/wst435/proj435`, Lean 4.35.0 and its local Mathlib:

* A combined-source diagnostic, replacing imports by `import Mathlib` and concatenating exact bodies in manifest order, found that all four `R*.main` reductions elaborate, with exactly `[propext, Classical.choice, Quot.sound]` as reported by `#print axioms`.
* The root uses `sorryAx`. Its occurrence in the type position of the first reduction does not make that conditional implication depend on `sorryAx`.
* The deepest supplied leaf **does not compile as submitted**. Errors included missing arguments to `ker_comp`, wrong direction of the dimension equality from `comapSubtypeEquivOfLe`, insufficiently specified dimension of the dual-annihilator subspace, obsolete complement dimension lemma, and coercion mismatch at the complement projection. Standalone import checking revealed additionally an unavailable submodule order helper and an unopened `finrank` namespace.
* `OMAPerfectPairingLeaf.lean` repairs these using existing APIs, explicit arguments and a product equivalence dimension identity. The namespace is standalone and does not import a root theorem with `sorry`.

## Meaning of the repaired leaf

For a finite-dimensional rational vector space V, endomorphism D, and natural number b, a perfect pairing given by an isomorphism L: V → V* and subspace A of codimension ≤ b satisfying L(Dx)(y)=0 for all x,y∈A can be constructed if rank(D)≤2b. Write r=rank(D), k=dim ker(D), s=r−min(r,b). Choose S⊆im D of dimension s, set A=D⁻¹(S), then dim A=k+s. Its annihilator has dimension r−s≥s. Choose P⊆Ann(A) of dimension s, and extend any isomorphism S→P to V→V* via complements. Then codim A=r−s≤b.

The converse is also an elementary dimension argument. For F=L∘D|A, im F⊆Ann(A), so rank F≤codim A. Also ker F embeds in ker D. Rank-nullity on V and A gives rank D≤codim A+rank F≤2 codim A≤2b. Thus the pairing criterion is sharp and says nothing by itself about the geometric origin of D or L. L need not be a geometrically induced polarization, symmetric pairing, integral form, or correspondence.

## Remaining open premises in this path

The four reductions are implications and do not prove their premises merely by being kernel checked. The deepest H3 is precisely the pairing criterion above. Other obligations include:

* R3.H1: existence of a nonempty principal open set of suitable tuples of hyperplanes (separate mathematical work).
* R3.H2 splits into R3.H2.R1.H1 finite chain-class rank, H2 period/boundary vanishing, and H3 finite tuple rational period-rank lower bound.
* That H3 splits into H1 relative power estimate, H2 two-Tate-direction comparison plus pairing, H3 universal ambient-transfer construction, H4 finite period/Betti ranks. H2 branches further into directional estimates, rank/word operator existence (deepest H1/H2), and this pairing leaf.
* The all-powers ambient comparison in R2.H3 is a substantial geometric input, not a consequence of linear algebra. The R2.H1 relative estimate is also decisive: assuming any recurrence u, its central slot count at m=1 is u(1)+1=h(1)−1 because h(0)=u(0)=1; if relative defect is zero at m=1 the strict inequality already holds there. Conversely, the host-support reduction uses H1 together with H2/H4 and ambient comparisons to force zero relative defect. Do not present H1 as an independent solved asymptotic estimate.

## Reproduction

The combined diagnostic is illustrative and not a substitute for separate module imports. To reconstruct it, concatenate all six input file bodies in order after dropping top-level import lines, prepend `import Mathlib` and append `#print axioms` of the root, four reductions and OMA.solution. Then execute:

    cd /datastore2/xavi-wg/math/Witness-State-Theory/campaign/wst435/proj435
    lake env lean --version
    lake env lean /tmp/OMACombinedAudit-20261229.lean
    lake env lean /tmp/OMAPerfectPairingLeaf-20261229.lean

See the machine receipt for exact hashes and final standalone build outcome. No canonical server or GitHub writes were made by this audit worker.
