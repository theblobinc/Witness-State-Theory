record_id: math-sigset-wisla19-20261228
record_kind: signature-set
volume_id: wisla-19-summer-school-2021
book_title: Differential Geometry, Differential Equations, and Mathematical Physics — The Wisła 19 Summer School
editors: Maria Ulan, Eivind Schneider (Baltic Institute of Mathematics)
publisher: Birkhäuser / Springer Nature Switzerland, 2021 (Tutorials, Schools, and Workshops in the Mathematical Sciences)
doi: 10.1007/978-3-030-63253-3
isbn: 978-3-030-63252-6 (print) / 978-3-030-63253-3 (eBook)
msc: 53-01, 76M60, 35A30, 35Q35, 53B50, 53D17
pages: 240
extraction: PyMuPDF text layer on vm1 (born-digital, no OCR); 374,493 chars; 182 theorem-like statements located
source_file_sha256: 0c70ba9093ec0af1580a9541b3feba92647922653e5ac167c8f94702d6e4c691
framing: The authors wrote with no knowledge of witness state theory or bijective (DUO) numeration. The WST/DUO differencing layer below is the value-add applied by this lab, not a claim about the source. Verdicts: ALREADY PRESENT / PRESENT-BUT-UNNAMED / ANALOGY-ONLY / BUILDABLE GAP.
provenance: supplied_by: Hugh (books intake, Dec 2026); extraction: PyMuPDF, node: vm1, date: 2026-12-28; github: excluded (corpus folder)

# Wisła 19 — concept signatures under WST/DUO differencing

Volume structure (verified from front matter + contents, pp. 4–10): six lecture
chapters — (1) Roubtsov & Dutykh, Poisson and Symplectic Structures, Hamiltonian
Action, Momentum and Reduction, pp. 1–30; (2) Slovák & Suchánek, Notes on
Tractor Calculi, pp. 31–72; (3) Lychagin, Symmetries and Integrals, pp. 73–122;
(4) Kushner & Matviichuk, Finite Dimensional Dynamics of Evolutionary Equations
with Maple, pp. 123–150; (5) Lychagin & Roop, Critical Phenomena in Darcy and
Euler Flows of Real Gases, pp. 151–186; (6) Duyunova, Lychagin & Tychkov,
Differential Invariants for Flows of Fluids and Gases, pp. 187–240.

---

## math-sig-wisla19-001 — Lie–Poisson bracket on the dual of a Lie algebra
- location: Ch. 1, §1.2.6 (Thm 1.2): a (non-symplectic) Poisson structure on g*;
  for linear functions F_X, F_Y on g*, {F_X, F_Y} = F_[X,Y].
- typed_zero_behaviour: the bracket degenerates at 0 ∈ g*: the zero covector is
  a singular point of the Poisson structure (rank drops), i.e. "zero" here is a
  distinguished singular state carrying type information, not an absence.
- wst_duo_differencing: DUO-math's typed zero is the same refusal to treat zero
  as featureless — here the degeneracy at 0 is exactly where the structure
  changes type. The lab reads the singular locus as a typed-zero record.
- verdict: ANALOGY-ONLY
- candidate_matches: DUO Projection lab (Witnessed Lie Algebras — bracket-level
  witness distinctions, e.g. [H,E] 2 vs 0 at sl2@2 vs Heisenberg@2).
- cheapest_verification: textual restatement — check whether the Projection
  lab's bracket witnesses already record degeneracy-at-zero as a typed state.
- present_day_status: still-load-bearing (Poisson geometry is a live research
  area and underlies geometric integrators).

## math-sig-wisla19-002 — Darboux canonical form
- location: Ch. 1, Thm 1.1 (Darboux): locally ω = Σ dq_i ∧ dp_i; canonical
  coordinates exist near every point of a symplectic manifold.
- typed_zero_behaviour: n/a (normal-form statement).
- wst_duo_differencing: a normal-form theorem — every object of the class is
  locally identical to one canonical representative. DUO normal forms for typed
  arithmetic play the same role: collapse of a class to a canonical witness.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS canonical signature forms; Collatz lab normalisation
  of typed words.
- cheapest_verification: textual — no computation implied.
- present_day_status: still-load-bearing.

## math-sig-wisla19-003 — Maurer–Cartan flatness as integrability certificate
- location: Ch. 2, Thm 2.1: a g-valued 1-form ω integrates to f: U → G with
  f*ω_G = ω iff dω + ½[ω, ω] = 0.
