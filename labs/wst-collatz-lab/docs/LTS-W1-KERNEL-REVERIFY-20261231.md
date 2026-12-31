# W1 — Independent kernel re-verification of the solved finite sieves — 2026-12-31

work_id: `collatz-lts-w1-kernel-reverify-20261231`. Source work list:
`docs/LTS-COLLATZ-WORKLIST-20261230.md`, item W1 (companion audit
`docs/LTS-COLLATZ-PEERWORK-AUDIT-20261230.md`, sha `c650f95d…`). Direction:
Hugh, Dec 30, 2026, 11:56–11:57 PM. W1 is verification work: it discharges
nothing on the desk, the steps are already solved, and the credit for the
proofs remains with their authors. It is not a submission candidate.

## Scope note

The work list's W1 names the two solved finite sieves of the boundedness
branch: the mod-1024 sieve (step
`CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H1`) and the mod-8192
sieve (step `CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R1.H1`).
The dispatch brief for this lane additionally named the R2.H1 base-case
proof (step `CollatzConjecture.collatz_conjecture.R2.H1`, every n < 1000
reaches 1). All three solved finite proofs were re-verified, so both
readings of the item are covered.

## Files under test (mirror at upstream HEAD `41854acd`)

Mirror: `labs/wst-collatz-lab/upstream/open-math-agents-collatz/`.

| File | sha256 | Desk step | Author |
|---|---|---|---|
| `proofs/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H1.lean` | `7ba44fe4df49ec6a83589152dc2a5978f97c39eae34dee63155fa87da5b6fcbf` | `…R1.H1.R1.H1.R1.H1` (mod-1024 sieve) | @luciusacarr, shortened by @conormcfarland |
| `proofs/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R1.H1.lean` | `0310908be4ba497c02bed4a8cf72185897f536b8c2698f69fd234ad14e2443f2` | `…R1.H1.R1.H1.R1.H2.R1.H1` (mod-8192 sieve) | @Twalways |
| `proofs/CollatzConjecture.collatz_conjecture.R2.H1.lean` | `a0c30c2c4ad423dc696e6e4cd6c998de40947a2e9da8bc96f9201d13ab9279b6` | `…R2.H1` (finite base, n < 1000) | @Twalways |

The ancestor reduction modules the proofs import were staged byte-identical
(sha256 verified against the mirror originals): `R1.lean` (`780b4565…`),
`R1.H1.R1.lean` (`7379cb62…`), `R1.H1.R1.H1.R1.lean` (`0cb0f7afa…`),
`R1.H1.R1.H1.R1.H2.R1.lean` (`fb4049a5…`), and `R2.lean` (`1eb722d4…`).

## Statement-module staging (disclosed)

The reduction chain imports `FormalConjectures.Wikipedia.CollatzConjecture`,
which is not part of the mirror. The vendored upstream file (kept in the
staging tree as `orig/FormalConjectures.Wikipedia.CollatzConjecture.lean`,
sha256 `2b95a1e3c230d810703bd3151d6a7aa8544844b38c47466bd05c76fdeecedc1c`)
targets Lean v4.33.1 and imports the `FormalConjecturesUtil` linter stack.
For this re-verification the statement module was staged as a shim carrying
the upstream file's `collatzStep` definition and `collatz_conjecture`
statement copied character-for-character, plus one added `import Mathlib`
line as environment glue (staging shim sha256
`650af9b2a587d01a1be07c4724d3418e537cef0b251f6a3b3ee6fc82abeded10`).
`collatzStep` is the only upstream definition the audited proofs depend on.
The shim retains the upstream `sorry` on `collatz_conjecture` itself so the
ancestor modules' `main` theorems elaborate; the axiom audits below prove
that no audited declaration depends on it.

## Kernel re-verification (fleet Lean 4.35.0, Mathlib 56a00585)

Route: podman `wst-lean:v4.35.0` on prod3 (`tbi-production-3`), staging on
the recurrence share at `w1-reverify-20261231/` (driver `lean_driver.py`,
results `lean-results.json`, per-file logs in `logs/`). The vm1 shard was
consolidated on prod3 because vm1 does not carry the `wst-lean` image;
this is recorded, not silently dropped. No compute ran on prod4.

Every module compiled with exit code 0: the statement shim (9.3 s), the
five reduction modules (9.2 s, 13.6 s, 9.2 s, 9.0 s, 14.8 s), and the three
proof files (14.7 s, 25.9 s, 31.2 s). Axiom audits used the appended-copy
method (source plus `#print axioms` for every declaration in the file):

| Declaration | Axioms | Verdict |
|---|---|---|
| mod-1024 proof `OMA.solution` | propext, Classical.choice, Quot.sound | QUALIFIED |
| mod-8192 proof `OMA.solution` | propext, Classical.choice, Quot.sound | QUALIFIED |
| mod-8192 proof `certificate` (private) | propext, Classical.choice, Quot.sound | QUALIFIED |
| R2.H1 proof `OMA.solution` | propext, Classical.choice, Quot.sound | QUALIFIED |

`sorryAx` is absent from every audited declaration, no proof uses
`native_decide` (all three close by `decide +kernel`), and the only `sorry`
warning in the entire staging is the disclosed one on the shim's
`collatz_conjecture` declaration, which no audited declaration depends on.

## Independent exact recomputation (prod3 and vm1, cross-node)

The finite content of all three certificates was recomputed from the
proved statements with exact integer arithmetic independent of the Lean
proofs (script `census.py` in the staging tree, sha256 `83589cf6…`;
collatzStep as in the FormalConjectures definition: n/2 if n even, else
3n+1; e(t) and o(t) count the parities of the first t iterates). The two
nodes' result files differ only in the embedded hostname; their content
was compared directly and is identical (prod3 result sha256 `3cdb7b03…`,
vm1 result sha256 `fb50c151…`).

- **Mod-1024 sieve.** Of the 1,024 residues, 104 lie in the thirteen
  mod-128 classes and 64 of those are the surviving classes, leaving
  exactly 40 eliminated residues. Every one of the 40 contracts
  (3^o < 2^e with e ≤ 10) at some t < 20, as the H1 statement and the
  proof's witness bound require; the largest least-witness is t = 16 and
  the largest e at a least witness is 10. No failures.
- **Mod-8192 sieve.** Every one of the 145 listed residues contracts with
  e ≤ 13 at some t < 22 (the certificate's `Fin 22` bound), as stated;
  the largest least-witness is t = 21 and the largest e is 13. No
  failures.
- **R2.H1 base case.** Every n with 1 ≤ n < 1000 reaches 1. The largest
  first-hitting index is 178, attained at n = 871, so the proof's
  179-element iterate list is exactly tight: the bound cannot be reduced
  by one. No failures.

## Verdict

W1 is complete. Both solved finite sieves named in the work list, and the
R2.H1 base-case proof named in this lane's brief, are independently
re-verified under our own kernel receipts at the qualified bar (fleet
compile rc 0, standard axioms only, sorryAx absent, no native_decide),
and their finite content is independently reproduced by exact computation
on two nodes with identical results. The sieve pattern that W2 and W2b
build on is anchored. This is verification evidence about already-solved
steps; it discharges nothing new, and the proofs' credit remains with
@luciusacarr, @conormcfarland, and @Twalways.
