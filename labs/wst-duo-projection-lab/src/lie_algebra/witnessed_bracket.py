"""Witnessed bracket: a bracket value together with its typed vanishing
classifications (structured result; multiple classifications may apply —
never one forced enumeration). Classifications used here:
AlternatingSelfBracket, CommutingPair, CharacteristicAnnihilation,
StructuralZero (no table entry and inputs distinct basis elements are
handled by the caller context), JacobiCancellation (residual-level, in
jacobi_verifier). The numerical interpretation is the bracket value
itself; soundness is checked in tests: every classification asserted is
re-derived from the data."""
import sys
sys.path.insert(0, "src")
from lie_algebra.conventional import Fp

def witnessed_bracket(alg, x, y, source_alg=None, sx=None, sy=None):
    """Bracket in `alg`; if `source_alg` + source elements are given,
    also compare against the source bracket to detect characteristic
    annihilation (source nonzero, projected zero)."""
    val = alg.bracket(x, y)
    zero = alg.zero()
    cls = []
    if val == zero:
        cls.append("CommutingPair")
        if x == y:
            cls.append("AlternatingSelfBracket")
        if source_alg is not None and sx is not None:
            if source_alg.bracket(sx, sy) != source_alg.zero():
                cls.append("CharacteristicAnnihilation")
    return {"value": val, "is_zero": val == zero, "classifications": cls}

def reduce_witnessed(alg_z, p, x, y):
    """Witnessed characteristic projection of a bracket: reduce the
    integer algebra mod p and bracket there, with the source bracket
    retained as the witness context."""
    from lie_algebra.conventional import reduce_mod
    ap = reduce_mod(alg_z, p)
    xp = tuple(v % p for v in x); yp = tuple(v % p for v in y)
    return witnessed_bracket(ap, xp, yp, source_alg=alg_z, sx=x, sy=y)
