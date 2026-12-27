"""WST1 E/B10U exact scalar compatibility, matching Rev39 conformance suite.
Ordinary Python arithmetic is decoded compatibility only. Numeric payloads
have no zero digit; additive identities are typed, statuses are separate.
"""
from fractions import Fraction
DIGITS="123456789A"
STATUSES=frozenset(("Absent","Unknown","Invalid"))
MAX_BYTES=4096

def word(n):
    if type(n) is not int or n<=0: raise ValueError("positive bijective ordinal required")
    out=[]
    while n:
        n,r=divmod(n-1,10); out.append(DIGITS[r])
    return "".join(reversed(out))

def unword(s):
    if type(s) is not str or not s or len(s)>MAX_BYTES or any(c not in DIGITS for c in s):
        raise ValueError("bijective alphabet")
    n=0
    for c in s: n=10*n+DIGITS.index(c)+1
    return n

def pack(carrier,value):
    if carrier=="Z" and type(value) is int: v=value
    elif carrier=="Q" and type(value) is Fraction: v=value
    else: raise ValueError("declared exact carrier required")
    if v==0: payload="ADD_ID:"+carrier
    else:
        mag=abs(v)+1
        payload=("POS:" if v>0 else "NEG:")+(word(mag) if carrier=="Z" else word(mag.numerator)+"/"+word(mag.denominator))
    result=f"WST1|E|{carrier}|B10U|{payload}"
    if len(result)>MAX_BYTES: raise ValueError("scalar resource limit")
    return result

def unpack(record,carrier):
    if type(record) is not str or len(record)>MAX_BYTES or not record.isascii(): raise ValueError("scalar record")
    parts=record.split("|")
    if len(parts)!=5 or carrier not in ("Z","Q") or parts[:4]!=["WST1","E",carrier,"B10U"]: raise ValueError("profile or carrier")
    payload=parts[4]
    if payload=="ADD_ID:"+carrier: v=0 if carrier=="Z" else Fraction(0)
    else:
        fields=payload.split(":")
        if len(fields)!=2 or fields[0] not in ("POS","NEG"): raise ValueError("sign")
        sign,mag=fields
        if carrier=="Z": v=unword(mag)-1
        else:
            fields=mag.split("/")
            if len(fields)!=2: raise ValueError("rational")
            v=Fraction(unword(fields[0]),unword(fields[1]))-1
        if v<=0: raise ValueError("nonpositive decoded magnitude")
        if sign=="NEG": v=-v
    if pack(carrier,v)!=record: raise ValueError("noncanonical scalar")
    return v

def pack_status(status):
    if type(status) is not str or status not in STATUSES: raise ValueError("status")
    return "WST1|S|NONE|STATUS|"+status

def unpack_status(record):
    if type(record) is not str or not record.startswith("WST1|S|NONE|STATUS|"): raise ValueError("status profile")
    status=record.split("|")[-1]
    if pack_status(status)!=record: raise ValueError("status record")
    return status
