#!/usr/bin/env python3
"""CRT multi-prime fingerprint filter (Tier 2, engines #2).

Filter layer for C-kernel sweeps (p2enumk-class): a candidate integer or
integer vector is fingerprinted by its residues / rolling hash modulo
several distinct primes. Fingerprint equality PROPOSES a match only;
exact verification DECIDES (ground-truth discipline unchanged).

Collision bound: distinct ints differing by D collide on prime p only if
p | D; using primes whose product exceeds |D| makes int collision
impossible, otherwise probability is heuristic only and exact check is
mandatory. Vectors use base-B rolling hash per prime (B=9113823 default);
a constructed collision (differ by product of the primes) is exercised
in the self-test to prove the exact verifier, not the filter, decides.

Usage: crt_fingerprint.py --self-test
Exit: 0 pass, 1 fail.
MIT, (c) Us.
"""
import sys

DEFAULT_PRIMES = (2147483647, 2147483629, 2147483587, 2147483579)  # near 2^31
BASE = 9113823

class Fingerprinter:
    def __init__(self, primes=DEFAULT_PRIMES, base=BASE):
        assert len(set(primes)) == len(primes) and all(p > 2 for p in primes)
        self.primes, self.base = tuple(primes), base
    def fp_int(self, n):
        return tuple(n % p for p in self.primes)
    def fp_vector(self, vec):
        out = []
        for p in self.primes:
            h = 0
            for v in vec:
                h = (h * (self.base % p) + (v % p)) % p
            out.append(h)
        return tuple(out)
    def matches_int(self, a, b):
        return self.fp_int(a) == self.fp_int(b)
    def filter_ints(self, target, candidates, verify):
        """Return (proposed, verified): fingerprint proposals, then exact."""
        tfp = self.fp_int(target)
        proposed = [c for c in candidates if self.fp_int(c) == tfp]
        return proposed, [c for c in proposed if verify(c, target)]

def self_test():
    fp = Fingerprinter()
    # equal ints propose + verify; distinct ints (small diff) never propose
    assert fp.matches_int(123456789012345, 123456789012345)
    assert not fp.matches_int(123456789012345, 123456789012346)
    # vectors: order matters, exact-equal matches
    assert fp.fp_vector((3, 1, 4)) == fp.fp_vector((3, 1, 4))
    assert fp.fp_vector((3, 1, 4)) != fp.fp_vector((4, 1, 3))
    # constructed full collision: differ by product of primes -> filter
    # proposes, exact verification REJECTS. This is the discipline test.
    prod = 1
    for p in fp.primes: prod *= p
    a, b = 42, 42 + prod
    proposed, verified = fp.filter_ints(a, [b, a, a + 1], lambda c, t: c == t)
    assert proposed == [b, a] and verified == [a], (proposed, verified)
    # batch sweep shape: 10k candidates, one true hit
    cands = list(range(0, 200000, 20))
    proposed, verified = fp.filter_ints(100000, cands, lambda c, t: c == t)
    assert verified == [100000] and proposed == [100000], (proposed, verified)
    print("self-test PASS: propose/verify split held; constructed "
          "product-of-primes collision proposed by filter, rejected by exact check")
    return 0

if __name__ == "__main__":
    if "--self-test" in sys.argv:
        sys.exit(self_test())
    print("usage: crt_fingerprint.py --self-test"); sys.exit(3)
