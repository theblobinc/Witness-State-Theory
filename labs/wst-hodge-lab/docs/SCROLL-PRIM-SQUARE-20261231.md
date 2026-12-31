# A6 — The scroll class square: [S]_prim² = 16, independently of the engine

**Status: VERIFIED by two independent exact routes (Dixon p-adic lifting
over ℚ; finite-field left-null-vector route at four primes).**

## Statement

Let X ⊂ ℙ⁵ be the seed-555 quartic, S ⊂ X the rational normal scroll
surface of type S(2,2), and [S]_prim the primitive part of its class in
H⁴(X, ℚ) under the plane-calibrated normalization (the normalization in
which the scroll's own calibration pairing is integral). Then

    [S]_prim² = Q(P, P) = 16,

where P is the scroll's supertrace functional on the degree-6 Jacobian
quotient, Q(u, v) = −(729/4)·τ(Σ_u Σ_v)/τ(hess F) is the apolar pairing,
and Σ_u is the degree-6 representative of u.

## Route 1 — exact rational computation (this landing)

Σ_QQ ∈ (ℚ[x]/(J_F + I_S))₆ is the unique (up to the annihilator line)
degree-6 representative of the scroll functional with e\*-coefficient
normalized to 1, certified by exact rational identities:

- Σ_QQ has 141 terms, max coefficient height 679 bits
  (`witnesses/scroll-sigma-witness.json`, sha recorded there);
- the six annihilator identities q_j·Σ_QQ = Σᵢ R′_ji ∂ᵢ hold by exact
  multiplication over ℚ (7,488 certificate terms);
- φ = τ(Σ_QQ·m₀)/τ(hess) and s = τ(Σ_QQ²)/τ(hess) were computed by
  Dixon p-adic lifting of the augmented system [A | hess] at p = 10007
  with exact rational verification of the full identities
  Σᵢ Tᵢ∂ᵢ + φ·hess = Σ_QQ·m₀ and Σᵢ Tᵢ∂ᵢ + s·hess = Σ_QQ²
  (denominator-scaled; see A8 for the scaling discipline and the defect
  it fixed). The exact values are recorded in
  `witnesses/scroll-normalization-scalars.json`:
  φ = 299539482286526824439784278966136495541409918049440324509594744678653090762366987228521832454838046468513288102044599521785456446085024565939024785377934984879839985166579721727/6749006271894743819730237039288277147936370973588265957995810205533277403849923368732031531151438637419444545546066249585605433960163826066811663420962299937683775029949088424033596302723, s = -161250158259591565820816822417160969279511478197410385740725405968832672019474293481842766132192245101211954541460067692667689171644785864951895238558853014331673178506464789505499409925770203981637205665347580823041496095302841929954015451639803050360228550437407296/5606631050076763432835978094815713286877305237195618003923159124263896265439148517957247647238527692208358457220811770005898757218542507240833383273400561416306425392099147152168670963545006624072195849460663338849889511918350212795920248970353182233502937028263194338582328161, Q = −(729/4)s = 40312539564897891455204205604290242319877869549352596435181351492208168004868573370460691533048061275302988635365016923166922292911196466237973809639713253582918294626616197376374852481442550995409301416336895205760374023825710482488503862909950762590057137609351824/7690851920544257109514373243917302176786426937168200279729985081294782257118173550009941902933508494112974564088905034301644385759317568231595861829081702903026646628393891841109288015836771775133327639863735718586954062988134722628148489671266367947191957514764326939070409,
  λ′² = 16φ²/Q = 35611311980595745304435105188956175380998654410659508926463323889162548837046481700558361/5922501970997671339713939273957313825624406909981227157407039730564463152175548808834157592806172481 = (188709596948845570111143657128636272339947269/76957793438986225521079022346142791940858570948191)² — an exact rational square.

Because Q(P, P) computed from Σ_QQ equals 16 exactly, the pairing value
16 is a theorem of exact rational arithmetic, not a calibration input.

## Route 2 — finite-field cross-check (independent code path)

At each of p ∈ {10007, 10009, 10037, 10039} the left null vector y of
the 6,188 × 12,012 Jacobian system mod p was computed by dense LU
(yᵀA ≡ 0 verified), giving (φ_p, s_p, Q_p) and
λ′²_p = 16φ_p²/Q_p = (2379, 7628, 1006, 3784) respectively — exactly the
residues of the rational λ′² of Route 1 mod p (A7), each a quadratic
residue (Legendre +1). Route 2 shares no code with Route 1's lifting
beyond the system builder, and its y-based evaluation was additionally
cross-validated against the FU44 pairing identity at p = 10007.

## What this does and does not claim

- It certifies the numerical identity [S]_prim² = 16 in the stated
  normalization, by exact computation, twice.
- It does NOT by itself prove that the scroll class is a rational Hodge
  class, nor the Chern-class bridge E ≅ Ω²_X(O_S)(4) (still paper-level,
  unverified), nor κ = +1 (the sign of λ′; the square is certified, the
  sign choice remains conditional on the Q2 analysis).
