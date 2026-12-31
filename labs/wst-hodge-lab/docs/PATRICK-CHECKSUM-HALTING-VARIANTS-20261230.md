# Patrick Kelava — Checksum and Halting-Variant Ideas: Adjudication

Date: Dec 30, 2026. Work id: patrick-checksum-halting-variants-20261230.
Source: two ideas by Patrick Kelava (S€GF4ULT [BCAN]), relayed by Hugh Armstrong on
Dec 30, 2026 at 10:13–10:14 PM (America/Whitehorse). Adjudication by Muse.
This record is Hugh's to relay; nothing was sent to Patrick.

Verification status: the finite tests below ran in exact rational/integer
arithmetic in local computation, and every assertion passed. A cross-node fleet
re-run of the same tests is QUEUED under this work id (a fleet dispatch for it
was refused earlier and was not retried as part of this landing). The verdicts
therefore rest on exact local computation, stated at that scope.

## Idea 1 — Algebraic independence thought of as a checksum

Patrick's statement: it might help to think of algebraic independence in terms
of a checksum — you can only construct it one way, like MD5, but you can never
certainly recover the string.

Formalization used for the test: for a tuple a = (a_1, …, a_n) in a field
extension, the "checksum" is the relation ideal ker(ev_a), the kernel of the
evaluation map from the polynomial ring sending each variable to the
corresponding a_i. Algebraic independence is the case ker(ev_a) = 0.

**Verdict: HOLDS WITH CORRECTION.**

What holds, with the deciding test data:

- The map from tuples to relation ideals is many-to-one, and the tuple is not
  recoverable from the ideal. In the exact test, the tuples (ζ, ζ²) and
  (ζ², ζ) — ζ a primitive root of unity — have the same relation ideal: both
  evaluation maps have the same maximal ideal as kernel, so the checksum is
  identical while the tuples differ. Separately, every algebraically
  independent tuple shares the same checksum, namely the zero ideal, so the
  checksum of independence is by construction the same for all of them —
  exactly the collision behaviour Patrick's analogy points at.
- In the finite character setting this lab works in, the checksum is exactly
  computable: the relation lattice among the Fermat-114 character periods has
  rank 78, computed exactly, while the lattice does not determine the
  primitive root that generated the periods. The finite version of the
  picture — computable checksum, unrecoverable generator — is therefore a
  verified fact in our setting, not only a heuristic.

The corrections:

- The kernel direction is the reverse of a hash's lossiness at the relation
  level. ker(ev_a) = 0 means the evaluation map is injective: no polynomial
  information about the tuple is destroyed in the relations, because there
  are none. The irreversibility Patrick identifies is real, but it sits one
  level up: it is the step of forgetting which generators produced the
  abstract field (or, in the test, which ordering of the tuple produced the
  ideal) that cannot be undone. The checksum analogy is correct for
  generator-recovery and incorrect if read as lossiness of relation
  evaluation itself.
- Unlike a hash, this checksum is not finitely computable in general.
  Whether specific classical constants (the standard example: e and π) are
  algebraically independent is open — Schanuel-conjecture territory. The
  computable case above is the finite character/period setting, where the
  relation lattice is finite data.
- MD5 is a poor exemplar: its collisions are constructible, so it no longer
  has the one-wayness the analogy needs. The honest comparator is a generic
  one-way function, and even then the analogy is a heuristic guide, not a
  theorem.

Classical home, recorded as a lead only: the Grothendieck period conjecture —
all relations among periods of a variety arise from algebraic cycles, with the
transcendence degree of the period field governed by the Mumford–Tate group —
is the classical statement nearest to Patrick's intuition on the Hodge side.
This is a classical identification and a lead for the period side of the
lab's work. It is NOT a bridge to leaf 92, and it must never be cited as one:
no step of the leaf-92 obligation is discharged or shortened by it.

## Idea 2 — Halting variants generated from a nonhalting variant via dead tape segments

Patrick's statement: viable halting variants can be generated from a
nonhalting variant whose extra behaviour is semantically equal to dead,
unused tape segments (or the like) inside a larger interpreted machine — so a
universal Turing machine child, for example, can be converted or morphed into
a halting variant when the right sections of its tapes are read and the
residual is trivial, and it can be replaced by the halting variant when the
halting parameters are trivial to that extent.

**Verdict: HOLDS WITH CORRECTION.**

What holds, with the deciding test data:

- Relative to a specified observation (an output projection), a composite
  machine whose divergent component writes only to tape segments that are
  never read afterwards is observationally equal to the halting variant with
  the dead component removed. In the exact finite test, the composite and
  its halting variant agreed on the observed behaviour over all 16 inputs
  tested. This is liveness / dead-code elimination, equivalently bisimulation
  up to dead state.
- The negative control separates the claim from the intuition: the same
  construction with the divergent component writing to a segment that IS
  read later fails, and it fails exactly on the disjointness condition — the
  replacement is licensed by the deadness of the segments, not by the
  superficial shape of the machine.

The corrections:

- "Semantically equal" has no content until the observation map is fixed.
  The claim is theorem-shaped only as equality after a specified projection
  whose kernel is the dead segments. In the Projection lab's language: the
  two machines lie in the same fibre of the observation projection, and the
  dead segments are precisely what the projection discards. Stated without
  the projection, the claim is under-specified.
- Deadness — that a segment is never read again, or that the residual is
  trivial — is undecidable in general (a Rice-theorem / halting-problem
  obstruction). The conversion therefore exists exactly when a deadness
  certificate is supplied: a syntactic bound, a head-range invariant, or a
  finite check over a provably closed region. The certificate is the content
  of the claim, not a detail beneath it.
- The clean instance of Patrick's UTM-child picture is the case where the
  simulated child has itself halted and only the parent's bookkeeping
  diverges on dead state. A child that diverges on live tape is not
  convertible, and no reading of "the right sections" changes that.

Cross-links recorded: in the programme's typed language, this idea splits the
single classical state "non-halting" into distinct typed states — divergence
with live effect, and divergence confined to dead segments — of which only
the first is semantically non-halting under the observation. That typing is
the same discipline as the lab's typed-zero rule (distinct propositions kept
as distinct records), and the fibre formulation belongs to the DUO Projection
lab's observation/fibre machinery. Neither cross-link discharges any open
obligation in either lab.

## Standing state

Both ideas: HOLDS WITH CORRECTION, at the scope of the exact local tests
above; cross-node fleet re-run QUEUED under work_id
patrick-checksum-halting-variants-20261230. Leaf 92, R3.H2, and the Hodge
root remain OPEN and are untouched by this record.
