# WCAS crosslab note — Collatz exception set: no envelope-level residue invariant separates {12,18,24,25}
- Labs served: wst-collatz-lab (primary). Date: 2026-12-27. WCAS run 20261227-1953 (run 192).
- Provenance: exception set {12,18,24,25} from Collatz runs 744-748 (argmin of R_g/U_Q at A_min+1); neighbours {13,19,23,26}; envelope t_k = min{A : 2^A > 3^k}; WCAS run 191 (scalar tightness separators refuted — m/3^k, m/2^t, frac(k log2 3) all overlap).
- Probe (exact integer arithmetic, k=4..30): candidate per-k envelope invariants tested for separation of the exception set from ALL non-exceptions in range:
  k mod 6 -> {0,1} overlap; k mod 4 -> {0,1,2} overlap; k mod 3 -> {0,1} overlap;
  t_k mod 3 -> {0,1,2} overlap; t_k mod 5 -> {0,4} overlap;
  margin (2^t_k - 3^k) mod 7 -> {0,3,6} overlap; mod 9 -> {4,5,7,8} overlap; mod 11 -> {0,1,2,3} overlap; mod 13 -> {0,5,7,8} overlap; margin parity -> all odd, overlap;
  3^k mod 64 -> {9,33,35,49} overlap.
  Increment-pair context (inc_k, inc_{k+1}): exceptions show (2,1) at 12, (2,2) at 18, (2,1) at 24, (1,2) at 25 — every pattern also occurs at a neighbour (13:(1,2), 19:(2,1), 23:(2,2), 26:(2,1)). No separation.
  VACUOUS HIT FLAGGED, NOT EVIDENCE: 3^k mod 256 values at the exceptions {73,163,225,241} are disjoint from non-exceptions, but 3 has order 64 mod 256, so distinct k in 4..30 give distinct residues generally — any 4-subset would "separate". Recorded as a non-result to prevent false pattern-mining.
- Verdict: KILL — the per-k envelope-residue separator family (complements run 191's scalar-separator KILL and Collatz runs 742-748's separator-hunt exhaustion: 12/12 descriptive candidates, per-class residue 0/19).
- Blank sharpened (B-COLLATZ-EXCEPTION-SET): the exception mechanism is NOT a function of k-level envelope quantities (margins, residues, increment context all refuted). Remaining named locus: per-CLASS data inside the Collatz receipts — the convergent-class residue structure of the winning vs minimal-A classes at k* in {12,18,24,25} (the SGR margin mechanism, still the lab's open core). Cheapest probe: extract, for those four k*, the winning class's (S,D,P) triples already in lab receipts and compare against the minimal-A class's triples on the SAME receipts — no new fleet run needed.
- Typed signature: exception predicate is class-level (typed by convergent-class residue data), not envelope-level (typed by k, t_k, margin). Signature mismatch recorded: envelope signature does not reach the exception predicate.
- Cross-domain: no transport proposed this run; Projection CE-instance blank carried unchanged (no Projection minimum instance yet).
