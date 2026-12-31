# Bridge domination hunt — the F114 cylinder pattern tested against the bridge character (Dec 31, 2026)

Work identity: `hodge-bridge-domination-hunt-20261231`. Typed outcome:
**PATTERN ABSENT** — the bridge character (39,57,63,80,103) fails the
F114 cylinder-split pattern at its first, character-dependent step (the
Kummer identity), for every unit multiple and every entry permutation,
and the failure carries a one-line certificate (the order-2 entry 57,
§5). The cylinder route to a domination for Ũ_(39,57,63,80,103) is
therefore closed by an exact finite argument, not merely unfound.
GAP-PS-3's bridge host remains OBSTRUCTED; the missing witness named in
U15 §6 is unchanged. No finite pattern in this record is presented as a
geometric domination, and nothing here is a proof of or against the
existence of a domination of some other shape (§6).

Sources read in full for the pattern extraction: `docs/U15-DIAGONAL-
DISCHARGE-20261231.md` (§§0–6), `docs/F05-ALPHA1-RULED-SOURCE-
VERIFICATION-20261231.md`, `docs/CHATGPT-FERMAT114-EXPLICIT-ALPHA2-
SOURCE-20261231.md`, `docs/REVIEW-F114-DEGREE-FREE-CYLINDER-SPLIT-
20261231.md` (§§A–F), `docs/PROP-SUPPORT-RESIDUE-20261231.md`.

## 1. The question

The proper-support residue record closed GAP-PS-3's cheapest point as
OBSTRUCTED by a named absence: for the bridge quotient
Ũ_(39,57,63,80,103) there is no domination input in-tree — no dominant
rational map to the quotient (or a resolution) from Z × P¹ with
dim Z ≤ 2, and no explicit CH₀-support bound of dimension ≤ 2. The host
is precheck-clean (invariant H^{3,0} count 0, cross-node verified in the
residue lane; degree-222 (2,1)-profile invariant count 52). This lane
hunts for the missing input in the finite character/profile model,
following the shape of the two cases that succeeded.

## 2. How the two successful cases worked at the finite level

**α1 = (1,25,43,57,102) — a bespoke ruled source, NOT a cylinder.**
α1's domination (F05, cross-node verified by Us) is the surface S cut
out by the 26-equation system of upstream's SOURCE.md: polynomials
a,b,c,y in T of degrees ≤ (7,2,3,12) (28 coefficients) subject to the 25
coefficient equations of P = a³c + abc⁵ + a²b⁵ + y² + T⁵bc plus the mark
c(1) = −1, with a marked point over F₃. The finite datum is: all
residuals vanish mod 3 at the marked point; the 26×26 Jacobian has rank
26 mod 3 there (S smooth of dimension 2, local parameters a(1), y(1));
the augmented 28×28 Jacobian has determinant exactly 1 mod 3 (the
Hensel unit); and the weighted substitution identity
F = t^{−120} P(t^{19}) for (A,B,C,Y) = (t^{−35}a(t^{19}), t^{−10}b(t^{19}),
t^{−15}c(t^{19}), t^{−60}y(t^{19})) holds exactly over ℚ — the mechanism
by which coefficient points give P¹-curves in the quotient. α1 also has
a birational torus model with its own Kummer relation
(w^{114} = x₀x₁²⁵x₂⁴³x₃⁵⁷, exponent identity (114,114,0,114)), but that
model is not of the cylinder shape below, and the domination rests on
the S-source, not on it.

**α2 = (39,63,68,80,92) — the cylinder-split (F114).** Here the entire
construction is one fixed, character-independent monomial package plus
one character-dependent finite datum. On P³ with coordinates (r,s,t,u),
the cubic family is F_c = c₀tu² + c₁t³ + c₂rs² + c₃r²u + c₄su², the
monomial map is x_i = (c_i/c₄)·term_i/(su²) for the five terms
term = (tu², t³, rs², r²u, su²), and w = w_c·rt/u². The character enters
ONLY through the weight vector A: the quotient by ker χ_v is modelled
by the Kummer cover w^{114} = ∏_{i=0}^{3} x_i^{A_i}, where A is a unit
multiple of the character (A = 13·α2 mod 114 = (51,21,86,14,56);
multiplying by a unit mod 114 does not change the kernel). Everything
else in the F114 review — smoothness of F_c at c = (1,1,1,1,−4), the
tangent expansion L = 3p − 2q + 4h, Q = (p+q)² + 3h², C = pq² + h³, the
discriminant −1200 of 4Q on ker L, the resultant Res(4Q,4C) = 678352,
the h−q transversality resultant 112h², the root-locus and differential
argument — involves F_c alone and never mentions A.

