# SPDX-License-Identifier: MIT
"""Exact integer checker for the finite odd Collatz valuation-word decoder."""

def v2(x):
    if type(x) is not int or x <= 0:
        raise ValueError("v2 requires a positive integer")
    return (x & -x).bit_length() - 1


def decode_constant(k, A, S):
    """Return cumulative A_0,...,A_(k-1) or None for invalid input."""
    if any(type(x) is not int for x in (k, A, S)):
        return None
    if k < 1 or A < k or S <= 0:
        return None
    residual, previous, prefix = S, -1, []
    for j in range(k):
        if residual <= 0:
            return None
        a = v2(residual)
        if a <= previous or a >= A or (j == 0 and a != 0):
            return None
        prefix.append(a)
        residual -= (3 ** (k - 1 - j)) << a
        previous = a
    return tuple(prefix) if residual == 0 else None


def decode_endpoints(n, m, k, A, first_crossing=False):
    """Return step valuations a_1,...,a_k or None."""
    if any(type(x) is not int for x in (n, m, k, A)):
        return None
    if n <= 0 or m <= 0 or not n % 2 or not m % 2 or k < 1 or A < k:
        return None
    P, D = 3 ** k, 1 << A
    prefix = decode_constant(k, A, D * m - P * n)
    if prefix is None:
        return None
    if first_crossing and (
        D <= P or any((1 << prefix[j]) >= 3 ** j for j in range(1, k))
    ):
        return None
    cumulative = (*prefix, A)
    return tuple(b - a for a, b in zip(cumulative, cumulative[1:]))


def forward(n, k):
    x, A, first, word = n, 0, None, []
    for i in range(1, k + 1):
        y = 3 * x + 1
        a = v2(y)
        x, A = y >> a, A + a
        word.append(a)
        if first is None and (1 << A) > 3 ** i:
            first = i
    return x, A, tuple(word), first


def main():
    assert decode_endpoints(1, 1, 1, 2, True) == (2,)
    assert decode_endpoints(3, 5, 1, 1) == (1,)
    assert decode_endpoints(3, 5, 1, 1, True) is None
    assert decode_endpoints(3, 1, 2, 5, True) == (1, 4)
    assert decode_endpoints(1, 1, 2, 4) == (2, 2)
    assert decode_endpoints(1, 1, 2, 4, True) is None
    for invalid in [(0, 1, 1), (2, 1, 5), (2, 2, 0), (2, 3, 4),
                    (2, 2, 7), (2, 3, 9), (2, 3, 3), (1, 1, -1),
                    (True, 2, 1)]:
        assert decode_constant(*invalid) is None, invalid
    for invalid in [(0, 1, 1, 2), (2, 1, 1, 2), (1, 2, 1, 2),
                    (1, 1, 0, 2), (3, 1, 2, 1), (3, 3, 1, 1),
                    (-1, 1, 1, 2), (True, 1, 1, 2)]:
        assert decode_endpoints(*invalid) is None, invalid
    total = accepted = crossing_accepted = 0
    for n in range(1, 40, 2):
        for k in range(1, 7):
            x, actual_A, word, first = forward(n, k)
            for m in range(1, 40, 2):
                for A in range(k, 3 * k + 1):
                    expected = word if (m, A) == (x, actual_A) else None
                    actual = decode_endpoints(n, m, k, A)
                    assert actual == expected, (n, m, k, A, actual, expected)
                    crossing = decode_endpoints(n, m, k, A, True)
                    assert crossing == (expected if first == k else None)
                    total += 1
                    accepted += actual is not None
                    crossing_accepted += crossing is not None
    assert (total, accepted, crossing_accepted) == (19200, 95, 15)
    print(f"{total} tuples; {accepted} accepted; "
          f"{crossing_accepted} first crossings; zero mismatches")


if __name__ == "__main__":
    main()
