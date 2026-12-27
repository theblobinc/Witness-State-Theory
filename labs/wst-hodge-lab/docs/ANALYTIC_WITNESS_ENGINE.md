# All-order Hurwitz and formal-series witnesses

2026-12-27. Follow-up to POLYGAMMA_TAIL_AUDIT.md. This analytic/synthesis lane is not a dependency or proof of geometric Hodge spanning.

## 1. All positive integer orders

Let m>=1 be an integer and a>0. Define S_{m+1}(a)=sum_{k>=0}(a+k)^(-m-1). For a cutoff of N terms (indices 0 through N-1), the remaining tail is S_{m+1}(y), y=a+N. The positive integral representation is

    S_{m+1}(y) = (1/m!) integral_0^infinity t^(m-1) exp(-yt) [t/(1-exp(-t))] dt.

Expand the geometric series and integrate nonnegative terms to prove the equality. The hyperbolic coefficient argument in POLYGAMMA_TAIL_AUDIT.md gives, for t>=0,

    1+t/2+t^2/12-t^4/720 <= t/(1-exp(-t)) <= 1+t/2+t^2/12.

Integrate these bounds against the positive weight, using the elementary gamma integral for nonnegative integer powers. Set

    U_m(y) = 1/(m*y^m) + 1/(2*y^(m+1)) + (m+1)/(12*y^(m+2)),
    W_m(y) = (m+1)(m+2)(m+3)/(720*y^(m+4)).

Then max(0,U_m-W_m) <= S_{m+1}(y) <= U_m. This extends the trigamma result without estimating high derivatives numerically. Polygamma of order m is (-1)^(m+1)*m!*S_{m+1}; if signed polygamma bounds are desired the interval must be multiplied and reversed when negative. The implemented cells are for the positive S_{m+1}, not the signed polygamma.

For rational a=p/q, accumulate exact integer floors of 2^bits*q^(m+1)/(p+q*k)^(m+1). The discarded rounding is at most N/2^bits. Strict dyadic cells are found using doubling of N under a finite budget. A failure to isolate a cell is reported, not silently promoted to a certificate. The implementation allows N=0, although the adaptive cell finder starts at 1.

## 2. Exact results

Every row below has five strict dyadic anchor cells with denominator 2^44; the numerators are regression fixtures. The counts are adaptive cutoffs, not assertions of minimum cutoffs.

| m | k=1 | k=2 | k=3 | k=4 | k=5 | summand counts |
|---|---:|---:|---:|---:|---:|---|
| 1 | 656514225221589 | 177603622859984 | 86813958404375 | 53900266218349 | 37997442013414 | 256,512,512,512,256 |
| 2 | 3813916820274734 | 484859316206671 | 148027660734506 | 64957709378639 | 34802358822444 | 128,256,256,128,256 |
| 3 | 22810056951105628 | 1431370087418638 | 285606475314604 | 91864447592584 | 38461074062710 | 64 each |
| 4 | 136805424584389372 | 4279392317342417 | 565496605476124 | 135129570567977 | 44753940832855 | 64 each |

Eight all-order duplication interval tests and an independent coarse integral comparison at later cutoffs supplement these fixtures. Neither interval consistency nor fixture replay substitutes for the exact analytic proof.

## 3. Rational Riccati discovery and proof boundary

The forward generator composes independently constructed outer Taylor series with sin(z), using division of unit series for tan, tanh and logistic. It never uses the Riccati differential laws being recovered. Given a sampled formal germ f and carrier g, the linear rows are coefficients of (g,g*f,g*f^2) with right side f'. Exact rational elimination rejects rank-deficient or contradictory fits. Train on derivative orders 0 through 6; hold out orders 7 through 32. The four laws recover (A,B,C)=(1,0,1),(1,0,-1),(0,1,-1),(0,1,0) respectively, with 104/104 held-out rows exact. Deliberately corrupting a last coefficient is detected; constant-germ nonuniqueness is rejected.

An independent recurrence reconstructs f_0 through f_33, given f_0. For each n, the coefficient of z^n on the differential equation determines (n+1)*f_{n+1} from f_0,...,f_n. Thus for characteristic zero a given carrier, law and initial value have a unique formal solution. This is an exact proof schema, not a proof that an arbitrary fit holds at every order. For these four named germs, chain rule and the known outer derivatives supply the global formal identity; the finite data is a reproducible check and model-discovery benchmark. For nonconstant f and nonzero g the three functions g, g*f, g*f^2 are linearly independent over Q: a nonzero constant-coefficient polynomial in a nonconstant formal series cannot vanish (expand around f(0) and compare the first nonzero valuation). This explains why a sufficiently long, noiseless fit can be unique.

## 4. Carleman composition, precisely scoped

For a pointed germ f(0)=0 over Q, define C_N(f)[i,j]=[z^j] f(z)^i for 0<=i,j<=N, with f^0=1. Substituting g(z), g(0)=0, in f(z)^i gives

    C_N(f composed with g) = C_N(f) C_N(g).

Proof: terms of inner degree >N cannot contribute to output degree <=N, since ord(g)>=1 (or g=0). Coefficient extraction gives the displayed matrix product exactly. The code deliberately rejects unpointed germs in the finite Carleman API; sigmoid may be centered by subtracting f(0). Merely truncating matrices when the inner germ has nonzero constant is not sound. The test checks both orders of composition for centered logistic-sin and tan-sin through degree 12. Full formal algebraicity over Q(z), algebraic independence of gamma/sigmoid, and cycle-class realization do not follow.

## 5. Reproduction and handoff

Run `python3 src/analytic_witness.py` and `PYTHONPATH=src python3 -m unittest discover -s tests -p test_analytic_witness.py`. All 7 tests passed locally using only the standard library (20 cell checks, 104 independent holdout rows, four reconstructions, positivity/interval consistency and negative cases). The finite reindexing Lean module is tracked separately with its actual compile status; neither numeric interval checks nor a finite-sum lemma alone qualify the analytic limit theorem. The architecture is suitable for WCAS reuse as a rational witness generator and fail-closed verifier.
