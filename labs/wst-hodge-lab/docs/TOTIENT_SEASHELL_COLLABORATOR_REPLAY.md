# Collaborator TotientSeashell replay

The uploaded archive and source hashes are in the machine-readable receipt.
The unmodified replay did not complete within its execution budget. An
intermediate compatibility build exposed four diagnostics. The final
compatibility port compiles on pinned Lean 4.35.0: expose the imported
cutoff definition without changing it, prove the even formula by
simplification, replace the finite-grid tactic with kernel decide,
and remove the now-redundant ring tactic after simplification. No
theorem statements were weakened. All four requested axiom checks
are standard Lean axioms only. The proof covers the finite grid,
uniqueness of the recurrence, reflection symmetry and the Boolean
two-sheet example, not a metric model or the Hodge conjecture.

The raw collaborator code has not been vendored or relicensed.
The minimal compatibility patch uses the supplied archive and pinned
FiniteSearchReduction Git blob. Reproduce using the original ZIP:

    python3 src/audit_totient_seashell.py --archive /path/to/totient_seashell_lean.zip --project ../../campaign/wst435/proj435 --json-out /tmp/seashell-port.json

Our independent global recurrence construction and the signed Kummer
boundary are documented in KALMAR_SIGNED_KUMMER_BOUNDARY.md. They are
genuine additional mathematical work, not consequences of the Boolean
cover alone.
