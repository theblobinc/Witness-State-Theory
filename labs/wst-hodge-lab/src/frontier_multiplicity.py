"""Independent multiplicity-vector proof certificate for sextic frontiers.

Enumerates weak compositions of 6 into 5 nonzero residue classes, not
ordered sextic characters. Counts each orbit by the multinomial formula.
Finite arithmetic only; no claim about algebraic cycle classes.
"""
from itertools import product
from math import factorial
from collections import Counter
from json import dumps


def multiplicity_census():
    rows = []
    signature_counts = Counter()
    perm_counts = Counter()
    galois = set()
    for a, b, c, d in product(range(7), repeat=4):
        e = 6 - a - b - c - d
        if e < 0 or a + 2*b + 3*c + 4*d + 5*e != 18:
            continue
        v = (a, b, c, d, e)
        c2 = a == e and b == d and c % 2 == 0
        c3 = (a > 0 and e > 0) or (b > 0 and d > 0) or c >= 2
        c4 = ((a >= 2 and d > 0) or (a > 0 and b > 0 and c > 0)
              or b >= 3 or (b > 0 and e >= 2)
              or (c > 0 and d > 0 and e > 0) or d >= 3)
        sig = ''.join('T' if x else 'F' for x in (c2, c3, c4))
        denom = 1
        for n in v:
            denom *= factorial(n)
        weight = factorial(6) // denom
        assert not (c2 and not c3)
        if not c3:
            assert v in ((2, 0, 0, 4, 0), (0, 4, 0, 0, 2))
            assert c4
        signature_counts[sig] += weight
        perm_counts[sig] += 1
        galois.add(min(v, v[::-1]))
        rows.append({'multiplicities': list(v), 'signature': sig,
                     'ordered_weight': weight})
    assert len(rows) == 18
    assert len(galois) == 14
    assert sum(signature_counts.values()) == 1751
    assert dict(signature_counts) == {'TTF': 441, 'TTT': 560, 'FTT': 600,
                                      'FTF': 120, 'FFT': 30}
    assert dict(perm_counts) == {'TTF': 7, 'TTT': 3, 'FTT': 4,
                                 'FTF': 2, 'FFT': 2}
    return {'schema': 'wst-hodge-frontier-multiplicity/v1',
            'domain': 'six nonzero residues 1..5; multiplicity length 6, weighted sum 18',
            'permutation_orbits': len(rows), 'permutation_galois_orbits': len(galois),
            'ordered_count': sum(signature_counts.values()),
            'signature_counts': dict(signature_counts),
            'permutation_orbits_by_signature': dict(perm_counts), 'rows': rows,
            'scope': 'finite arithmetic only; no proof of cohomological algebraicity'}


if __name__ == '__main__':
    print(dumps(multiplicity_census(), indent=2, sort_keys=True))
