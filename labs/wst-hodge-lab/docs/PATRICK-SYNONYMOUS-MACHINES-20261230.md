# Patrick Kelava — Functionally Synonymous Machines: Adjudication

Date: Dec 30, 2026. Work id: patrick-synonymous-machines-20261230.
Source: proposal by Patrick Kelava (S€GF4ULT [BCAN]), relayed by Hugh Armstrong on
Dec 30, 2026 at 10:55 PM, 11:02 PM and 11:14 PM (America/Whitehorse). Adjudication
by Muse. This record is Hugh's to relay; nothing was sent to Patrick.

Verification status: every test below ran in exact integer and rational arithmetic
(Python standard library only) on prod3 and on vm1 via the carrier pattern, and the
two runs' outputs are byte-identical (results JSON, 3,139 bytes, sha256
ae46fce7c1e7801bb6f2b3d7619470239117b82c31c5c35ec0313105e529edc8; test script
sha256 acfc00cdb08e10259b35ca4f7e601001d74b0648422939ac6e8d1e2f3529b53c, staged on
the recurrence share under patrick-synonymous-20261230/). No computation ran on
prod4. The model is the finite cyclotomic setting of the earlier records
(PATRICK-CHECKSUM-HALTING-VARIANTS-20261230.md and
FERMAT-114-PHAM-MARKING-20261230.md): the field Q(zeta_114), its 114 character
powers, coordinate rank 36, relation rank 78.

## The proposal, restated

Generate functionally synonymous Turing machines: same computed result, but with
gate/transition structure algebraically independent, "such as the computation
function for two algebraically independent transcendentals". Permuting one machine
then yields different results that never approach the original; the pair shares a
common link (a UTM) that equalizes their input; each machine yields an algebraic
part and a transcendental residual, the residuals differing in transcendence, with
periods constant across the pair but never the same. Follow-ups: a third machine
whose algebraic part is perturbed while the transcendence stays the same (Patrick
himself: "potentially not viable"), and full algebraic independence such that no
fourth machine could reconstruct the first machine from the second machine's
series read backwards, nor predict a series' latest bit from its penultimate bit.
The Gamma function was floated at 11:14 PM and retracted in the same message
("nope").

In the finite model, a "machine presentation" is a choice of primitive root
g = zeta_114^u (a unit u) together with its power basis; the computed function is
the character readout F(a) = Tr(zeta_114^a) on the finite domain Z/114 (the
Ramanujan-sum values, 8 distinct outputs); the "series" or intermediate trace of a
presentation at input a is the coordinate vector of the evaluated character in the
presentation's own basis, pulled back to common coordinates.

## Verdicts

**Overall: HOLDS WITH CORRECTION.** The architecture Patrick describes —
synonymous presentations, an ambiguity fibre over one readout, separation that is
exact rather than asymptotic — is real, and every piece of it is verified below in
the finite model. Two of the six component claims are refuted as stated (C2, C6),
and the corrections are the substance of this record.

**C1 — Functionally synonymous machines exist (same result, different internal
structure). HOLDS.** (Test T1.) The natural presentation in Q(zeta_114) and the
Galois-conjugate presentation (generator zeta^5) compute F with outputs equal on
every input: 114 of 114 equality checks pass, computed by two genuinely different
routes (power-basis trace weights versus a direct Galois sum in the conjugate
presentation; the two trace-weight vectors are themselves equal, as trace is
Galois-invariant). The presentations are not the same machine inside: their
multiplication-by-generator matrices differ in 141 of 1,296 entries. Toy anchor
at level 3 (conjugation by u = 2): 3 of 3 checks pass, matrices differ in 4 of 4
entries.

