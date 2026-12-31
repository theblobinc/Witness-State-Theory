# Affine-Filter Attack — Final Record (Dec 31, 2026)

Work identity: `collatz-affine-filter-attack-20261231`. Lane CLOSED by this record.
All computation exact arithmetic, on prod3/vm1 only. Receipts: `results/affine-filter-attack-20261231/`
(copied from the recurrence share folder `affine-filter-attack-20261231/`, sha-verified on read-back).
Everything below is computational evidence at the stated finite scope, never a proof.

## 1. H2 box extension — MITM enumeration, witness cap 3 (VERIFIED to k ≤ 30)

Meet-in-the-middle box enumerator over positive words, testing the H2 integrality
condition: for a non-all-ones word with 2^A > 3^k, the fixed-point quotient
S/(2^A − 3^k) must not be a positive integer ≠ 1.

| Range | Node | Probes | Integral quotients | Identity of quotients |
|---|---|---|---|---|
| k = 1–17 | vm1 | 291,267 | 17 | all [2]^k, x = 1 |
| k = 18–26 | vm1 | 72,608,539 (5.77 s) | 9 | all [2]^k, x = 1 |
| k = 27 | prod3 | 41,086,334 | 1 | [2]^27, A = 54, x = 1 |
| k = 28 | prod3 | 123,129,158 | 1 | [2]^28, A = 56, x = 1 |
| k = 29 | prod3 | 132,695,096 | 1 | [2]^29, A = 58, x = 1 |
| k = 30 | prod3 | 397,696,536 | 1 | [2]^30, A = 60, x = 1 |
| **k = 1–30 total** | | **767,506,930** | **30** | **all the all-ones family at x = 1** |

The k = 27–30 unit ran detached on prod3 (wall 74.48 s for the four lengths) and its
receipts (`mitm_hits_27_30.txt`, `mitm_stats_27_30.txt`) are terminal: TOTAL
probes = 694,607,124, modmatch = 4, integral = 4, hits = 4. Within the box at
witness cap 3, no non-all-ones word of length ≤ 30 carries an integral fixed-point
quotient ≠ 1. This extends the W7 attack's H2 enumeration evidence to k ≤ 30;
H2 as a universal statement remains OPEN.

## 2. DFS filter measurement — independent confirmation at length 15 (vm1)

Depth-first enumeration of the length-15 sub-box: 21,523,360 nodes visited,
20,993,253 returning words, exactly 15 integral quotients — all [2]^k at x = 1,
independently confirming the MITM result at this length by a second method.

Per-filter pruning over the 20,993,238 non-integral returning words (the three
reviewed necessary conditions from the affine review, §C/§16):

| Filter | Rejects |
|---|---|
| (a) Valley mod-12 classification | 11,743,624 |
| (b) Product bound | 9,249,608 (inapplicable to exactly the (a)-reject set) |
| (c) Outgoing-run congruence | 20,966,279 |
| **Union of (a)+(b)+(c)** | **20,993,237 of 20,993,238** |

Exactly ONE non-integral returning word passes all three filters. The filters are
necessary conditions only, so a full pass is not a counterexample and does not
touch H2; the unit did not print the word, so it is recorded as an unnamed full
pass. The filters jointly prune all but one of ~21 million non-integral returning
words at length 15 — they are a strong sieve in front of the integrality test, not
a substitute for it (consistent with the frontier scan's §22 finding that the CRT
class contributes pruning and sign separation, not deciding power).

## 3. Borderline product-bound recheck — VACUOUS

`dfs_close.txt` is empty (0 bytes, sha256 e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855,
the empty-file hash): zero borderline product-bound cases existed, so the exact-arithmetic
recheck had no input. The near-miss file's smallest relative remainder is 4.12e-07,
far outside the 1e-9 borderline band — consistent with the empty close set.
A prior attempt to launch `exactcheck.py` against this empty input returned an
UNKNOWN outcome after a safety refusal removed the call; it was NOT resubmitted.
By-effect verification on Dec 31, 2026: `exactcheck.json` does not exist in the
share folder. Since its input set is empty, its expected output is an empty
close-word list either way. State recorded honestly: recheck vacuous, launch
outcome unknown, no resubmission made.

