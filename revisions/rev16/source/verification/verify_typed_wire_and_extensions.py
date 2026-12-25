"""Finite conformance checks; analytic and BRST proofs are in the chapters."""
from fractions import Fraction as F
from itertools import product
import re
import sympy as sp

DIGITS = '123456789A'
STATUSES = {'Absent','Unknown','Invalid'}
# Explicit executable resource limit, not a mathematical invalidity judgment.
MAX_BYTES = 4096

def word(n):
    if type(n) is not int or n <= 0: raise ValueError('positive integer required')
    out = []
    while n:
        n,r = divmod(n-1,10); out.append(DIGITS[r])
    return ''.join(reversed(out))

def unword(s):
    if not s or any(c not in DIGITS for c in s): raise ValueError('alphabet')
    n=0
    for c in s: n=10*n+DIGITS.index(c)+1
    return n

def pack(layer, carrier, value):
    if layer=='S' and carrier=='NONE' and type(value) is str and value in STATUSES:
        profile='STATUS'; payload=value
    elif layer in ('D','E') and carrier in ('Z','Q'):
        if carrier=='Z' and type(value) is not int: raise ValueError('integer type')
        if carrier=='Q' and type(value) is not F: raise ValueError('rational type')
        if layer=='D':
            profile='DEC'; payload=str(value) if carrier=='Z' else f'{value.numerator}/{value.denominator}'
        else:
            profile='B10U'
            if value==0: payload='ADD_ID:'+carrier
            else:
                sign='POS' if value>0 else 'NEG'; mag=abs(value)+1
                payload=sign+':'+(word(mag) if carrier=='Z' else word(mag.numerator)+'/'+word(mag.denominator))
    else: raise ValueError('type')
    try: result=f'WST1|{layer}|{carrier}|{profile}|{payload}'.encode('ascii')
    except UnicodeEncodeError as e: raise ValueError('ASCII') from e
    if len(result)>MAX_BYTES: raise OverflowError('resource limit')
    return result

def parse(record):
    if type(record) is not bytes: raise ValueError('bytes required')
    if len(record)>MAX_BYTES: raise OverflowError('resource limit')
    try: magic,layer,carrier,profile,payload=record.decode('ascii').split('|')
    except (UnicodeDecodeError,ValueError) as e: raise ValueError('framing') from e
    if magic!='WST1': raise ValueError('magic')
    if (layer,carrier,profile)==('S','NONE','STATUS'):
        v=payload
    elif layer=='D' and carrier in ('Z','Q') and profile=='DEC':
        if carrier=='Z':
            if not re.fullmatch(r'0|-?[1-9][0-9]*',payload): raise ValueError('decimal')
            v=int(payload)
        else:
            if not re.fullmatch(r'(0|-?[1-9][0-9]*)/[1-9][0-9]*',payload): raise ValueError('decimal rational')
            a,b=map(int,payload.split('/')); v=F(a,b)
    elif layer=='E' and carrier in ('Z','Q') and profile=='B10U':
        if payload=='ADD_ID:'+carrier: v=0 if carrier=='Z' else F(0)
        else:
            sign,mag=payload.split(':')
            if sign not in ('POS','NEG'): raise ValueError('sign')
            if carrier=='Z': v=unword(mag)-1
            else:
                a,b=mag.split('/'); v=F(unword(a),unword(b))-1
            if v<=0: raise ValueError('nonpositive decoded magnitude')
            if sign=='NEG': v=-v
    else: raise ValueError('profile')
    if pack(layer,carrier,v)!=record: raise ValueError('noncanonical')
    return layer,carrier,v

def convert(record, layer):
    old,c,v=parse(record)
    if old not in ('D','E') or layer not in ('D','E'): raise ValueError('numeric layer required')
    return pack(layer,c,v)

def binary(op,a,b):
    la,ca,x=parse(a); lb,cb,y=parse(b)
    if (la,ca)!=(lb,cb) or la not in ('D','E'): raise ValueError('explicit conversion required')
    if op=='add': z=x+y
    elif op=='sub': z=x-y
    elif op=='mul': z=x*y
    elif op=='div' and ca=='Q' and y!=0: z=x/y
    else: raise ValueError('unsupported or undefined operation')
    return pack(la,ca,z)

