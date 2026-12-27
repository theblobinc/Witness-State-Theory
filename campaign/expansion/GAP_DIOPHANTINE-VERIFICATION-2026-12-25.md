# GAP_DIOPHANTINE verification support — programme record, Dec 25, 2026

Tier 1 item: "Rhin constant checked against corpus before any certificate
use." The verification work itself was executed by the Collatz lab (its
queue item (b)); this programme records the disposition and does not
duplicate the lab's runs.

## Findings (Collatz lab receipts)

- Run 685: Matveev worksheet recorded UNVERIFIED — Rhin constant not used
  in any certificate pending chunk-level corpus verification.
- Run 686: chunk scan of all 231,024 wg-faiss chunks — hits for
  rhin / 5.125 / baker were ALL false positives (Rhind papyrus, RHINO,
  WST Ch. 5 equation numbers, Fred Baker/BCH); matveev 0 hits.
  **Constant NOT in corpus; stays UNVERIFIED and unused.**
- Run 687: attribution corrected by the lab's web literature search —
  the pasted "Rhin mu <= 5.125" conflates sources: 5.125 is attributed
  by the lab to Salikhov 2007 mu(ln 3); Rhin 1987 = 8.616; Wang 2014 =
  5.1163051. **Applicability gap named:** mu(ln 3) is not mu(log_2 3);
  the route that fits the residual zone is a Matveev two-log bound, and
  its worksheet is still owed by the lab.

## Programme disposition

- NO Baker/Rhin/Salikhov constant may be used in any certificate from
  this programme until a primary source is checked at chunk level and
  the exact statement (which logarithm, which measure) matches the
  residual zone's linear form in log 2, log 3.
- GAP_DIOPHANTINE typing (k^C (D - P) >= P shape) remains a Collatz-owned
  candidate; the convergent route has meanwhile extended the tiny-G
  exclusion to y <= 10^30 (run 687) without the constant.
- Status: VERIFICATION SUPPORT DELIVERED — result honestly negative.
  Item stays open only as the lab's Matveev worksheet, in the lab's lane.

MIT, (c) Us.