## 4. CRT sign separation — HOLDS, no violation (prod3, `crt_out.json`)

The two-sided CRT filter's sign classes are exact negatives mod M = 3^a·2^q;
a violation would be a word whose class is consistent with the wrong sign's cycle.
Tested over the four signed cycle controls and sampled trajectory segments:

| Control | Sign | Context tests | Failures | Separation tests | Violations |
|---|---|---|---|---|---|
| Cycle [1] | −1 | 65 | 0 | 65 | 0 |
| Cycle [5, 7, 10] | −1 | 75 | 0 | 53 | 0 |
| Cycle [17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34] | −1 | 115 | 0 | 83 | 0 |
| Cycle [1, 2] | +1 | 70 | 0 | 63 | 0 |

Sampled trajectory segments: 2,288 tests, congruence failures 0, CRT failures 0,
separation tested 2,074 times, violations 0. All four controls verified genuine
for their own sign. **Verdict: sign separation holds over every control and every
sampled segment — no defect.**

## 5. Positive controls — all behave exactly as the review established (prod3, `control_out.json`)

- Exhibited word 1^17 2^24 (k = 41, A = 65): d = 2^65 − 3^41 = 420,491,770,248,316,829;
  S mod d = 126,879,292,971,486,125 ≠ 0, so the quotient is NOT integral.
  Ratio 2^65/3^41 = 36893488147419103232/36472996377170786403. The coarse cap
  PERMITS it (coarse_permits = true); the refined cap REJECTS it
  (refined_rejects = true); the valley class cap also rejects it (smallest class
  valley 786,431 ≡ 3 mod 12, class_cap_rejects = true). Coarse permits, refined
  rejects — exactly the reviewed behaviour.
- Negative cycle, minimum 5: inverse signed ratio 9/8 — matches the peer value.
- Negative cycle, minimum 17: inverse signed ratio 2187/2048 — matches the peer value.

## 6. Receipt shas (share originals = tree copies, verified)

- mitm_hits_1_17.txt 664acde301cd7ddfddd930140a24c37bec49adcce4925935b60e0c3eeab89385
- mitm_stats_1_17.txt 7b8d839a48719e2943460d9019413a4c928df028a5fc417120acc2618c1eef64
- mitm_hits_18_26.txt bb69f5e758fe1ea055cec5543d798f5948f53f6b5ddb434797b6f9364eba5158
- mitm_stats_18_26.txt 184da43a02fbb492e617a1ffb5c3b8b29d7a6ea2a5ba35b206547603aa7b9
- mitm_hits_27_30.txt b8d942967eecd421de6126581064b254c0c3363629a12ded6ead7bd458741130
- mitm_stats_27_30.txt 9a733c6ba4156d636f240bd824bce24ef9e67709ac858378f2c0bf372fd745ee
- dfs_stats.txt 11ea1ed76b0f544204df60fcd11ccd48040eddfed9da4964bcc6f3120ae84124
- dfs_hits.txt 5f2ab206ca283f3088e365a6abdfd872f5f688c584b98b32ccebb992a72ab179
- dfs_nearmiss.txt 43bda49afcec7db04e83be04e6ada19c276d716a992195500e554c5d41ecc574
- dfs_close.txt e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 (empty)
- crt_out.json b67b14c25c13e9a609b5c1fe07ccf50c6a3ea64eb51dcce979000743c69a08d2
- control_out.json 08e738751722bb2fb16ca7e8ab3e7e63a3869ffd4a3efb1a227282226bb327e6

## 7. Position

The affine-filter attack is complete. The H2 box is verified to k ≤ 30 by MITM
and independently at length 15 by DFS with the three-filter sieve measured; CRT
sign separation holds on all controls and sampled segments; both exhibited-word
and negative-cycle controls reproduce the reviewed values exactly. Nothing here
proves H2 or excludes a cycle in general — the evidence base for the joint
word-level gate (branch §22, frontier F-2) is now in place at box scale, and the
gate's census-scale run remains the joint-gate lane's work. P1/P2 remain OPEN
and CONDITIONAL.
