# A8 — Method: how the scroll certificate scalars were computed

**Scope.** The degree-12 socle scalars of the scroll quartic
certificate: φ = τ(Σ·m₀)/τ(hess F), s = τ(Σ²)/τ(hess F), with
Q = −(729/4)s, λ′² = 16φ²/Q, and Σ the degree-6 scroll representative.
System: the Jacobian action matrix A (6,188 × 12,012 over ℤ, entries
bounded by 10 in absolute value) built from the seed-555 quartic F and
the scroll ideal I_S; τ is the socle functional of the Gorenstein
quotient. All arithmetic exact. All heavy compute on prod3/vm1; prod4
coordination only.

## Route 1 — modular annihilator line and Σ (exp5, exp9–exp11)

1. **Annihilator line mod p (exp5).** For each prime, the left null
   vector y of A mod p was obtained from a dense LU factorization of A
   (rank 6,187): y is the back-substitution solution of Lᵀu = e_{m−1}
   transported by the row permutation, and yᵀA ≡ 0 was verified
   entrywise. τ mod p is read off y; Σ_p follows from the annihilator
   conditions. This reproduced all four calibration residues
   (2379, 7628, 1006, 3784) and cross-validated the FU44 pairing
   identity at p = 10007.
2. **Σ over ℚ (exp9–exp11).** A first Dixon lift of the combined
   annihilator system (7,722 × 9,533 after gauge fixing) produced an
   integer representative Σ\* (141 terms, heights ≤ 927 bits) with
   R-certificates, verified by exact substitution at step 225. A
   second stage reduced Σ\* modulo the degree-6 Jacobian ideal
   (RREF rank 321 over ℚ) to Σ_red, certified by an exact T-certificate
   (Σᵢ Tᵢ∂ᵢ = Σ\* − Σ_red), then normalized the e\*-coefficient to 1:
   Σ_QQ (141 terms, heights ≤ 679 bits), with R′-certificates for all
   six annihilator identities verified by exact multiplication over ℚ,
   and Σ_QQ mod 10007 confirmed equal to the Route-1 modular
   representative. Earlier CRT/Farey attempts at this stage failed on
   height (the true heights, 679–927 bits, exceed what ≤ 64 primes can
   reconstruct); Dixon lifting was the route that closed it.

## Route 2 — the scalars φ and s (exp6, exp15–exp18)

φ and s are the hess-coefficients in the decompositions
Σ_QQ·m₀ = Σᵢ Tᵢ∂ᵢ + φ·hess and Σ_QQ² = Σᵢ Tᵢ∂ᵢ + s·hess, computed by
Dixon lifting of the augmented system [A | hess] at p = 10007: one LU
factorization (rank 6,188), then p-adic iteration with Farey
reconstruction attempted at each step and exact verification of the
full identity over ℚ as the acceptance test.

**The defect that blocked this route, and its fix.** The first
implementation converted the (rational) target vectors to integers
with `int()`, silently truncating every non-integer entry. The system
being lifted was therefore a different, wrong system whose true
solution has enormous p-adic height — reconstructions "converged" as
formal p-adic numbers but never verified. The machinery (LU, solves,
Farey, verification) was exonerated by an instrumented known-answer
test (exp16–exp18): the T-part identity was exact; the failure was
localized entirely to the target/hess part. **Fix:** clear denominators
before lifting — Dt = lcm of the target vector's denominators,
Dh likewise for hess; lift the scaled integer identity
Σ T∂ + c′·Dh·hess = Dt·target and return c = c′·Dh/Dt. The fixed
driver passed its known-answer test exactly (target built with known
hess-coefficient 3/7 recovered as 3/7 at step 600; exp15), then
produced φ = 299539482286526824439784278966136495541409918049440324509594744678653090762366987228521832454838046468513288102044599521785456446085024565939024785377934984879839985166579721727/6749006271894743819730237039288277147936370973588265957995810205533277403849923368732031531151438637419444545546066249585605433960163826066811663420962299937683775029949088424033596302723 and s = -161250158259591565820816822417160969279511478197410385740725405968832672019474293481842766132192245101211954541460067692667689171644785864951895238558853014331673178506464789505499409925770203981637205665347580823041496095302841929954015451639803050360228550437407296/5606631050076763432835978094815713286877305237195618003923159124263896265439148517957247647238527692208358457220811770005898757218542507240833383273400561416306425392099147152168670963545006624072195849460663338849889511918350212795920248970353182233502937028263194338582328161 for the scroll, each verified by
exact substitution over ℚ. Final values: Q = 40312539564897891455204205604290242319877869549352596435181351492208168004868573370460691533048061275302988635365016923166922292911196466237973809639713253582918294626616197376374852481442550995409301416336895205760374023825710482488503862909950762590057137609351824/7690851920544257109514373243917302176786426937168200279729985081294782257118173550009941902933508494112974564088905034301644385759317568231595861829081702903026646628393891841109288015836771775133327639863735718586954062988134722628148489671266367947191957514764326939070409,
λ′² = 35611311980595745304435105188956175380998654410659508926463323889162548837046481700558361/5922501970997671339713939273957313825624406909981227157407039730564463152175548808834157592806172481 = (188709596948845570111143657128636272339947269/76957793438986225521079022346142791940858570948191)², and λ′² mod p reproduces
(2379, 7628, 1006, 3784) at the four primes (A7). A gauge subtlety
worth recording: φ and s are NOT gauge-invariant — under
Σ → a·Σ they scale as φ → aφ, s → a²s; only λ′² is invariant.
The modular route's representatives carry e\*-coefficients
(4625, 155, 10017, 6119) at the four primes instead of Σ_QQ's 1, and
indeed φ_p = a_p·φ_QQ (mod p) holds exactly at all four primes with
those a_p — an independent cross-validation of φ itself, not just of
the invariant.

**Engineering lessons recorded.** (i) Never convert rational vectors
with `int()`; scale by the denominator lcm and carry the scale
explicitly, including in checkpoints. (ii) A Dixon lift that runs long
without a verifying Farey candidate is evidence about the *input*, not
just the height bound — instrument with a known-answer test before
raising step limits. (iii) Concurrent memory-heavy lifts on one node
swap-thrash (three simultaneous LUs ran ~2.5× slower per job than
solo); serialize factorizations per node and fan out across nodes
instead — both lifts were independently reproduced cross-node:
φ verified on prod3 and vm1 with identical scalars, s verified on
vm1 and prod3 with identical scalars (vm1's host python lacks numpy;
it ran with a pip --target numpy install on PYTHONPATH after a
podman image build stalled at the layer-commit stage).

## Negative results (routes tried and abandoned, with reasons)

- sympy sparse RREF on the 6,188 × 12,012 system over ℚ: too slow.
- Random-column square subsystem + float LU mod p: singular subsystem.
- Peeling solver (exp4): superseded by the Dixon route before use.
- CRT rational reconstruction of Σ from ≤ 64 prime images: heights
  (679–927 bits) exceed the Farey bound of the accumulated modulus.
- Exact-ℚ nullspace of the 540 × 462 condition matrix (dict-based
  Gauss–Jordan and sympy): both stalled; the DomainMatrix nullspace
  (exp9b) closed that stage in 788 s.
