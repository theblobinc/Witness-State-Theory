# Collaborator Picard-Fuchs common-scale repair review

2026-12-28. Supplied archive kalmar_pf_operator_repair(1).zip,
SHA-256 a8c60314cb7bedf212b8f517efe5817f83a17bc8067063dd6a2db802c9496842.
Only the reviewed scalar reconstruction module was executed; the two
numerical matched-cycle scripts were not run.

The proposed repair (clear denominators across all three terms and
remove one global integer content and sign) is mathematically correct.
On production-4 the collaborator rebuild function was run on a
report constructed from the exact (2,3) Gauss-Manin matrix stored in
witnesses/kalmar-elliptic-fiber-compact.json (SHA-256
4fe7c9cac549324d981c4f5cd4841fd555d85c6e7d209632726b21cadfd91d85).
All three complete integer arrays agreed exactly with the independently
verified canonical operator of degrees 42,41,40. This is a positive
cross-check of common normalization, not a rerun of the external report
or of its numerical period checker.

The canonical generator src/kalmar_elliptic_fiber_exact.py already
implements global content normalization and independently checks the two
monic coefficient ratios. No production generator replacement is needed.

The older report's stored audit shows constant-term ratios 4,4,1 and
41,38,40 nonmatching coefficients after separate constant-term rescaling.
Consequently independent primitive normalization is not the sole
observed defect; integer coefficients had also been converted through
floating-point division. Exact individual proportionality need not hold.
For diagnostic robustness, compare the difference of the two polynomials
to zero over QQ rather than rely on structural expression equality.
A simple proportional test on the server passed both comparisons;
no actual failure of the supplied diagnostic has been established.

The exact revision-2 JSON requested by the collaborator's README was
not in the canonical lab or the supplied repair archive. It is needed
for an actual external-report replay and the matched-cycle checker.
No new PF operator, certified numerical transport, algebraic divisor,
Fermat correspondence, or Hodge conjecture resolution is claimed here.
