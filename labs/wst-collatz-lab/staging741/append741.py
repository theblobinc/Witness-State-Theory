import hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
p = LAB + "/STATE.md"
st = open(p, "rb").read()
pre = hashlib.sha256(st).hexdigest()
assert pre == "e3a98fe1f12d7a8b8f74af663eb6bde62817c0e005ca69c9dd6bdc1f78c556af", pre
assert st.count(b"Run 741") == 0
entry = """

## Run 741 - 2026-12-27 ~10:58 AM America/Whitehorse - S/D DECISION EXTRACTION DONE: NO SINGLE BUCKET STATISTIC SEPARATES THE Amin/Amin+1 WINNERS (12/12 CANDIDATES FAIL); PREFIX-39 RESIDUAL 152; STEP-17 GLOBAL A17 >= 27

- prod4 coordination/dispatch/receipts only; heavy compute via k3s fleet dispatcher on vm1. Disk: /datastore2/xavi-wg/math = 52,098 MB (under 100 GB cap). wg-faiss corpus-index dir previously ABSENT; feed via this STATE.md ingest path.
- LANE: staging741 files (prefix39/step17/extract/driver741, then extract2/summarize) landed via host_command 512-byte base64 chunks (write-lane fallback per Dec 27 binding); all sha-exact via server-side digest files read back through dev_rpc. STATE pre-append 561,756 B, sha e3a98fe1... (= run 740 post sha, cross-validated).
- RECEIPTS (all vm1.theblobinc.com, exit 0, status passed): prefix39 job wst-python-817726540c1fde1d22d2, inv 817726540c1fde1d22d213a60432c7fa, log sha256 d729b0985fedf1266c70f36fcd59df48dae7f1fcd0bd9b1f9dba23a662d60877; step17 job wst-python-bc09f3dd23f2de7da38d, inv bc09f3dd23f2de7da38d4eafa685bb56, log sha256 9f15ccb3d0af3199c237526773f7ae7593d60b01f1c77b5345d2f8668fd92e88. Job numeric outputs recovered from the fleet receipt logs on prod4 (extract2.py, sha-verified landing).
- PREFIX-39: survivors_after_38=167 (= run 740 residual, cross-validated); excluded_at_39=15, all descend; residual_after_39=152; k* max 85; no_crossing=0.
- STEP-17: 1,521 qualifying (a1=1, non-descending through step 16), closed-form failures 0, 1,521 first-16 words; GLOBAL max A17 nondesc 26 / min A17 desc 27 -> descent at step 17 iff A17 >= 27 globally in range; per-word nonuniform 234/1,521. Thresholds now A4>=7, A5>=8, A6>=10, A7>=12, A8>=13, A9>=15, A10>=16, A11>=18, A12>=20, A13>=21, A14>=23, A15>=24, A16>=26, A17>=27. Candidate descent_step17_closed is GLOBAL form only - Lean QUEUED as such.
- DECISION EXTRACTION (run 740's owed item, discharged): the full decision output was parsed from staging740/out_decision.log (32,215 chars; the 2,906 B decision_summary740.json is a winners/exceptions summary only - the first extraction pass misread it as per-k* data and produced empty rows; corrected by extract2.py against the full log, verified by effect). Exceptions confirmed from the full log: Amin+1 wins exactly at k* in {12, 18, 24, 25} (argmin n0 = 239, 167, 671, 155 respectively). SEPARATOR TEST: 12 candidate single quantities (per-bucket best S/D, min S/D, best gap (D-P)/P, min U_Q, best ratio, class count) were tested for a threshold separating the 27 Amin-winner k* from the 4 Amin+1-winner k* - ALL 12 FAIL (winner ranges overlap on every candidate; full ranges in staging741/summary741.json). CORRECTION to the informal pattern noted after run 740: 'best Amin class S/D >= ~1.19 with winning Amin+1 S/D <= ~0.44' holds at k*=12 only (1.1925 / 0.4348); at k*=24 the Amin best S/D is 0.7662 and at k*=25 the winning Amin+1 best S/D is 1.2782 - it is NOT the general invariant. The deciding word-shape term is therefore not a single bucket statistic of this form; next attack is a two-variable / per-class criterion (e.g. joint (S/D, gap) of the best-ratio class, or the residue structure of (D-S)*P^{-1} mod 2D in the winning class).
- LEAN: smoke inv 80fee752... still unconfirmed/unreplayed (not resubmitted). Lean QUEUED steps 4-17 (steps 11-17 global form only); dispatcher has no Lean family yet.
- Verdict: CONDITIONAL - the owed extraction is discharged with a clean negative result (12/12 single-statistic separators refuted, one informal pattern corrected), which prunes the P2 decision-invariant search space measurably but discharges no universal hypothesis; residual 167 -> 152; step-17 global constraint added. P1/P2 OPEN. NEXT: two-variable (S/D x gap) separator test over the stored decision rows; prefix-40; step-18 global form.
"""
open(p, "ab").write(entry.encode())
st2 = open(p, "rb").read()
print("POST_SIZE", len(st2), "POST_SHA", hashlib.sha256(st2).hexdigest(), "RUN741_COUNT", st2.count(b"Run 741"))
