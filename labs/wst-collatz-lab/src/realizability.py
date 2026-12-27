"""Realizability of finite witness prefixes.

A finite witness prefix (a_1..a_k) determines n_0 uniquely modulo
2^{A_k + 1}: the exact-valuation condition at the last step is a
condition on n_{k-1} modulo 2^{a_k + 1}, and n_{k-1} depends on n_0
modulo 2^{A_{k-1} + 1} scaled by 3^{k-1} (a 2-adic unit).
This module constructs the minimal positive integer realizing a prefix
(forward lifting) and verifies it by re-running the engine.

Worked anchor (all-ones family): the prefix of k ones is realized
minimally by n_0 = 2^{k+1} - 1 (verified k = 1..12 in the smoke suite).
The originating scoping text stated 2^k - 1; under the accelerated map
2^k - 1 realizes k-1 ones (its k-th witness is > 1), so the lab records
the corrected minimal realizer here and in STATE.md. The load-bearing
anchor is unaffected: k ones force 2^k | (n_0 + 1) (from
n_i + 1 = (3/2)^i (n_0 + 1)), so no finite positive integer realizes
the infinite all-ones sequence; its 2-adic limit is -1.
"""
from collatz_witness import v2

def realize_prefix(prefix):
    """Minimal positive odd integer realizing the given witness prefix.

    Returns (n0_min, modulus) with the realizing class n0 == n0_min
    (mod modulus), modulus = 2^{A_k + 1}.
    """
    residues = {1}
    modulus = 2  # odd residues mod 2
    A = 0
    for idx, a in enumerate(prefix):
        A += a
        new_modulus = 2 ** (A + 1)
        survivors = set()
        for r in residues:
            cand = r
            while cand < new_modulus:
                m = cand
                good = True
                for aj in prefix[: idx + 1]:
                    mm = 3 * m + 1
                    if v2(mm) != aj:
                        good = False
                        break
                    m = mm // (2 ** aj)
                if good:
                    survivors.add(cand)
                cand += modulus
        assert len(survivors) == 1, f"step {idx}: survivors {sorted(survivors)}"
        residues = survivors
        modulus = new_modulus
    r = next(iter(residues))
    # Minimal GENUINE realizer: the least member of the class whose
    # trajectory actually performs every step (no intermediate value is
    # the terminal 1 before the final step). A class representative can
    # reach 1 early (e.g. prefix (4,2): class rep 5 steps 5 -> 1, and the
    # second witness would only be the terminal self-step of 1).
    cand = r if r >= 1 else modulus
    while True:
        if _genuinely_realizes(prefix, cand):
            return cand, modulus
        cand += modulus

def _genuinely_realizes(prefix, n0):
    from collatz_witness import step
    n = n0
    for i, a in enumerate(prefix):
        if n == 1:
            return False
        n, aa = step(n)
        if aa != a:
            return False
    return True

def verify_realization(prefix, n0):
    return _genuinely_realizes(prefix, n0)

def all_ones_minimal(k):
    n0, modulus = realize_prefix([1] * k)
    return n0, modulus
