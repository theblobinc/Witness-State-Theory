import Mathlib.RingTheory.KrullDimension.Regular

/-!
# Hodge purity, scheme layer 3: the codimension identity (local form)

Source: lab tree `docs/CYCLE_PURITY.md` §1: the graded quotient by the
triangular regular sequence has dimension 3, so every component of
the seed scheme has codimension 2 in the ambient Fermat sextic.

Mathlib's Krull height / regular-sequence machinery
(`Mathlib/RingTheory/KrullDimension/Regular.lean`, Mathlib 56a00585)
carries exactly the needed identity, for **Noetherian local** rings:
if `rs` is a regular sequence in `R`, then
`ringKrullDim (R ⧸ Ideal.ofList rs) + rs.length = ringKrullDim R`.
This module records that identity as the formal codimension content
of the purity argument.

What this does NOT give (see the obstruction record in
`docs/LEAN-PURITY-FORMALIZATION-20261231.md`): the identity is local.
The passage from the local identity at every maximal ideal to the
global statement "every component of the seed scheme in the Fermat
sextic has dimension 2" needs the regular sequence in the *global*
graded ring plus a globalization step (finite free ⇒ flat ⇒
going-down, Stacks 00HS in the classical text) that current Mathlib
does not assemble; and Cohen–Macaulayness / absence of embedded
components is not statable at all in Mathlib 56a00585 (no
`CohenMacaulay` definition exists).

Status: no `sorry`; this module is a direct application of the
Mathlib theorem.
-/

namespace WST.Hodge.Purity

open RingTheory.Sequence

/-- The codimension identity for a regular sequence in a Noetherian
local ring: quotienting by a regular sequence of length `n` drops the
Krull dimension by exactly `n`. Applied to the triangular sequences
of `HodgePuritySequence` (length 3) in a 6-dimensional local ring of
the ambient projective space, this is the formal content of
"codimension 2 in the Fermat sextic, dimension 2 components" — at
every stalk where the sequence and the dimension are available. -/
theorem codimension_identity {R : Type*} [CommRing R] [IsNoetherianRing R]
    [IsLocalRing R] (rs : List R) (hreg : IsRegular R rs) :
    ringKrullDim (R ⧸ Ideal.ofList rs) + rs.length = ringKrullDim R :=
  ringKrullDim_add_length_eq_ringKrullDim_of_isRegular rs hreg

end WST.Hodge.Purity
