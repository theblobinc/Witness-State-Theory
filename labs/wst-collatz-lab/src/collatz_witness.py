"""WST Collatz lab - witness engine v1.

Accelerated odd-only Collatz map T(n) = (3n+1) / 2^{a}, a = v2(3n+1) >= 1
for odd n. Every transition carries its division witness a_i; nothing about
how a state was reached is discarded.

Witness state W_k = (n_k, p_k, v_k, h_k, d_k, omega_k):
  n_k current positive integer, p_k typed parity, v_k exact divisibility
  record, h_k transition history (witness prefix), d_k descent evidence,
  omega_k transition witness of the last step.

Typed zero (Hugh, Dec 13, 2026): distinct zero-meanings are kept as distinct
typed records (see TypedZero), never collapsed to a bare zero in the witness
layer. Code-layer plain 0 is declared exempt per the layer-tagged notation
rule; conversions are witnessed receipts.
"""
import math
from dataclasses import dataclass, field

LOG2_3 = math.log2(3)  # ~= 1.5849625007, the critical average threshold

class TypedZero:
    EXACT_DIVISIBILITY = "zero_exact_divisibility"      # n mod 2 = 0
    CANCELLATION = "zero_cancellation"                  # n - n = 0
    NO_FACTOR = "zero_no_factor"                        # v2(n) = 0 (n odd)
    RECURRENCE = "zero_recurrence"                      # C^k(n) - n = 0
    TERMINAL = "zero_terminal"                          # terminal condition
    NO_DESCENT_OBSERVED = "zero_no_descent_observed"    # unresolved witness
    NO_DESCENT_POSSIBLE = "zero_no_descent_possible"    # proven impossibility

CLASSIFICATIONS = ("Realized", "Extendible", "FiniteOnly", "Descending",
                   "Recurrent", "Inadmissible", "Unresolved", "Terminal")

def v2(m):
    """Exact 2-adic valuation of a positive integer (code layer)."""
    assert m >= 1
    a = 0
    while m % 2 == 0:
        m //= 2
        a += 1
    return a

def step(n):
    """One accelerated step on odd n. Returns (n_next, a)."""
    assert n >= 1 and n % 2 == 1, "accelerated map is defined on odd n"
    m = 3 * n + 1
    a = v2(m)
    return m // (2 ** a), a

@dataclass
class WitnessState:
    n: int
    k: int
    A: int                      # cumulative witness sum A_k
    history: tuple              # witness prefix (a_1..a_k)
    n0: int
    first_descent_step: object = None  # int or TypedZero.NO_DESCENT_OBSERVED

    @property
    def average(self):
        return (self.A / self.k) if self.k >= 1 else None

    @property
    def classification(self):
        if self.n == 1:
            return "Terminal"
        if self.first_descent_step is not None:
            return "Descending"
        return "Unresolved"

def trajectory(n0, max_steps=100000):
    """Full witnessed trajectory of odd n0 down to 1 (or max_steps).

    Returns dict with states, witness sequence, A_k list, averages,
    first_descent_step, classification.
    """
    assert n0 >= 1 and n0 % 2 == 1
    n, A, hist = n0, 0, []
    states = [WitnessState(n=n0, k=0, A=0, history=(), n0=n0)]
    first_descent = None
    while n != 1 and len(hist) < max_steps:
        n, a = step(n)
        A += a
        hist.append(a)
        if first_descent is None and n < n0:
            first_descent = len(hist)
        states.append(WitnessState(n=n, k=len(hist), A=A, history=tuple(hist),
                                   n0=n0, first_descent_step=first_descent))
    terminal = (n == 1)
    return {
        "n0": n0,
        "witness_sequence": tuple(hist),
        "A_values": [s.A for s in states[1:]],
        "averages": [(s.A / s.k) for s in states[1:]],
        "states": states,
        "first_descent_step": first_descent if first_descent is not None
                              else TypedZero.NO_DESCENT_OBSERVED,
        "classification": "Terminal" if terminal else "Unresolved",
        "terminal": terminal,
        "steps": len(hist),
        "log2_3": LOG2_3,
    }

def closed_form_nk(n0, witness_prefix):
    """Exact closed form: n_k = (3^k n_0 + sum_{j=1..k} 3^{k-j} 2^{A_{j-1}}) / 2^{A_k}.

    A_0 is an explicitly typed initial condition (TypedZero-annotated empty
    accumulation), not a bare empty-sum zero.
    """
    k = len(witness_prefix)
    A_prev = [0]
    for a in witness_prefix:
        A_prev.append(A_prev[-1] + a)
    A_k = A_prev[k]
    num = (3 ** k) * n0
    for j in range(1, k + 1):
        num += (3 ** (k - j)) * (2 ** A_prev[j - 1])
    assert num % (2 ** A_k) == 0, "closed form must be exact"
    return num // (2 ** A_k)

def verify_closed_form(n0, steps):
    """Run the engine and check the closed form reproduces every n_k."""
    tr = trajectory(n0)
    w = tr["witness_sequence"][:steps]
    n = n0
    for i in range(1, len(w) + 1):
        n, _ = step(n)
        if closed_form_nk(n0, w[:i]) != n:
            return False
    return True
