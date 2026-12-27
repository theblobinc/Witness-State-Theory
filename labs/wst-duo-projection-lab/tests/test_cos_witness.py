import sys
sys.path.insert(0, "src")
from fractions import Fraction
from cos_witness import (circle_point, domain, proj, witness, witnessed,
                         fibres, reconstruct, max_fibre, sign)

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

TS = [Fraction(k) for k in range(-4, 5)] + [Fraction(1, 2), Fraction(-1, 2),
      Fraction(2, 3), Fraction(-2, 3), Fraction(3, 4), Fraction(-3, 4), None]
D = domain(TS)
check("all domain points exactly on the unit circle",
      all(c * c + s * s == 1 for c, s in D))
check("domain deduplicated, size >= 15", len(D) == len(set(D)) and len(D) >= 15)
pf = fibres(D, proj); wf = fibres(D, witnessed)
check("plain cos fibres: max size exactly 2 (theta vs -theta)",
      max(len(v) for v in pf.values()) == 2)
check("every 2-element cos fibre is a conjugate pair {(c,s),(c,-s)}, s != 0",
      all(v[1] == (v[0][0], -v[0][1]) and v[0][1] != 0
          for v in pf.values() if len(v) == 2))
check("singleton cos fibres exactly the axis points (s = 0)",
      all(v[0][1] == 0 for v in pf.values() if len(v) == 1))
check("witnessed fibres all singleton: (cos, sign sin) injective on the domain",
      all(len(v) == 1 for v in wf.values()))
check("exact reconstruction for every domain state via the one-bit witness",
      all(reconstruct(D, witnessed(p)) == p for p in D))
check("witness takes 0 only on axis points",
      all((witness(p) == 0) == (p[1] == 0) for p in D))
check("conjugate pairs share cos and differ in witness sign",
      all(witness(a) == -witness(b) and witness(a) != 0
          for v in pf.values() if len(v) == 2 for a, b in [(v[0], v[1])]))
check("minimum fixed-length witness cost: plain max fibre 2 -> 1 bit, witnessed -> 0",
      max_fibre(D, proj) == 2 and max_fibre(D, witnessed) == 1)
check("negative control: cos alone does NOT reconstruct (some state lost)",
      any(reconstruct(D, (proj(p), witness(p))) is not None and
          len([q for q in D if proj(q) == proj(p)]) == 2 for p in D if p[1] != 0))
check("t and -t give conjugate points", all(
    circle_point(Fraction(k)) == (circle_point(Fraction(-k))[0],
                                  -circle_point(Fraction(-k))[1])
    for k in range(0, 5)))
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
