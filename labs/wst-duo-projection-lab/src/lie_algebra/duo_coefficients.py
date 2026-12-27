"""DUO coefficients: positive contract + signed extension v0.1 (lab-local).

READ-ONLY canonical input: /datastore2/xavi-wg/xavi-memory/docs/
DUO_MATH_NUMERALS_V0_1.md (hashed in references/LIE-SOURCES.md).
Positive contract preserved exactly: N = c*(M-1) + r, 1 <= r <= M-1, c >= 0.
For mod p this lab uses DUO Mod p+1: N = c*p + r, 1 <= r <= p, pi_p(N) = r mod p.

Signed extension "duo-signed-v0.1" (2026-12-20, lab-local, versioned):
an encoding is a tuple (sign, c, r) with sign in {"pos","neg","zero"}:
- n > 0: ("pos", c, r), n = c*p + r, 1 <= r <= p, c >= 0.
- n < 0: ("neg", c, r), |n| = c*p + r, 1 <= r <= p, c >= 0.
- n = 0: ("zero", 0, 0) — the TYPED additive-identity outcome; it is not
  part of the positive range and no existing glyph is reinterpreted.
decode(encode(n)) = n for every integer n (tested exhaustively in bounds).
Arithmetic (+, -, *, negation) on encodings is defined through the
conventional interpretation (decode -> integer op -> encode); compatibility
with integer arithmetic is therefore a theorem of the construction and is
verified exhaustively in the test bounds. The witnessed representation is
never claimed to BE the field F_p.
"""

def duo_decompose_pos(N, p):
    """Positive contract, DUO Mod p+1 form: N>=1 -> (c, r), N = c*p + r."""
    assert N >= 1 and p >= 2
    c, rem = divmod(N - 1, p)
    return c, rem + 1

def encode(n, p):
    assert p >= 2
    if n == 0:
        return ("zero", 0, 0)
    c, r = duo_decompose_pos(abs(n), p)
    return ("pos" if n > 0 else "neg", c, r)

def decode(enc, p):
    sign, c, r = enc
    if sign == "zero":
        assert c == 0 and r == 0
        return 0
    assert c >= 0 and 1 <= r <= p and sign in ("pos", "neg")
    v = c * p + r
    return v if sign == "pos" else -v

def residue_of(enc, p):
    """pi_p of the encoded integer, recovered from the DUO form alone:
    r mod p for pos/neg magnitudes, with sign applied mod p."""
    sign, c, r = enc
    if sign == "zero":
        return 0
    m = r % p
    return m if sign == "pos" else (-m) % p

def neg_enc(enc, p):
    sign, c, r = enc
    if sign == "zero":
        return enc
    return ("neg" if sign == "pos" else "pos", c, r)

def add_enc(a, b, p): return encode(decode(a, p) + decode(b, p), p)
def sub_enc(a, b, p): return encode(decode(a, p) - decode(b, p), p)
def mul_enc(a, b, p): return encode(decode(a, p) * decode(b, p), p)