**C2 — The synonymous structures can be algebraically independent, as two
algebraically independent transcendentals are. REFUTED as stated.** (Test T2.)
In the finite model the two presentations are conjugate, and conjugates are
maximally algebraically DEPENDENT, the opposite of independent. The value ranks
are 36 (presentation A), 36 (presentation B) and 36 jointly: the joint value rank
is strictly less than the sum 72, because the two value spaces are not merely
overlapping but identical. The relation ranks are 78 and 78 (the checksum
record's anchor, reproduced), while the joint relation rank of the concatenated
228-entry family is 192, exceeding the direct-sum prediction 156 by exactly 36 —
the dimension of the shared value space. The excess is fully accounted for by
explicit shared relations: all 114 cross-identifications "A-entry 5b equals
B-entry b" (both are zeta^{5b}) were verified exactly and lie in the joint kernel,
and an integer basis of A's relation lattice together with those 114 vectors has
rank 192 modulo each of the primes 999983 and 1000003, so they span the joint
relation space over Q. The dependence is nameable in one line each way: B's
generator is zeta^5, a polynomial in A's generator, and A's generator is
(zeta^5)^23, a polynomial in B's (both verified exactly). Correction: nothing
inside Q(zeta_114) can model two algebraically independent transcendentals —
every element of the field is algebraic over Q, of transcendence degree 0, and a
primitive root and its conjugates satisfy the same irreducible polynomial
Phi_114. The finite phenomenon that does exist here is fibre ambiguity (C6), not
independence of structures. A further caution from the checksum record: even for
genuine classical constants, algebraic independence of an explicit pair (the
standard example is e and pi) is open, Schanuel-conjecture territory, so
"generate machines structured like two algebraically independent transcendentals"
names an ingredient nobody currently knows how to supply for named constants.

**C3 — Permuting one machine yields different results that never approach the
original, reaching what a fixed approximation scheme cannot. HOLDS WITH
CORRECTION.** (Test T3.) What the permutation changes is the intermediate trace,
not the result: outputs remained equal on every input at every tested level
(n = 3, 6, 19, 38, 57, 114), while the coordinate series differed at 2 of 3, 4 of
6, 18 of 19, 36 of 38, 56 of 57 and 112 of 114 inputs respectively. The L1
distance between the two series, where they differ, has minimum 3, 3, 2, 2, 2, 2
across those levels — bounded away from zero across the whole tested range and
not shrinking as the domain grows (mean distance at level 114 is 81/14, maximum
27). The correction is twofold. First, the separation is exact and discrete, not
asymptotic: distinct integer series differ by a positive integer amount, so
"never approach" has no limiting content in a finite domain — the true statement
is stronger where it applies (results are identical, series are separated by a
fixed positive distance) and empty where it does not. Second, if a permuted
machine's RESULTS genuinely differed from the original's, the pair would not be
functionally synonymous; the claim's two halves trade off against each other, and
the consistent reading is the one tested: same function, different trace.
Correction (i), applying to the reach claim generally: nothing in this
construction exceeds Turing computability. What is unreachable is unreachable
RELATIVE TO A FIXED CLASS — a fixed approximation scheme with fixed constants, a
fixed distinguisher's operations — never absolutely. Every object in the finite
model is computable by an ordinary machine, and the separation results above are
class-relative statements of exactly that kind.

**C4 — A UTM-linked pair yields an algebraic part and a residual per machine,
residuals differing in transcendence, periods constant across the pair but never
the same. HOLDS WITH CORRECTION.** (Tests T6 and T1.) The finite instance is
exact and was recomputed independently of the Pham record: for the three
Fermat-114 orbit representatives [1, 7, 78, 79, 86, 91],
[1, 13, 43, 72, 103, 110] and [1, 13, 43, 80, 102, 103], the period-side scalars
w_a = prod (1 - zeta^{a_nu}) are pairwise distinct as field elements, while
their traces agree exactly: Tr(w_a) = 152 for all three. That is "periods
constant but never the same" in finite form — one shared rational invariant,
three distinct carriers. The shared UTM of the proposal is, in this model, the
common domain and readout of T1; it does equalize input, and it carries no
further mathematical content. The correction: there is no transcendental
residual in the finite model. The w_a are algebraic numbers in Q(zeta_114);
"residuals differing in transcendence" becomes, in finite form, "residuals
differing as field elements while sharing all of their rational symmetric data
(the trace)". The phenomenon Patrick is pointing at — same invariant, different
carrier — is real; its finite shadow just has no transcendence in it.

**C5 — The third machine: algebraic part perturbed, transcendence held fixed.
HOLDS WITH CORRECTION; Patrick's own doubt is upheld in the sense that matters.**
(Test T4.) The third machine is viable as a machine: the translated generator
zeta + t is a primitive element with its own presentation, and for t = 1 its
minimal polynomial is exactly the translated cyclotomic Phi_114(x - 1), which
annihilates it (verified by exact evaluation) and differs from Phi_114. But it is
not an independent direction. For t = 1 and for t = -1/2, the perturbed constants
lie in the Q-span of the original constants plus 1, with explicit coefficients:
zeta + t = t*1 + 1*zeta, and (zeta + t)^2 = t^2*1 + 2t*zeta + 1*zeta^2, both
verified exactly. The translated generator has 36 distinct conjugates, hence
degree 36, hence generates the identical field with the identical Galois group:
the "transcendence" side of the finite model (the ambient field and its Galois
structure) is unchanged, exactly as Patrick asked, and the algebraic side, though
genuinely different as constants (a different minimal polynomial), is a fibre
member, not a new independent direction. Toy anchor: zeta_3 + 1 = -zeta_3^2
exactly — at level 3 the "third machine" is literally one of the original two
presentations. So: buildable, yes; independent, no.

**C6 — Full independence: no fourth machine reconstructs machine 1 from machine
2's series backwards, and no machine predicts a series' latest bit from its
penultimate. REFUTED as stated.** (Test T5.) The reconstruction ambiguity is real
but exactly fibre-bounded, and the fibre is small and enumerable. At level 3,
enumerating all 9 candidate presentation pairs (g, g^2), exactly 2 are
consistent with the complete structural data — the fibre {(zeta, zeta^2),
(zeta^2, zeta)}, of size 2, the Galois group, matching the checksum record. At
level 114 the fibre has size exactly 36 = phi(114): all 36 primitive roots are
annihilated by Phi_114 (36 of 36 exact evaluations) and all 36 have order exactly
114, and their relation ranks are all 78 (checked at conjugates 5 and 25). The
ambiguity is class-relative, as correction (ii) states: a distinguisher
restricted to the presentation's structural operations — rational polynomial
relations in the generator — provably cannot separate fibre members, because
every member has the identical annihilating ideal (Phi_114); but unrestricted
finite search separates them at once, since in the fixed ambient basis the
coordinates differ (coord(zeta) is not coord(zeta^5)). Non-reconstructability is
therefore a statement about a restricted observer, not about the data. The
next-bit claim does not follow at all: a computable series is always predictable
by the machine that computes it, and algebraic independence of presentations —
even where it exists — implies nothing about bit prediction. In the finite model
the "series" is a finite table, every entry of which is computable from the
presentation by finite search.

## Standing corrections

(i) Nothing in the construction exceeds Turing computability; every reach or
separation claim is relative to a fixed class (fixed approximation scheme, fixed
constants, fixed distinguisher operations), never absolute.
(ii) Non-reconstructability is fibre-bounded ambiguity, class-relative — not
absolute unpredictability. A computable series is always predictable by the
machine that computes it; the next-bit claim as stated does not follow from
algebraic independence.
(iii) The third machine is viable as a machine but not as an independent one;
T4 decides this (span membership with explicit coefficients, identical field).
(iv) The Gamma function: Patrick retracted the remark himself in the same
message. The only Gamma adjacency in our records is that the periods of Pham
cycles are Gamma quotients (Movasati, A Course in Hodge Theory, Prop. 15.1, as
used in FERMAT-114-PHAM-MARKING-20261230.md) — a neighbour of the period side of
this work, not the mechanism of the proposal.

One item is left open deliberately: Patrick's phrase "according to that one
paradoxical equation" is not identified in the relay, and this adjudication does
not depend on identifying it. If he names the equation, it can be checked exactly
by the same machinery.

## Receipts

- Test script: synm.py, sha256
  acfc00cdb08e10259b35ca4f7e601001d74b0648422939ac6e8d1e2f3529b53c, staged at
  /srv/xavi-recurrence-vm1-prepare/patrick-synonymous-20261230/ (prod3 view:
  /mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/patrick-synonymous-20261230/).
- Results: out-prod3.json and out-vm1.json, each 3,139 bytes, sha256
  ae46fce7c1e7801bb6f2b3d7619470239117b82c31c5c35ec0313105e529edc8 —
  byte-identical across the two nodes.
- Anchors reproduced from the earlier records: coordinate rank 36 and relation
  rank 78 at level 114 (checksum record); Tr(w_a) = 152 with pairwise distinct
  w_a for the three orbit representatives (Pham record).
- Standing state unchanged: this adjudication concerns the finite model only and
  discharges nothing on the Hodge side; leaf 92, R3.H2 and the root remain OPEN.
