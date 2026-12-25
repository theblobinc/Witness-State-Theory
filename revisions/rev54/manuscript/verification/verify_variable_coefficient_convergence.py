"""T34.2 (Rev 44): variable-coefficient convergence -- Prop. 9.2a.

Recursive Witness State Theory, second item: generalize Proposition 9.2
from a constant contraction factor q to per-step factors q_n.  The error
sequence e_n >= 0 satisfies

    e_{n+1} <= q_n e_n + eps_n,     0 <= q_n <= q < 1 uniformly,

where (eps_n) is a TYPED VANISHING SEQUENCE: eps_n >= 0, eps_n -> 0, and
the vanishing is recorded by its tail datum E_J = sup_{j>=J} eps_j (the
rate at which it vanishes), not merely asserted.

Checks (all exact rational):
  (1) product-sum expansion: for the equality recurrence,
      e_n = (prod_{k<n} q_k) e_0
            + sum_j (prod_{j<k<n} q_k) eps_j   (empty product = 1),
      verified on deterministic rational grids;
  (2) inequality form: any sequence satisfying <= at each step is
      bounded by the equality solution with the same data;
  (3) uniform bound: the product-sum is <= the constant-q form
      q^n e_0 + sum_j q^{n-1-j} eps_j, and Prop. 9.2 is recovered
      exactly when every q_n = q;
  (4) tail bound: the late part (j >= J) of the sum is
      <= E_J (1 - q^{n-J})/(1-q) <= E_J/(1-q), the finite form of
      limsup e_n <= E_J/(1-q) for every J, hence e_n -> 0;
  (5) sharpness, both hypotheses load-bearing:
      (a) no uniform q: q_n = 1 - 2^{-(n+2)}, eps = 0, e_0 = 1 gives
          e_n = prod_{k<n} (1 - 2^{-(k+2)}) >= 1/2 for all n
          (Weierstrass: prod (1-a_k) >= 1 - sum a_k), so e_n does
          not vanish although every q_n < 1 and eps vanishes;
      (b) eps not vanishing: constant eps > 0 with constant q gives
          e_n = q^n e_0 + eps (1-q^n)/(1-q) -> eps/(1-q) > 0.
Record discipline: a wst-varcoeff-convergence-v1 record is accepted
only with the uniform bound present, eps typed-vanishing with its
tail datum, and the conclusion stated at exactly this strength;
forged records (no uniform bound, eps merely asserted, q = 1,
conclusion claimed under a failed hypothesis) are rejected.
"""
import copy
from fractions import Fraction as F

CHECKS = 0

def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

def prod_range(qs, a, b):
    """prod_{a<=k<b} qs[k]; empty product = 1."""
    p = F(1)
    for k in range(a, b):
        p *= qs[k]
    return p

def product_sum(qs, eps, e0, n):
    total = prod_range(qs, 0, n) * e0
    for j in range(n):
        total += prod_range(qs, j + 1, n) * eps[j]
    return total

def run_equality(qs, eps, e0, n):
    e = e0
    for k in range(n):
        e = qs[k] * e + eps[k]
    return e

# ---- deterministic rational data -------------------------------------
Q = F(3, 4)
def make_qs(n, seed):
    out = []
    for k in range(n):
        # rational values in [0, 3/4], varying with k and seed
        out.append(F((seed + 2 * k) % 4, 4) if (k + seed) % 3 else F(1, 2))
    return out

def make_eps(n, seed):
    return [F(1, (k + 2 + seed)) for k in range(n)]  # -> 0, typed by tail

NMAX = 14
for seed in range(6):
    qs = make_qs(NMAX, seed)
    eps = make_eps(NMAX, seed)
    check(all(F(0) <= x <= Q for x in qs), "q_n within uniform bound")
    e0 = F(2 + seed, 3)
    for n in range(0, NMAX + 1):
        # (1) product-sum expansion for the equality recurrence
        check(run_equality(qs, eps, e0, n) == product_sum(qs, eps, e0, n),
              "product-sum expansion")
        # (3) uniform bound by the constant-q form
        bound = Q ** n * e0 + sum(Q ** (n - 1 - j) * eps[j] for j in range(n))
        check(product_sum(qs, eps, e0, n) <= bound, "uniform q bound")
        # (2) inequality form: shave each step by a nonnegative slack
        e = e0
        for k in range(n):
            e = qs[k] * e + eps[k] - F(1, (k + 5) * 7)
            if e < 0:
                e = F(0)
        check(e <= product_sum(qs, eps, e0, n), "inequality form")

# (3) constant case recovers Prop. 9.2 exactly
for seed in range(4):
    eps = make_eps(NMAX, seed)
    qs = [Q] * NMAX
    e0 = F(5, 2)
    for n in range(0, NMAX + 1):
        closed = Q ** n * e0 + sum(Q ** (n - 1 - j) * eps[j] for j in range(n))
        check(product_sum(qs, eps, e0, n) == closed, "constant-q recovery")

