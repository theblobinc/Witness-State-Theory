# WstFarkas.lean — node-side compile receipt (2026-12-25, expansion run 20)

VERIFIED COMPILES on prod4 (tbi-production-4) under the Collatz
lean-modular project's `lake env lean`, Lean toolchain
leanprover--lean4---v4.35.0.

- Compiled artifact: prod4
  `/datastore2/xavi-wg/math/Witness-State-Theory/campaign/WstFarkas22.lean`
  sha256 8cea272979f4f73a84bdc64f1a4788f0111c3b2c52edcd6121268d3b69bc5233
  (byte-identical to this folder's `WstFarkas.lean` as of this receipt).
- Log: prod4 `campaign/wstfarkas22.log` — SRC_SHA256 matches,
  LEAN_RC 0, no errors/warnings output. WSTFARKAS_COMPILE22_DONE.
- Lane: host_command /usr/bin/python3 driver, invocation_id
  d1ce11ad9cd283361f303153ce1c9eb2 (terminal).

## Path to the pass (block-recursion record)

1. compile20 (inv c7fd0f1914ed8527067548df9a18205f): LEAN_RC 1 —
   "unknown module prefix 'Mathlib'" under the Collatz modular env.
2. compile21 (inv 34d7a83a15105c2d194985dc5663a241): survey of every
   candidate Lake project in the WST tree — NO `.lake/packages/mathlib`
   anywhere; the labs' modular trees are Mathlib-free by design
   (Collatz modular files import only sibling modules + Lean core).
3. Fix at the named layer: the library's imports were the defect, not
   the trees. `WstFarkas.lean` now imports core `Lean` only (all it
   uses — List core API, `decide`, `omega`, tactic-macro syntax — is
   Lean core). compile22 then passed rc 0.

Labs may now import this file; first real consumer use (a replayed
Farkas certificate via `wst_farkas`) is still owed and belongs to the
Collatz Farkas-emitter lane.
