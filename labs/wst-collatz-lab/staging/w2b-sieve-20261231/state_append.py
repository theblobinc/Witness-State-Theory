import sys
p = sys.argv[1]
txt = """

## W2b LTS sieve step — Dec 31, 2026 (work_id collatz-lts-w2b-sieve-step-20261231)

- W2b DONE, QUALIFIED, SUBMISSION-READY (held; desk paused, no claim attempted): one elimination step of @Twalways's mod-8192 sieve formalized as kernel-checked Lean — the t = 19 tranche (60 of the 145 eliminated classes, uniform least witness (t, e, o) = (19, 12, 7)). Modules in lean/: SieveStep8192Base.lean, SieveStep8192T19ShardA.lean, SieveStep8192T19ShardB.lean, SieveStep8192T19.lean (headline CollatzSieve8192.sieve_step_8192_t19); prod3 podman wst-lean:v4.35.0, all rc 0, axioms exactly [propext, Classical.choice, Quot.sound], sorryAx absent, decide +kernel only. Ledger: docs/LTS-W2B-SIEVE-STEP-20261231.md (sha b7ac1810...). The sieve and H1 are @Twalways's and already solved on the desk; this is our kernel receipt for the step's logic, not a discharge of any open step.
"""
with open(p, 'a') as f:
    f.write(txt)
print('appended', len(txt))