# (4) tail bound: late part <= E_J/(1-q); early part carries product factor
for seed in range(4):
    qs = make_qs(NMAX, seed)
    eps = make_eps(NMAX, seed)
    for J in range(0, 8):
        EJ = max(eps[J:])  # tail datum over the tested window
        for n in range(J + 1, NMAX + 1):
            late = sum(prod_range(qs, j + 1, n) * eps[j] for j in range(J, n))
            check(late <= EJ * (1 - Q ** (n - J)) / (1 - Q), "tail geometric bound")
            check(late <= EJ / (1 - Q), "tail limsup bound")
    # tail datum of 1/(k+2+seed) is itself exact and decreasing in J
    tails = [max(make_eps(40, seed)[J:]) for J in range(20)]
    check(all(tails[J] == F(1, J + 2 + seed) for J in range(20)), "tail datum exact")
    check(all(tails[J + 1] < tails[J] for J in range(19)), "tail datum vanishes")

# (5a) sharpness: no uniform bound below 1
prod = F(1)
for n in range(1, 31):
    prod *= 1 - F(1, 2 ** (n + 1))  # q_{n-1} = 1 - 2^{-((n-1)+2)}
    s = sum(F(1, 2 ** (k + 2)) for k in range(n))
    check(prod >= 1 - s, "Weierstrass product inequality")
    check(prod >= F(1, 2), "product bounded below by 1/2")
    check(prod < 1, "product nontrivial")
check(all((1 - F(1, 2 ** (k + 2))) < 1 for k in range(30)), "each q_n < 1")
check(max(1 - F(1, 2 ** (k + 2)) for k in range(200, 230)) > F(999, 1000),
      "q_n approaches 1: no uniform q < 1")

# (5b) sharpness: eps not vanishing
eps_c = F(1, 5)
for seed in range(3):
    e0 = F(seed + 1, 2)
    qs = [Q] * NMAX
    eps = [eps_c] * NMAX
    for n in range(0, NMAX + 1):
        closed = Q ** n * e0 + eps_c * (1 - Q ** n) / (1 - Q)
        check(run_equality(qs, eps, e0, n) == closed, "constant-eps closed form")
    check(eps_c / (1 - Q) == F(4, 5) and eps_c / (1 - Q) > 0, "limit is positive")

# ---- record discipline -------------------------------------------------
FIELDS = ["format", "uniform_q", "eps_record", "expansion", "conclusion",
          "uniform_bound_present", "eps_typed_vanishing"]

def accepts(rec):
    try:
        if sorted(rec.keys()) != sorted(FIELDS):
            return False
        if rec["format"] != "wst-varcoeff-convergence-v1":
            return False
        q = F(rec["uniform_q"])
        if not (F(0) <= q < 1):
            return False
        if rec["eps_record"] != "typed-vanishing-with-tail-datum":
            return False
        if rec["expansion"] != "product-sum":
            return False
        if rec["conclusion"] != "e-vanishes-under-both-hypotheses":
            return False
        if rec["uniform_bound_present"] is not True:
            return False
        if rec["eps_typed_vanishing"] is not True:
            return False
        return True
    except Exception:
        return False

HONEST = {
    "format": "wst-varcoeff-convergence-v1",
    "uniform_q": "3/4",
    "eps_record": "typed-vanishing-with-tail-datum",
    "expansion": "product-sum",
    "conclusion": "e-vanishes-under-both-hypotheses",
    "uniform_bound_present": True,
    "eps_typed_vanishing": True,
}
check(accepts(copy.deepcopy(HONEST)), "honest record accepted")

forged = []
r = copy.deepcopy(HONEST); r["uniform_bound_present"] = False; forged.append(r)
r = copy.deepcopy(HONEST); r["uniform_q"] = "1"; forged.append(r)
r = copy.deepcopy(HONEST); r["eps_record"] = "asserted-vanishing"; forged.append(r)
r = copy.deepcopy(HONEST); r["eps_typed_vanishing"] = False; forged.append(r)
r = copy.deepcopy(HONEST); r["expansion"] = "constant-q-power-sum"; forged.append(r)
r = copy.deepcopy(HONEST); r["conclusion"] = "e-vanishes-without-uniform-bound"; forged.append(r)
r = copy.deepcopy(HONEST); r["conclusion"] = "e-vanishes-with-constant-eps"; forged.append(r)
r = copy.deepcopy(HONEST); r["extra"] = True; forged.append(r)
r = copy.deepcopy(HONEST); del r["eps_record"]; forged.append(r)
r = copy.deepcopy(HONEST); r["format"] = "wst-varcoeff-convergence-v0"; forged.append(r)
r = copy.deepcopy(HONEST); r["uniform_q"] = "5/4"; forged.append(r)
r = copy.deepcopy(HONEST); r["conclusion"] = "fixed-point-exists"; forged.append(r)
for r in forged:
    check(not accepts(r), "forged record rejected")

print(f"verify_variable_coefficient_convergence: {CHECKS} checks passed")
