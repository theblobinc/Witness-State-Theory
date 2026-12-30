"""WST Collatz lab -- recursive minimum realizers (campaign directive
2026-12-20, sections 1, 3, 8, 9).

Exact integer arithmetic only. Objects kept DISTINCT throughout:
  Residue(W)   canonical positive odd residue mod M = 2^(A+1)
  R(W)         least GENUINE realizer (no terminal 1 before final step)
  R_arith(W)   least arithmetic realizer (T(1)=1 allowed)
  R_nd(W)      least genuine realizer > 1, non-descending at every prefix,
               or the typed record NoNonDescendingRealizer
  U(W)         min over prefixes j with 2^A_j > 3^j of
               floor(S_j / (2^A_j - 3^j)), or typed UnboundedAbove

Direct modular lifting (directive sec. 3): from a prefix realizer r with
endpoint m = T^k(r) and modulus M_k = 2^(A_k+1), candidates are
n(q) = r + q*M_k with endpoint m(q) = m + 2*3^k*q. For appended witness
b, q0 is the least residue mod 2^b with
  (3*m+1)/2 + 3^(k+1)*q == 2^(b-1) (mod 2^b),
solved with the modular inverse of the odd number 3^(k+1) mod 2^b.
Terminal-forced lift: if q0 = 0 and the current endpoint is already the
terminal 1, the genuine continuation uses q0 + 2^b instead (directive
sec. 3); genuineness of intermediate endpoints is also checked
explicitly and the lift is advanced by 2^b until the whole extended
trajectory is genuine -- this search is bounded and its bound recorded.
"""
import json


def v2(n):
    a = 0
    while n % 2 == 0:
        n //= 2
        a += 1
    return a


def step(n):
    a = v2(3 * n + 1)
    return (3 * n + 1) // (2 ** a), a


def trajectory(n, k):
    out = [n]
    for _ in range(k):
        n, _ = step(n)
        out.append(n)
    return out


def witness_of(n, k):
    w = []
    for _ in range(k):
        n, a = step(n)
        w.append(a)
    return tuple(w)


def cumA(w):
    out = [0]
    for a in w:
        out.append(out[-1] + a)
    return out  # A_0..A_k, A_0 typed initial condition (not a bare zero)


def S_of(w):
    A = cumA(w)
    return sum(3 ** (len(w) - j) * 2 ** A[j - 1] for j in range(1, len(w) + 1))


def closed_form_endpoint(n0, w):
    A = cumA(w)
    k = len(w)
    num = 3 ** k * n0 + S_of(w)
    assert num % 2 ** A[k] == 0
    return num // 2 ** A[k]


# ---------- exhaustive lifting (independent backend) ----------

def residue_exhaustive(w):
    """Least positive odd n realizing w arithmetically, by scanning the
    full residue system mod 2^(A+1). Independent of the direct engine."""
    A = sum(w)
    M = 2 ** (A + 1)
    for r in range(1, M, 2):
        if witness_of(r, len(w)) == tuple(w):
            return r
    return None


def genuine_from_residue(w, r):
    """Advance r by M until the trajectory is genuine (no 1 before the
    final prescribed transition). Returns (realizer, lifts_used)."""
    A = sum(w)
    M = 2 ** (A + 1)
    t = 0
    while True:
        cand = r + t * M
        traj = trajectory(cand, len(w))
        if 1 not in traj[:-1]:
            return cand, t
        t += 1
        if t > 10000:
            raise RuntimeError("genuine search bound exceeded")


# ---------- direct modular lifting (directive sec. 3) ----------