def rejects(fn,*args):
    try: fn(*args)
    except (ValueError,OverflowError): return True
    return False

if __name__=='__main__':
    ints=list(range(-20,21)); rats=sorted({F(n,d) for n in range(-10,11) for d in range(1,7)})
    roundtrips=ops=0
    for c,vals in [('Z',ints),('Q',rats)]:
        for l in ('D','E'):
            for x in vals:
                r=pack(l,c,x); assert parse(r)==(l,c,x); assert pack(*parse(r))==r
                assert convert(convert(r,'E' if l=='D' else 'D'),l)==r
                roundtrips+=1
            for x,y in product(vals,repeat=2):
                a,b=pack(l,c,x),pack(l,c,y)
                for op,z in [('add',x+y),('sub',x-y),('mul',x*y)]+([('div',x/y)] if c=='Q' and y else []):
                    assert parse(binary(op,a,b))==(l,c,z); ops+=1
    for status in STATUSES: assert parse(pack('S','NONE',status))==('S','NONE',status)
    bad=[b'26',b'WST1|D|Z|DEC|026',b'WST1|D|Z|DEC|-0',b'WST1|D|Z|DEC|+1',b'WST1|D|Q|DEC|2/4',b'WST1|D|Q|DEC|0/2',b'WST1|D|Q|DEC|1/0',b'WST1|D|Q|DEC|1',b'WST1|E|Z|B10U|POS:1',b'WST1|E|Q|B10U|NEG:1/1',b'WST1|E|Q|B10U|POS:4/2',b'WST1|E|Q|B10U|ADD_ID:Z',b'WST1|E|Z|DEC|POS:2',b'WST1|E|Z|B10U|POS:0',b'WST1|E|Z|B10U|POS:a',b'WST1|S|NONE|STATUS|0',b'WST1|S|NONE|STATUS|VAC',b'WST1|D|Z|DEC|1\n',b'WST1|D|Z|DEC|1|2',b'WST1|D|R|DEC|1',b'WST2|D|Z|DEC|1',b'WST1|D|Z|DEC|\xff']
    assert all(rejects(parse,x) for x in bad)
    assert rejects(binary,'add',pack('D','Z',1),pack('E','Z',1))
    assert rejects(binary,'add',pack('D','Z',1),pack('D','Q',F(1)))
    assert rejects(binary,'add',pack('S','NONE','Absent'),pack('S','NONE','Absent'))
    assert rejects(binary,'div',pack('D','Z',1),pack('D','Z',1))
    assert rejects(binary,'div',pack('E','Q',F(1)),pack('E','Q',F(0)))
    print(f'PASS {roundtrips} canonical numeric record round trips, {ops} exact operations, {len(bad)} malformed records and five inadmissible operations rejected')

    def val(c,x): return sum((a*x**j for j,a in enumerate(c)),F(0))
    def bound(c,M,d): return sum((abs(a)*M**j if d==0 else j*abs(a)*M**(j-1) for j,a in enumerate(c) if j>=d),F(0))
    def enclose(p,q,a,b,N):
        if not p or not q or not all(type(x) is F for x in (*p,*q,a,b)) or type(N) is not int or N<=0 or a>=b: raise ValueError('domain')
        h=(b-a)/N; M=max(abs(a),abs(b)); P=bound(p,M,0); P1=bound(p,M,1); Q1=bound(q,M,1)
        ms=[a+(F(i)+F(1,2))*h for i in range(N)]; qs=[val(q,x) for x in ms]
        eta=min(map(abs,qs))-Q1*h/2
        if eta<=0: raise ValueError('denominator margin')
        L=P1/eta+P*Q1/eta**2; S=h*sum((val(p,x)/v for x,v in zip(ms,qs)),F(0)); e=L*(b-a)**2/(4*N)
        return eta,L,S,e
    def check(p,q,a,b,N,r):
        try: return type(r) is tuple and all(type(x) is F for x in r) and enclose(p,q,a,b,N)==r
        except ValueError: return False
    def mul(p,q):
        r=[F(0)]*(len(p)+len(q)-1)
        for i,x in enumerate(p):
            for j,y in enumerate(q): r[i+j]+=x*y
        return tuple(r)
    n=0
    for cc in product(range(-2,3),repeat=3):
        poly=tuple(map(F,cc))
        for q in [(F(2),F(1)),(F(2),F(-1)),(F(1),F(0),F(1))]:
            p=mul(poly,q); exact=sum(c/F(j+1) for j,c in enumerate(poly))
            for N in (2,4,8):
                rec=enclose(p,q,F(0),F(1),N); eta,L,S,e=rec
                assert check(p,q,F(0),F(1),N,rec) and S-e<=exact<=S+e
                for j in range(4):
                    badrec=list(rec); badrec[j]+=1; assert not check(p,q,F(0),F(1),N,tuple(badrec))
                n+=1
    assert enclose((F(1),),(F(1),F(1)),F(0),F(1),2)==(F(1),F(1),F(24,35),F(1,8))
    for N in range(1,33): assert rejects(enclose,(F(1),),(F(-1,2),F(1)),F(0),F(1),N)
    print(f'PASS {n} rational-function enclosures against exact integrals, {4*n} altered fields rejected, 32 pole-containing partitions rejected')

    # Independent finite graded tensor check: one contractible pair and one survivor.
    I=sp.eye(3); Q=sp.zeros(3); Q[1,0]=1; H=Q.T; E=sp.diag(0,0,1); G=sp.diag(1,-1,-1)
    assert Q*H+H*Q==I-E
    D=sp.kronecker_product(Q,I)+sp.kronecker_product(G,Q)
    HH=sp.kronecker_product(H,I)+sp.kronecker_product(E*G,H)
    EE=sp.kronecker_product(E,E)
    assert D**2==sp.zeros(9) and D*HH+HH*D==sp.eye(9)-EE
    assert D*EE==EE*D==sp.zeros(9)
    assert 9-2*D.rank()==1
    print('PASS graded tensor differential, contraction and one survivor on a nine-dimensional example')
    # Algebraic symbol of the flat linearized two-form gauge transformation.
    k=sp.Matrix(sp.symbols('k0:3')); lam=sp.Matrix(sp.symbols('l0:3')); B=k*lam.T-lam*k.T; k2=(k.T*k)[0]
    divergence=B.T*k
    assert sp.simplify(k2*B-k*divergence.T+divergence*k.T)==sp.zeros(3)
    print('PASS linearized two-form gauge symbol in a Euclidean test carrier')
    # Exact conditional rate equations (constant coefficient, no expansion).
    t,k0,n0,kappa,M=sp.symbols('t k n0 kappa M',positive=True)
    nt=n0/(1+k0*n0*t/2)
    assert sp.simplify(sp.diff(nt,t)+k0*nt**2/2)==0
    m2=2*kappa**2*M*nt
    assert sp.simplify(sp.diff(m2,t)/m2+k0*nt/2)==0
    assert F(1,2)*8*7==28
    print('PASS symmetric annihilation solution, curvature decay and Friedmann coefficient arithmetic')
    # Nine-dimensional bubble cut vs labeled two-body phase space.
    s,v=sp.symbols('s v',positive=True)
    angular=2*sp.pi**4/sp.gamma(4)
    phase=sp.simplify(angular/(2*sp.pi)**7*(sp.sqrt(s)*v/2)**6/(4*sp.sqrt(s)))
    integral=sp.beta(sp.Rational(1,2),sp.Rational(7,2))
    integral=sp.simplify(sp.expand_func(integral))
    assert sp.simplify(integral-5*sp.pi/16)==0
    imag=sp.simplify(-sp.gamma(-sp.Rational(5,2))/(4*sp.pi)**sp.Rational(9,2)*v/2*(s*v*v/4)**sp.Rational(5,2)*integral)
    assert sp.simplify(phase-s**sp.Rational(5,2)*v**6/(98304*sp.pi**3))==0
    assert sp.simplify(2*imag-phase)==0
    print('PASS nine-dimensional scalar cut coefficient against two-body phase-space coefficient')