- typed_zero_behaviour: the curvature 2-form dω + ½[ω,ω] is a quantity whose
  vanishing certifies the construction; nonzero curvature is precisely the
  obstruction, and it is a typed (g-valued) object, not a bare failure flag.
- wst_duo_differencing: this is the witness pattern in classical dress — an
  obstruction carried as data (a TypedDelta analogue) whose typed zero is the
  certificate. WST adds nothing to the theorem; it names the pattern.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: Hodge lab (curvature/Pham-basis certificates); WCAS
  obstruction records in the differential component library.
- cheapest_verification: textual restatement of Thm 2.1 in witness form
  (certificate = the pair (ω, curvature) with curvature typed-zero).
- present_day_status: still-load-bearing (Cartan geometry, gauge theory).

## math-sig-wisla19-004 — Frobenius integrability (closure under commutator)
- location: Ch. 3, Thm 3.1: a distribution P is completely integrable iff its
  module D(P) is closed under the Lie bracket of vector fields.
- typed_zero_behaviour: n/a.
- wst_duo_differencing: integrability is certified by a closure check — the
  same shape as WCAS closure/attainment checks (a set of generators is a
  solution iff it is closed under the operation). The certificate is the
  closure computation itself.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS Cartan-ladder closure verifications (A_n, D_n
  families confirmed by closure computations).
- cheapest_verification: textual.
- present_day_status: still-load-bearing.

## math-sig-wisla19-005 — Tractor calculus (normalised invariant bundles)
- location: Ch. 2 (Slovák & Suchánek): tractor bundles for parabolic/Cartan
  geometries carry a canonical (normal) connection; computations become
  invariant once the normalisation is fixed.
- typed_zero_behaviour: n/a.
- wst_duo_differencing: the normal tractor connection is a canonical choice
  that removes gauge ambiguity — a normalisation witness attached to the
  geometry, analogous to carrying the witness that fixes a DUO representative.
- verdict: ANALOGY-ONLY
- candidate_matches: Hodge lab (normalised bases — the integral Pham basis is
  a normalisation of the same flavour).
- cheapest_verification: textual.
- present_day_status: still-load-bearing (conformal geometry, general
  relativity, parabolic geometries).

## math-sig-wisla19-006 — Symmetries and differential invariants
- location: Ch. 3 (Lychagin) and Ch. 6 (Duyunova–Lychagin–Tychkov, Thm 6.1–6.2):
  symmetry algebras of PDEs/flows; differential invariants separate orbits and
  classify equations (e.g. symmetry algebra of the Euler system = ϑ⁻¹(h_t);
  thermodynamic states admitting 1-dimensional symmetry algebras classified).
- typed_zero_behaviour: the generic case has symmetry algebra h_t = 0 — the
  typed zero here is informative: trivial symmetry algebra is a classification
  result, not missing data.
- wst_duo_differencing: this lab's own signature practice IS differential-
  invariant thinking applied to arithmetic: a signature is the invariant that
  separates classes of circuits/words. The source supplies the classical
  theory of the lab's house method.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: WCAS signature discipline (motif/signature records);
  Projection lab fibre-cost invariants M(P,X,C).
- cheapest_verification: textual — cite Ch. 6's orbit-separation criterion
  alongside the lab's signature records.
- present_day_status: still-load-bearing.

## math-sig-wisla19-007 — Thermodynamic Legendre pair / extremal measure
- location: Ch. 5, Thm 5.1: solution via ρ = Z(λ)⁻¹ e^⟨λ,X⟩ with
  Z(λ) = ∫ e^⟨λ,X⟩ dq; measurement states form the manifold
  L_H = {x = −∂H/∂λ}, H(λ) = −ln Z(λ); J|_{L_H} = I.
- typed_zero_behaviour: n/a.
- wst_duo_differencing: the Legendre transform pairs (λ, x) involutively —
  a witnessed pair in which each side reconstructs the other; the partition
  function Z is the single scalar from which the whole state manifold is
  derived by differentiation (a generating witness).
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS observer/probe duality; Hodge lab generating-
  function certificates.
- cheapest_verification: textual.
- present_day_status: foundational and still load-bearing in statistical
  mechanics; the contact-geometric formulation is a minority but active line.
