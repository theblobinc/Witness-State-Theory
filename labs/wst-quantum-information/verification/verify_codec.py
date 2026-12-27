from fractions import Fraction as F
from wsqit.codec import *
m=(((F(1,2),0),(0,F(1,2))),((0,F(-1,2)),(F(1,2),0)))
b=encode(m,(2,))
assert decode(b)==(m,(2,))
assert encode(*decode(b))==b and len(signature(b))==64
for bad in [b+b" ",b.replace(b'Q(i)',b'R')]:
    try: decode(bad)
    except ValueError: pass
    else: raise AssertionError("accepted noncanonical record")
print("codec: exact roundtrip, canonical rejection, signature")