## 3. The pattern, defined before the search

A character v (5 entries, Σv_i ≡ 0 mod 114, gcd(114, v) = 1) admits the
F114 cylinder pattern iff some unit u ∈ (Z/114)× (36 units) gives
A = (u·v_i mod 114) (least residues 0..113) satisfying, over Z exactly:

- (K1) primitivity: gcd(114, A₀,…,A₄) = 1 (A's kernel is the full
  kernel, |K_v| = 114³);
- (K2a) Σ_{i=0}^{3} A_i·(exp(term_i) − exp(su²)) = 114·(1,0,1,−2) —
  the review's form: the A-weighted exponent sum of the four monomial
  components equals the exponent vector of (w_c·rt/u²)^{114};
- (K2b) Σ_{i=0}^{4} A_i·exp(term_i) = (114,228,114,228) — the source
  note's form. The two defects differ by
  defect(K2b) − defect(K2a) = (ΣA_i − 228)·(0,1,0,2), so the forms are
  equivalent given ΣA_i = 228.

If (K1)–(K2) hold, the rest of the F114 machine is inherited verbatim:
the tangent package is character-independent, so the specialization,
smoothness, root-locus étaleness and the rank-3 differential argument
apply to the new quotient unchanged, and the paper-level steps that
remain are exactly the ones the F114 review audited for α2 (Kummer
cover étaleness on the torus, the slice S₀ through c*, the moving-root
section, passage to a smooth projective compactification and to a
resolution of the quotient, then U15 §§3–4's Bloch–Srinivas argument).
The finite datum is NOT itself a domination; it is the exact finite
input the geometric construction consumes.

Search space (complete for this pattern; no sampling): primary — all
36 unit multiples of v as ordered; extended — all 36 unit multiples of
all distinct permutations of v's entries (coordinate relabelings of P⁴
give isomorphic quotients, so a pattern found under a permutation is a
pattern for an isomorphic host). Cross-check — an independent exact
rational row-reduction of the (K2) system: enumerate ALL integer weight
vectors satisfying (K2a)+(K2b) with entries in [0,113], and intersect
with the characters' orbits. Controls: α2 must pass (at u = 13 with the
recorded A); α1's outcome is recorded as it falls (its verified
domination is the §2 S-source, so the cylinder test is a genuine
question about it, not a control that must pass). The character-
independent tangent package is re-verified once, exactly, so this
record is self-contained.

## 4. Execution

Driver: pure Python stdlib, exact integer/Fraction arithmetic,
`driver.py` sha256
`8944cf09b3b15e1c6bf2317a0370158f1cb25315ae4f8cd07655f54b2aeaa549`,
staged on the recurrence share under `bridge-domination-hunt-20261231/`
and run detached on prod3 (tbi-production-3) and vm1 — never on prod4.
Receipts: `results-prod3.json` and `results-vm1.json` in the same
staging directory, **byte-identical, sha256
`a1e9a07d38172eeb83e841c5e1f10e6b697b9c1459fa5e3b6a858b926c896c67`**,
error files empty on both nodes; a copy of the receipt is landed in
this lab's tree at `results/bridge-domination-hunt-20261231.json`
(same sha). The tangent-package control passes in full: constant term
zero and L, Q, C match the review's forms exactly; the ker-L
restrictions 4Q = 25p² + 40ph + 28h² and 4C = 9p³ + 24p²h + 16ph² + 4h³
match; discriminant −1200; Res(4Q,4C) at h = 1 is 678352; the
transversality resultant at h = 1 is 112 — all as recorded in the F114
review §A.

## 5. Results

