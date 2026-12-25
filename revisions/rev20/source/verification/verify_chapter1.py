from fractions import Fraction as F

DIGITS = '123456789A'

def bijective(n):
    if n < 0:
        raise ValueError('positive numeral required')
    if n == 0:
        return 'ADD_ID:Z'
    out = []
    while n:
        n, r = divmod(n - 1, 10)
        out.append(DIGITS[r])
    return ''.join(reversed(out))

def encode_q(x):
    if x == 0:
        return 'ADD_ID:Q'
    sign = 'POS' if x > 0 else 'NEG'
    m = abs(x) + 1
    return (sign, bijective(m.numerator),
            bijective(m.denominator))

N = 16
b = a = rho = F(1, 2)
c = F(1)
A_cert = F(0)
for n in range(N + 1):
    A_cert += 2 * c * rho**n / (a + n)
    c *= (n + 1 - b) / (n + 1)
R = rho * (1 + abs(b) / (N + 2))
D = N + 1 + a
assert R < 1 and D > 0
C = 2 * abs(c) * rho**(N + 1) / (D * (1 - R))
l = F(707106781186547, 10**15)
h = F(707106781186548, 10**15)
assert 0 < l < h and l*l < F(1, 2) < h*h
lower, upper = A_cert*l, (A_cert+C)*h
assert F('3.14159249') < lower <= upper < F('3.14159268')
print(encode_q(lower), encode_q(upper))

# Exact finite complex profile: ordered rational real components.
def read_word(word):
    if not isinstance(word, str) or not word or any(
            ch not in DIGITS for ch in word):
        raise ValueError('invalid positive word')
    n = 0
    for ch in word:
        n = 10*n + DIGITS.index(ch) + 1
    return n

def encode_r(x):
    return 'ADD_ID:R' if x == 0 else encode_q(x)

def decode_r(code):
    if code == 'ADD_ID:R':
        return F(0)
    if not isinstance(code, tuple) or len(code) != 3:
        raise ValueError('invalid real component')
    sign, a, b = code
    if sign not in ('POS', 'NEG'):
        raise ValueError('invalid sign')
    m = F(read_word(a), read_word(b)) - 1
    if m <= 0:
        raise ValueError('nonpositive decoded magnitude')
    x = m if sign == 'POS' else -m
    if encode_r(x) != code:
        raise ValueError('noncanonical component')
    return x

def encode_c(x, y):
    if not isinstance(x, F) or not isinstance(y, F):
        raise TypeError('exact rational components required')
    if x == y == 0:
        return 'ADD_ID:C'
    return ('COMPLEX', encode_r(x), encode_r(y))

def decode_c(code):
    if code == 'ADD_ID:C':
        return F(0), F(0)
    if (not isinstance(code, tuple) or len(code) != 3
            or code[0] != 'COMPLEX'):
        raise ValueError('invalid complex record')
    x, y = decode_r(code[1]), decode_r(code[2])
    if encode_c(x, y) != code:
        raise ValueError('noncanonical complex record')
    return x, y

samples = sorted({F(n, d) for n in range(-4, 5)
                  for d in range(1, 5)})
for x in samples:
    for y in samples:
        z = encode_c(x, y)
        assert decode_c(z) == (x, y)
        assert encode_c(*decode_c(z)) == z
        assert encode_c(x-x, y-y) == 'ADD_ID:C'
        assert decode_c(encode_c(x*x+y*y, x*y-y*x)) == (
            x*x+y*y, F(0))
assert encode_c(F(0), F(0)) == 'ADD_ID:C'
for bad in ('ADD_ID:Q', 'ADD_ID:R', 'REF', 'VAC',
            'Absent', 'Unknown', 'Invalid',
            ('COMPLEX', 'ADD_ID:R', 'ADD_ID:R'),
            ('COMPLEX', ('POS', '1', '1'), 'ADD_ID:R'),
            ('COMPLEX', ('POS', '4', '2'), 'ADD_ID:R'),
            ('COMPLEX', ('POS', '0', '1'), 'ADD_ID:R')):
    try:
        decode_c(bad)
    except ValueError:
        pass
    else:
        raise AssertionError(('accepted invalid code', bad))
print('PASS: complex round-trips, cancellation, conjugate',
      'products and 11 rejection cases;', len(samples)**2,
      'ordered rational pairs')
