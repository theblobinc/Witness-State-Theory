# Witness State Theory Applied to the Collatz Conjecture: Typed Arithmetic, Recursive Admissibility and Finite Descent

A dedicated Witness State Theory (WST) research lab on the Collatz conjecture.
Created 2026-12-20 at Hugh Armstrong's direction: a separate project from the
main WST string-theory project, using the same machinery. All of the lab's own
output is released under MIT, completely free (Hugh's standing rule for Us's work).

## Charter

- The lab lives at /datastore2/xavi-wg/math/wst-collatz-lab/ on prod4, a separate
  tree in the same math folder as the main WST project. The lab never edits the
  main WST project's trees, the WSQIT tree, or the wst-memory-stack's upstream
  sources. It uses the same machinery (the wst-memory-stack copy of xavi-memory
  + wg-faiss at /datastore2/xavi-wg/math/wst-memory-stack/, its duo_* modules,
  and Lean proof patterns from the main project) as checked, attributed input.
  The lab's own code lives in this tree.
- STATE.md and ROADMAP.md in this tree are the lab's source of truth.

## The mathematics (Hugh's framing, Dec 20, 2026)

- Witnessed transitions: W_{k+1} = T(W_k), with witness state
  W_k = (n_k, p_k, v_k, h_k, d_k, omega_k) — current positive integer, typed
  parity, exact divisibility information, transition history, descent evidence,
  transition witness. Nothing about how a state was reached is discarded.
- Primary map: the accelerated odd-only map T(n) = (3n+1) / 2^{a},
  a = v2(3n+1) >= 1 for odd n. The division witnesses a_i are first-class:
  cumulative A_k = sum a_i; exact closed form
  n_k = (3^k n_0 + sum_{j=1..k} 3^{k-j} 2^{A_{j-1}}) / 2^{A_k};
  expansion 3^k competes with contraction 2^{A_k}; critical average threshold
  log2(3) ~= 1.5849625007.
- TYPED ZERO (foundational, Hugh Dec 13, 2026: "we dont use zero in our math
  though... we type those responses"): conventional zero conflates distinct
  propositions — exact divisibility (n mod 2 = 0), cancellation (n - n = 0),
  no factor present (v2(n) = 0), recurrence (C^k(n) - n = 0), terminal
  condition, no descent observed (unresolved witness), no possible descent
  (proven impossibility). The lab keeps them as distinct typed records
  throughout, per the main campaign's layer-tagged notation rule: witness
  layer DUO/typed, display decimal only in tagged tables, code layer plain 0
  declared exempt, every conversion a witnessed receipt. A_0 is an explicitly
  typed initial condition, not a bare empty-sum zero.
- Witness classifications: Realized, Extendible, FiniteOnly, Descending,
  Recurrent, Inadmissible, Unresolved, Terminal — applied recursively (R-WST:
  limitations and classifications are themselves witness states, recursively
  investigated).
- THE CENTRAL DISTINCTION: (1) every finite witness sequence is individually
  realizable; (2) an infinite witness sequence is arithmetically consistent;
  (3) that infinite sequence is realized by a finite positive integer. These
  are three different claims. Known anchor: the all-ones witness sequence
  forces n_k + 1 = (3/2)^k (n_0 + 1), hence 2^k | (n_0 + 1) for every k — no
  fixed positive integer sustains it; the infinite sequence is -1 in the
  2-adics, while every finite prefix of ones IS realized. Determining
  precisely when (1) and (2) fail to establish (3) is the lab's productive core.
- TARGET THEOREM (descent form, equivalent to Collatz by strong induction):
  for all n > 1 there exists k >= 1 with C^k(n) < n. Approach: show every
  indefinitely non-descending witness sequence is incompatible with its
  originating positive integer — ruling out both nontrivial cycles and
  divergent trajectories. Honesty rule: this is an open conjecture; never
  present partial, computational, or almost-all results as a proof, and label
  computational evidence as computational.

## Layout

- src/collatz_witness.py — witness engine v1 (trajectory, witness sequence,
  A_k, running average vs log2(3), classification, first-descent step,
  closed-form identity).
- src/realizability.py — finite-prefix realizability: minimal positive integer
  realizing a prefix via its residue class modulo 2^{A_k + 1}, verified by
  re-running the engine; the all-ones family as the worked example.
- tests/smoke.py — the bootstrap smoke suite.
