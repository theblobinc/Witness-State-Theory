"""Witnessed characteristic projection Pi_p(n) = (pi_p(n), W_p(n)).
Witness strengths: W0 residue only; W1 + vanishing classification;
W2 + sign and DUO type (sign, c, r); W3 + cycle information sufficient
for exact reconstruction (here W3 carries the full signed DUO encoding,
whose cost is exactly the encoding — no hidden copy: the witness IS the
accounted storage). Coefficient reconstruction and derivation
reconstruction are different objectives; nothing here reconstructs a
derivation."""
import sys
sys.path.insert(0, "src")
from lie_algebra.duo_coefficients import encode, decode

def classify_vanishing(n, p):
    """Typed vanishing classifications (multiple may apply in general;
    for a single integer coefficient the applicable ones are returned)."""
    out = []
    if n == 0:
        out.append("IntrinsicAdditiveIdentity")
    elif n % p == 0:
        out.append("CharacteristicAnnihilation")
    return out

def pi_p(n, p, level):
    """Return (residue, witness dict) at the given witness level 0..3."""
    residue = n % p
    if level == 0:
        return residue, {}
    if level == 1:
        return residue, {"vanishing": classify_vanishing(n, p)}
    enc = encode(n, p)
    if level == 2:
        return residue, {"vanishing": classify_vanishing(n, p),
                         "sign": enc[0], "duo": (enc[1], enc[2])}
    if level == 3:
        return residue, {"vanishing": classify_vanishing(n, p),
                         "signed_duo": enc}
    raise ValueError(level)

def reconstruct(residue, witness, p, level):
    """Exact coefficient reconstruction is possible iff level == 3."""
    if level < 3:
        return None
    return decode(witness["signed_duo"], p)