**The admissible set is a single line, with exactly 12 integer
points.** Solving (K2a)+(K2b) over ℚ gives a one-parameter family
(particular point (114,0,114,0,0), direction (−9/8, 3/8, −1/2, 1/4, 1)
in the A₄-parameter), i.e. A(k) = (114−9k, 3k, 114−4k, 2k, 8k). Its
integer points with all entries in [0,113] are exactly the 12 vectors
A(k) for k = 1..12, with gcd(114, A(k)) = (1,2,3,2,1,6,1,2,3,2,1,6);
the primitive ones are k ∈ {1,5,7,11}:
(105,3,110,2,8), (69,15,94,10,40), (51,21,86,14,56), (15,33,70,22,88).

**Control α2: PASSES, exactly as recorded.** Its unit orbit meets the
admissible set in precisely the four primitive points, at units
u = 13 (A = (51,21,86,14,56), the review's vector), 53, 67, 107. The
extended search finds no further passes: the identity permutation is
the only one that works. So among primitive characters, the admissible
set's primitive part is a single unit orbit — α2's.

**Control α1: FAILS the cylinder pattern** (no pass, primary or
extended; every one of the 8 component equations of (K2) fails for
every one of the 36 unit multiples; least-bad defect L1 = 312 at
u = 1). This is consistent with the record: α1's domination is the
F05 S-source of §2, a different finite shape. The cylinder pattern is
therefore known to be a sufficient shape, not a necessary one — a
point §6 uses.

**Bridge character (39,57,63,80,103): NO PASS, anywhere in the defined
space.** Primary search: zero of 36 unit multiples satisfies (K2);
every one of the 8 component equations fails for every unit multiple
(failure count 36/36 per component). Extended search over all 120
distinct entry permutations × 36 units: zero passes. Least-bad unit
multiple: u = 97, A = (21,57,69,8,73), defect (−29,−17,78,−32) against
both (K2a) and (K2b), L1 = 312 — no near miss.

**The one-line certificate.** The bridge tuple contains the entry 57,
the unique element of order 2 in Z/114: u·57 ≡ 57 (mod 114) for every
unit u, so every unit multiple of the bridge character contains 57, and
permutations only move it. But no coordinate of any admissible vector
A(k) (k = 1..12) equals 57: the coordinate value sets are
{114−9k} = {105,96,87,78,69,60,51,42,33,24,15,6}, {3k} ⊆ [3,36],
{114−4k} = {110,106,…,66}, {2k} ⊆ [2,24], {8k} = {8,16,…,96} — 57 is
in none of them. Hence no unit multiple or permutation of the bridge
character can satisfy (K2). (α1 also carries a 57 entry, at position 3,
and also fails — the same certificate applies to it. α2 has no 57
entry.) Structurally: the F114 cylinder singles out, among primitive
characters, exactly the permutation-closure of α2's unit orbit, and the
bridge character is separated from it by its 2-torsion entry.

## 6. Typed outcome and what it does not do

**PATTERN ABSENT.** The bridge character fails the F114 cylinder-split
pattern at the Kummer-identity step — the first and only character-
dependent step of the construction; the character-independent tangent
package is intact (re-verified, §4), so the failure is isolated
exactly there. Consequences, stated at their exact strength:

- There is no Kummer cover of the F114 monomial shape for the bridge
  quotient: no choice of unit multiple or coordinate relabeling makes
  the fixed monomial map land on the bridge character's cover. The
  cylinder route to an r = 2 certificate for Ũ_(39,57,63,80,103) is
  closed by this exact finite argument — the GAP-PS-3 obstruction for
  this host is sharpened from "no domination input exists in-tree" to
  "no domination input of the cylinder shape exists at all".
- This does NOT exclude a domination of a different shape. The one
  other shape known in this programme is the F05-style bespoke ruled
  source (a marked-point surface over F₃ with a Hensel-unit Jacobian
  and a weighted substitution identity), which is how α1 — the other
  character the cylinder pattern rejects — got its certificate. For
  α1 that construction arrived as an explicit upstream document; no
  analogous source for the bridge quotient exists in-tree, and
  producing one is a construction problem, not a search problem of the
  kind run here.
- The missing witness for GAP-PS-3's bridge host therefore stands
  exactly as U15 §6 named it — a dominant rational map from Z × P¹
  (dim Z ≤ 2) or an explicit CH₀-support bound of dimension ≤ 2 — with
  the cylinder family now removed from the search space. Leaf 92 and
  obligation (b)'s universal form remain OPEN.