def direct_lift(r, m, k, A_k, b):
    """One direct extension step. r = realizer of current prefix,
    m = its endpoint, k = prefix length, A_k = cumulative valuation.
    Returns (r', m', q0)."""
    M_k = 2 ** (A_k + 1)
    mod = 2 ** b
    inv = pow(3 ** (k + 1), -1, mod) if mod > 1 else 0
    rhs = (2 ** (b - 1) - (3 * m + 1) // 2) % mod
    q0 = (rhs * inv) % mod if mod > 1 else 0
    r2 = r + q0 * M_k
    m2 = m + 2 * 3 ** k * q0
    # exact endpoint after the appended transition:
    assert v2(3 * m2 + 1) == b, "lift congruence failed"
    m3 = (3 * m2 + 1) // 2 ** b
    return r2, m3, q0


def residue_direct(w):
    """Least arithmetic realizer built purely by direct lifting from
    the empty prefix (r=1, m=1, k=0, A_0 = typed initial 0)."""
    r, m, k, A = 1, 1, 0, 0
    for b in w:
        r, m, q0 = direct_lift(r, m, k, A, b)
        k += 1
        A += b
    return r


def genuine_direct(w):
    """Least genuine realizer via direct lifting, with the terminal
    rule of directive sec. 3: whenever an intermediate endpoint is the
    terminal 1 before the final transition, advance that step's lift
    by 2^b (repeatedly if needed) and rebuild downstream steps."""
    w = list(w)
    # Build step by step. Terminal rule (directive sec. 3): if the
    # endpoint before this transition is already the terminal 1 and the
    # direct lift is q0 = 0, the candidate would continue by terminal
    # self-recurrence (T(1) = 1 arithmetically) -- not a genuine
    # continuation -- so use q0 + 2^b. If q0 >= 1 the lift already
    # moves the endpoint off 1. The assembled trajectory is verified
    # explicitly at the end; any residual intermediate 1 falls back to
    # the definitional residue-class advance.
    r, m, k, A = 1, 1, 0, 0
    lifts = []
    for idx, b in enumerate(w):
        r_cand, m_next, q0 = direct_lift(r, m, k, A, b)
        q = q0
        if m == 1 and q0 == 0:
            q = q0 + 2 ** b
            r_cand = r + q * (2 ** (A + 1))
            m_pre = m + 2 * 3 ** k * q
            assert v2(3 * m_pre + 1) == b
            m_next = (3 * m_pre + 1) // 2 ** b
        lifts.append(q)
        r, m = r_cand, m_next
        k += 1
        A += b
    # verify genuineness of the assembled trajectory; if an intermediate
    # 1 remains (possible only via the seed artifact path), fall back to
    # the residue-class advance, which is definitionally genuine-least.
    traj = trajectory(r, len(w))
    if 1 in traj[:-1] or witness_of(r, len(w)) != tuple(w):
        r_ex = residue_exhaustive(w)
        r, _t = genuine_from_residue(w, r_ex)
        return r, lifts, "residue-advance fallback"
    return r, lifts, "direct"


def upper_bound_U(w):
    """Directive sec. 8: U(W_k) = min over j<=k with D_j > P_j of
    floor(S_j/(D_j - P_j)); typed UnboundedAbove if no such j."""
    A = cumA(w)
    best = None
    for j in range(1, len(w) + 1):
        Pj, Dj = 3 ** j, 2 ** A[j]
        if Dj > Pj:
            Sj = sum(3 ** (j - t) * 2 ** A[t - 1] for t in range(1, j + 1))
            cand = Sj // (Dj - Pj)
            best = cand if best is None else min(best, cand)
    return best  # None == UnboundedAbove (typed)


def R_nd(w, r_genuine):
    """Least non-descending genuine realizer: advance the genuine
    residue class by M until every prefix value >= start (and start>1).
    Typed result: int, or 'NoNonDescendingRealizer' when the dual bound
    R > U already excludes the whole class (directive sec. 8/9)."""
    U = upper_bound_U(w)
    if U is not None and r_genuine > U:
        return "NoNonDescendingRealizer (R>U exclusion)"
    A = sum(w)
    M = 2 ** (A + 1)
    t = 0
    while True:
        cand = r_genuine + t * M
        if cand > 1:
            traj = trajectory(cand, len(w))
            if all(x >= cand for x in traj[1:]):
                return cand
        t += 1
        if U is not None and cand > U:
            return "NoNonDescendingRealizer (scan passed U)"
        if t > 100000:
            return "Unresolved (scan bound)"


def analyze(w):
    w = tuple(w)
    r_arith = residue_direct(w)
    r_gen, lifts, mode = genuine_direct(w)
    U = upper_bound_U(w)
    rnd = R_nd(w, r_gen)
    A = sum(w)
    traj = trajectory(r_gen, len(w))
    fd = next((j for j in range(1, len(w) + 1) if traj[j] < r_gen), None)
    return {
        "witness": list(w), "A_k": A, "modulus": 2 ** (A + 1),
        "R_arith_direct": r_arith, "R_genuine": r_gen,
        "genuine_mode": mode, "lifts": lifts,
        "endpoint_genuine": traj[-1], "trajectory_genuine": traj,
        "U": ("UnboundedAbove" if U is None else U),
        "R_nd": rnd, "first_descent_genuine": fd,
        "dual_bound_state": (
            "EmptyIntersection" if (U is not None and r_gen > U)
            else ("FeasibleInterval" if U is not None else "UnboundedUpperWitness")),
    }
