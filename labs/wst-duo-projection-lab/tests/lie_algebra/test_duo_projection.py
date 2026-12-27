import sys
sys.path.insert(0, "src")
from lie_algebra.duo_coefficients import (encode, decode, residue_of,
    neg_enc, add_enc, sub_enc, mul_enc)
from lie_algebra.characteristic_projection import pi_p, reconstruct, classify_vanishing
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

for p in (2, 3, 5, 7, 11):
    check(f"p={p} decode(encode(n))=n for -500..500",
          all(decode(encode(n, p), p) == n for n in range(-500, 501)))
    check(f"p={p} residue recovered from DUO form = n mod p",
          all(residue_of(encode(n, p), p) == n % p for n in range(-500, 501)))
    check(f"p={p} neg/add/sub/mul on encodings match integer ops (bounded)",
          all(decode(neg_enc(encode(n, p), p), p) == -n
              and decode(add_enc(encode(n, p), encode(m, p), p), p) == n + m
              and decode(sub_enc(encode(n, p), encode(m, p), p), p) == n - m
              and decode(mul_enc(encode(n, p), encode(m, p), p), p) == n * m
              for n in range(-40, 41) for m in range(-40, 41)))
    check(f"p={p} zero is the typed additive identity, not a positive glyph",
          encode(0, p) == ("zero", 0, 0) and decode(("zero", 0, 0), p) == 0)
    check(f"p={p} W3 reconstructs exactly; W0-W2 do not claim to",
          all(reconstruct(*pi_p(n, p, 3), p, 3) == n for n in range(-200, 201))
          and all(reconstruct(*pi_p(n, p, lv), p, lv) is None for lv in (0, 1, 2)
                  for n in (7, -7)))
    check(f"p={p} W0 fibre ambiguity: n and n+p share residue, differ as integers",
          pi_p(3, p, 0)[0] == pi_p(3 + p, p, 0)[0] and 3 != 3 + p)
check("vanishing classification: 0 additive identity; 10 mod 5 characteristic annihilation; 7 mod 5 none",
      classify_vanishing(0, 5) == ["IntrinsicAdditiveIdentity"]
      and classify_vanishing(10, 5) == ["CharacteristicAnnihilation"]
      and classify_vanishing(7, 5) == [])
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
