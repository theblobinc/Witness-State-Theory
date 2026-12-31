# W2 — Death-depth census over the 367 surviving residue classes mod 8192

**Work item:** W2 of `docs/LTS-COLLATZ-WORKLIST-20261230.md` (desk step
`…R1.H1.R1.H1.R1.H2.R1.H2`, @Twalways's 367-class open core).
**work_id:** `collatz-lts-w2-death-depth-20261231`. **Date:** Dec 31, 2026.
**Status:** COMPLETE as a census. Everything in this document is
**computational evidence, not proof**, and W2 is **not a submission
candidate** (per the work list; the formalized sibling W2b is separate
future work).

## 1. The survivor list, derived and verified

The 367 classes were derived from the mirror records, not taken on trust.
From `upstream/open-math-agents-collatz/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R1.lean`:

- the mod-1024 surviving list (H2's 64-list) has exactly 64 entries
  (first 27, last 1023);
- the eliminated list (H1's 145-list) has exactly 145 entries
  (first 191, last 8159), and the identical list appears in the same
  file's H2 restriction and in the proof file
  `proofs/…R1.H1.R1.H1.R1.H2.R1.H1.lean` — all three copies agree exactly;
- the classes mod 8192 whose mod-1024 reduction lies in the 64-list
  number exactly 512, all 145 eliminated classes lie inside those 512,
  and the survivors number exactly **512 − 145 = 367**;
- the lab's four P2 window starts are all survivors and none is in the
  eliminated 145: 703 (≡703 mod 1024), 1055 (≡31), 1407 (≡383),
  2111 (≡63).

## 2. Method — the desk's own cylinder criterion

The census measures the lift-tree death depth in exactly the sense of
the desk's H2 statement: a seed stays inside the Terras cylinder mod
2^K when every prefix t of its orbit with e(t) ≤ K satisfies
2^{e(t)} ≤ 3^{o(t)}, where e(t) and o(t) count the even and odd terms
among the first t unaccelerated Collatz steps. A lift x of a surviving
class at level K (x = r + j·8192, 0 ≤ j < 2^{K−13}, K = 13…20) is
**non-contracting at level K** when it has no prefix t with
3^{o(t)} < 2^{e(t)} and e(t) ≤ K. The search for such a prefix is
finite and short: odd terms are isolated in the unaccelerated map
(3x+1 is even), so o(t) ≤ e(t)+1 and any prefix with e(t) ≤ K has
t ≤ 2K+1. The comparison 3^o < 2^e is exact (128-bit integer arithmetic
while o ≤ 80 and e ≤ 120, which covers every case that arises at these
levels). The **death depth** K*(r) is the largest K ≤ 20 at which at
least one lift of r is non-contracting; K* = 20 with the censoring flag
means a lift still survives at the probe bound 2^20, per the work
list's cheapest-first-probe specification (lift depth to 2^20).

For each class the census also records, over all 128 lifts at level 20,
the accelerated (Syracuse) first-descent depth: the least number of
accelerated steps after which the orbit first drops below the starting
lift, searched to a bound of 1000 accelerated steps, with any lift
failing to descend inside that bound to be named individually (there
were none — see §4).

**Execution (elastic, per Hugh's Dec 31, 2026 directive):** one C
program (`src/lts_w2_census.c`, sha256 `db2985ee…`), compiled with
gcc -O2 on each node, run as eight detached shards in parallel —
shards 0–3 on prod3 (`tbi-production-3`, pids 1630012–1630015) and
shards 4–7 on vm1 (pids 288138–288148) — plus a cross-check sample of
the nine classes with r ≡ 0 (mod 37) computed independently on both
nodes. No computation ran on prod4. The two cross-check outputs are
byte-identical (sha256 prefix `321ee8d488bb1351` on both nodes).

## 3. Headline result

**No class dies by 2^20.** Every one of the 367 surviving classes has
K* = 20, censored: at the probe bound, each class still carries
non-contracting lifts. The lift tree thins substantially but does not
close at this depth. Surviving lifts per level (of 367·2^{K−13}
total lifts):

| level K | lifts | surviving | fraction |
|---|---|---|---|
| 13 | 367 | 367 | 1.000 |
| 14 | 734 | 734 | 1.000 |
| 15 | 1,468 | 1,295 | 0.882 |
| 16 | 2,936 | 2,114 | 0.720 |
| 17 | 5,872 | 4,228 | 0.720 |
| 18 | 11,744 | 7,495 | 0.638 |
| 19 | 23,488 | 14,990 | 0.638 |
| 20 | 46,976 | 27,328 | 0.582 |

Two internal consistency checks validate the instrument against the
desk's own records. First, at level 13 all 367 class representatives
are non-contracting under the e ≤ 13 cylinder criterion — the census
independently reproduces the desk's survivor set (the 145 eliminated
classes are exactly the ones with a contracting prefix at e ≤ 13).
Second, at level 14 every lift of every class still survives; the
first lift deaths appear at level 15.

## 4. Distribution over classes at 2^20

Per class, the fraction of its 128 lifts still non-contracting at
level 20 ranges from 0.352 to 1.000 (median 0.711, mean 0.582). The
thinnest classes retain 45 of 128 lifts; among them are 63, 71, 103,
127, 155, 239, 359, 411, 415 and 479 (all ≡ their value mod 1024).
At the other extreme, class 8191 retains all 128 lifts, and classes
5359, 6303, 7167 and 7935 retain 127. The contraction data at the
censoring level are uniform in shape: every contracting lift at level
20 contracts with least (t, e, o) satisfying e = 20 and o = 12 at the
slow end (t up to 32), i.e. the deaths that do occur at this depth are
exactly at the corridor boundary 3^{12} vs 2^{20}.

The lab's four P2 window classes behave like the hard core they were
drawn from:

- **703** and **1055**: survivor counts per level 1, 2, 4, 8, 16, 31,
  62, 119 — 119 of 128 lifts alive at 2^20; accelerated first-descent
  over the 128 lifts at level 20: min 11, lower-median 19 (703) / 20
  (1055), max 73 (703) / 85 (1055); no lift fails to descend.
- **1407** and **2111**: survivor counts 1, 2, 4, 7, 14, 25, 50, 91 —
  91 of 128 alive at 2^20; first-descent min 10, lower-median 15,
  max 51 (1407) / 56 (2111); no lift fails to descend.

Across all classes, the per-class lower-median accelerated
first-descent depth at level 20 has median 14, the largest per-class
maximum is 115 (class 3431, followed by 111 for class 3739 and 110
for class 3823), and **every one of the 46,976 lifts descends within
1000 accelerated steps** — no representative is left unnamed or
silently dropped.

## 5. Companion run (representative contraction, widened bound)

A first run with the contraction test widened to least t ≤ 1000 with
no cap on e (data:
`data/lts-w2-representative-contraction-run1-20261231.csv`) found that
every lift representative at every level contracts under that test —
the slowest being the level-13 representatives 703 and 1407 at
t = 132 with (e, o) = (81, 51). This is recorded because it is the
honest companion fact, but it is **not** the death-depth measure: with
e uncapped the test measures each representative's own eventual
descent, not the class's cylinder survival, and it must not be quoted
as a sieve result. The two runs together delimit the situation
precisely: representatives always descend, yet the cylinder patterns
that would let a never-descending seed persist are still present in
every class at 2^20.

## 6. What this means for the work list

- W2's table is complete to the specified probe depth: the death
  depth of all 367 classes is **≥ 2^20 (censored)**; no class becomes
  eliminable by a finite check in @Twalways's H1 pattern at any
  modulus up to 2^20 under the cylinder criterion. W2b therefore has
  no newly eliminated classes to formalize at this depth; its next
  probe is the same census deepened (2^24–2^28), where the thinning
  rates measured here (roughly ×0.64–0.72 of lifts surviving per two
  levels in the tail) can be tested for a level at which the first
  class actually dies.
- The per-level survivor counts and the level-20 survivor lists in
  the data file are the input the P2 programme needs for targeting:
  the surviving lifts at 2^20 are the explicit finite set of cylinder
  patterns any further sieve, corridor, or envelope argument must
  address.

## 7. Files and receipts

- Data (cylinder census, one row per class, all levels):
  `data/lts-w2-death-depth-census-20261231.csv`
  (sha256 `b78c6aa5c91b8da4486d4801b53b4e00429ddea5021d7b2ed502794256e4e5e4`).
- Data (widened companion run): `data/lts-w2-representative-contraction-run1-20261231.csv`
  (sha256 `61054c3cffb0a4abc559a9d942568e799a0ddb987dddc5647f569c8c6eec360f`).
- Program: `src/lts_w2_census.c` (sha256 `db2985ee76546c6e4d121b2bbdef4c6123aa0749bb1b74c55c19f660a93d8ed6`).
- Survivor-list derivation receipt: prod4
  `/datastore4/xavi-wg/authvm-diag/w2-survivors-20261231.json`.
- Shard outputs and node receipts: recurrence share
  `w2-20261231/out-prod3/`, `w2-20261231/out-vm1/`,
  `w2-20261231/receipt-prod3.json`, `w2-20261231/receipt-vm1.json`.
- Cross-check: nine sample classes computed on both nodes,
  byte-identical (sha256 prefix `321ee8d488bb1351`).

*Computational evidence only. Nothing in this document discharges any
desk step, and nothing here is a submission candidate.*
