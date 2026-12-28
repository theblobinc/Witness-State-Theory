# P2 candidate bound — proof skeleton (Run 894, 2026-12-28)

Status: SKELETON with named gaps. Computational evidence only for the bound
itself; nothing here is a proof of P2.

## Statement (candidate bound, run 804 form)
At every first crossing (least k with D=2^{A_k} > P=3^k) of a genuine odd
start, with S = S_k the closed-form numerator sum and Rg the least genuine
realizer of the crossing word:
  N := Rg·(D−P) − S ≥ D−P,  equivalently (Rg−1)(D−P) ≥ S.
Verified run 804 on all 5,185 classes in range, 0 violations. Tightness
pre-test (run 894, unit p2tight894, vm1): min v2(N), min N/(D−P), min N
over odd n ≤ 999,999 — receipt pending at skeleton writing.

## Why it would finish the joint bound
N ≥ 1 is exactly the margin M > 0 form of descent at the crossing
(n_k < n_0 iff Rg·(D−P) > S for the least realizer, and descent is monotone
in the realizer class). N ≥ D−P is strictly stronger: it gives a full
(D−P)-sized slack quantum, i.e. the margin is never in (0, D−P).

## Skeleton
1. QUANTIZATION (proved shape, gap G1): N ≡ −S (mod D−P) is false in
   general; the observed v2(N) ≥ 6 (pre-test) suggests instead a 2-adic
   quantization: N is built from terms 2^{A_{j-1}}·3^{k-j}·(D−P) − S.
   GAP G1: identify the exact modulus m(k, word) with m | N for all
   crossing words; candidate m = 2^{min_j (A_j + something)} — the
   p2tight894 v2 distribution is the evidence to fit this against.
2. RESIDUE POSITION (J1): Rg = ((D−S)·P^{-1}) mod 2D (Lean 069 form).
   (Rg−1)(D−P) ≥ S would follow from a lower bound Rg ≥ 1 + S/(D−P);
   since S/(D−P) = U_Q, this is Rg > U_Q — the dual-bound form. So the
   candidate bound is EQUIVALENT to the dual bound at the least realizer;
   no shortcut. The skeleton's work is therefore in step 3, not step 2.
3. TAIL BITE (J2, the real gap): in the extremal tail (small (D−P)/P,
   convergent words), D−P is small against S, so U_Q is large and Rg must
   be forced to modulus scale 2D by the congruence Rg·P ≡ D−S (mod 2D)
   with P invertible mod 2D. GAP G2: show the least positive solution of
   that congruence exceeds U_Q whenever (D−P)/P is below the convergent
   threshold — a Jacobsthal/short-vector statement about P^{-1} mod 2D.
   This is where family-021-style interval bounds are to be tried next.
4. BULK CASE: outside the tail, slack controls (Spearman 0.848, runs
   789–790): S ≤ (D−P)·(Rg−1) follows from crude A_j growth once
   (D−P)/P ≥ threshold. GAP G3: make the threshold explicit and the crude
   bound rigorous; expected routine.

## Next probes
- p2tight894 tightness receipts (this run).
- G2 falsification sweep first (per adopted cadence): search crossing
  words with (D−P)/P smallest for a least-residue solution ≤ U_Q —
  a counterexample kills the candidate bound cheaply; none found in
  range to date is the standing evidence.

## Tightness receipts (Run 894, vm1, rc 0)
- p2tight894 (as first run, least-residue Rg incl. trivial realizer 1):
  124,999 violations, ALL k=1, n≡1 (mod 8), N=0 — the k=1/r=1 boundary
  case. The bound as stated FAILS for the trivial realizer 1; "genuine"
  in Rg must exclude n=1. Recorded as a constraint on the statement.
- p2tight894b (Rg = least genuine realizer > 1), odd n ≤ 999,999,
  499,999 classes: violations 0; min N/(D−P) = 64/23 = 2.7826086957 at
  (n=3, k=2, A=5, Rg=3) — matches run 804's argmin exactly.
  min N = 8 (k=1 class). v2(N): min 3, attained by all 124,999 k=1
  classes; v2 ≥ 6 holds on the k≥2 classes in range (next hist bin 6,
  count 125,000). => The Dec 27 pre-test claims "v2(N) ≥ 6 across all
  classes" and "min absolute N = 64" are REFUTED as stated; corrected:
  v2(N) ≥ 3 with equality exactly at k=1 in range, min N = 8.
  Payload sha256 dd58fd681c16a3095ab34721c2f3f475bf56d296fd46d8052f7cc279a1398a07.
