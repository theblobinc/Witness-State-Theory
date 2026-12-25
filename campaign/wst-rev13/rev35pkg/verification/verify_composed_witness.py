"""Deterministic fixed-graph checker for the physical rate in section 11.2.
The analytic leaf rules and amplitude identification are trusted theorems, not
proof-assistant results. The graph's exact rational joints are recomputed.
"""
from fractions import Fraction as F
from pathlib import Path
from itertools import product
import copy, json, math
import sympy as sp
import mpmath as mp
from verify_capstone import make_amplitude, check_amplitude, decode_q, encode_q, endpoints
ROOT=Path(__file__).resolve().parent
SCOPE={"background":"periodic-Type-II-circle-B", "frame":"local-9D-Einstein", "incoming":"dilaton-KK+1,-1", "outgoing":"two-identical-neutral-dilatons", "order":"sphere-exclusive-zero-velocity", "x":"WST1|D|Q|DEC|1/2", "units":"dimensionless-normalized-rate", "domain":"below-first-massive-pole"}
CHECKER="verify_composed_witness.py:check_graph"

def add(a,b): return a[0]+b[0],a[1]+b[1]
def mul(a,b):
    t=[x*y for x,y in product(a,b)]
    return min(t),max(t)
def inv(a):
    if a[0]<=0<=a[1]: raise ValueError('zero in denominator interval')
    return 1/a[1],1/a[0]
def sq(a):
    return ((F(0) if a[0]<=0<=a[1] else min(a[0]**2,a[1]**2)),max(a[0]**2,a[1]**2))
def gamma_interval(x):
    if not 0<x<1: raise ValueError('outside pole-free domain')
    U=x**3/(1-x)
    if U>=1: raise ValueError('upper bound unavailable')
    return 1+x**3/2, 1/(1-U)
def as_wire(I): return [encode_q(x) for x in I]
def from_wire(a):
    if type(a) is not list or len(a)!=2: raise ValueError('interval required')
    l,u=map(decode_q,a)
    if l>u: raise ValueError('reversed bounds')
    return l,u

def make_graph(N=128):
    # Fixed rule-to-observable binding. The labels are not user-defined names.
    beta=make_amplitude(N)
    if not check_amplitude(beta): raise ValueError('beta checker rejected')
    values={}; nodes=[]
    def put(i, rule, deps, I, payload):
        assert i not in values and all(x in values for x in deps)
        values[i]=I
        nodes.append({'id':i,'rule':rule,'deps':deps,'interval':as_wire(I),'payload':payload})
    x=decode_q(SCOPE['x'])
    put('pi','beta-geometric-leaf',[],endpoints(N),beta)
    put('F','gamma-log-leaf',[],gamma_interval(x),{'x':SCOPE['x']})
    put('F2','square',['F'],sq(values['F']),{})
    put('pi2','square',['pi'],sq(values['pi']),{})
    put('pi3','multiply',['pi2','pi'],mul(values['pi2'],values['pi']),{})
    put('invpi3','reciprocal',['pi3'],inv(values['pi3']),{})
    c=F(81,24576)
    put('norm','exact-rational',[],(c,c),{'value':encode_q(c)})
    put('Yft','multiply',['norm','invpi3'],mul(values['norm'],values['invpi3']),{})
    put('Y','multiply',['Yft','F2'],mul(values['Yft'],values['F2']),{})
    limit=F(9,8)
    assert values['F2'][0]>limit
    claim={'Gamma':copy.deepcopy(SCOPE),'C':{'observable':'Y=k0/(kappa9^4*M^7)','interval':as_wire(values['Y']),'excluded_upper_bound_on_Y_over_Yft':encode_q(limit)},'k':'conditional-bound-and-exclusion','s':'fixed-physical-rate-graph'}
    evidence={'c':copy.deepcopy(claim),'m':'fixed-composed-string-rate-v1','d':{'nodes':nodes,'root':'Y','ratio':'F2','exclusion':{'lower':encode_q(values['F2'][0]),'upper_claim':encode_q(limit)}},'v':CHECKER}
    return {'claim':claim,'evidence':evidence,'replay':{'checker':CHECKER,'method':'fixed-composed-string-rate-v1'}}

def check_graph(record):
    try:
        # strict field/edge/order check against independently recomputed graph;
        # validate each serialized interval and the original beta certificate.
        nodes=record['evidence']['d']['nodes']
        if type(nodes) is not list or len(nodes)!=9: return False
        ids=set()
        for node in nodes:
            if type(node['id']) is not str or node['id'] in ids: return False
            if not all(type(d) is str and d in ids for d in node['deps']): return False
            from_wire(node['interval']); ids.add(node['id'])
        beta=nodes[0]['payload']
        if not check_amplitude(beta): return False
        N=beta['evidence']['d']['N']
        from_wire(record['claim']['C']['interval'])
        # canonical JSON equality distinguishes bool from integer too.
        return json.dumps(record,sort_keys=True,separators=(',',':'),allow_nan=False)==json.dumps(make_graph(N),sort_keys=True,separators=(',',':'),allow_nan=False)
    except (KeyError,TypeError,ValueError,OverflowError,UnicodeError,AssertionError): return False

def checks():
    rec=make_graph()
    assert check_graph(rec)
    lo,hi=from_wire(rec['claim']['C']['interval'])
    mp.mp.dps=80; x=mp.mpf('0.5')
    f=mp.gamma(1-x)/mp.gamma(1+x)*(mp.gamma(1+x/2)/mp.gamma(1-x/2))**2
    y=81*f*f/(24576*mp.pi**3)
    conv=lambda t:mp.mpf(t.numerator)/t.denominator
    assert conv(lo)<y<conv(hi)
    print('PASS exact composed graph: 9 nodes, beta and gamma leaves, normalized rate enclosure:',float(lo),float(hi))
    print('PASS excluded ratio <= 9/8: exact lower bound 289/256')
    bad=[]
    for j in range(9):
        r=copy.deepcopy(rec); r['evidence']['d']['nodes'][j]['interval'][0]=encode_q(F(0)); bad.append(r)
        r=copy.deepcopy(rec); r['evidence']['d']['nodes'][j]['rule']='unregistered';bad.append(r)
        r=copy.deepcopy(rec); r['evidence']['d']['nodes'][j]['deps']=['Y'];bad.append(r)
    for key in SCOPE:
        r=copy.deepcopy(rec);r['claim']['Gamma'][key]='wrong-scope';bad.append(r)
    r=copy.deepcopy(rec);r['evidence']['d']['nodes'][0]['payload']['claim']['k']='false';bad.append(r)
    r=copy.deepcopy(rec);r['evidence']['d']['nodes'][1]['payload']['x']='WST1|D|Q|DEC|3/4';bad.append(r)
    r=copy.deepcopy(rec);r['evidence']['d']['exclusion']['upper_claim']=encode_q(F(2));bad.append(r)
    r=copy.deepcopy(rec);r['evidence']['d']['nodes'][1]['interval'][0]='WST1|D|Q|DEC|-0/1';bad.append(r)
    r=copy.deepcopy(rec);r['evidence']['d']['root']='F2';bad.append(r)
    assert all(not check_graph(r) for r in bad)
    print('PASS altered graph records rejected:',len(bad))
    (ROOT/'composed_rate_witness.json').write_text(json.dumps(rec,indent=2)+'\n')
    # validate signed interval primitives, repeated operands do not assume independence.
    intervals=[(F(a),F(b)) for a in range(-3,4) for b in range(a,4)]
    cases=0
    for a,b in product(intervals,repeat=2):
        for p,q in product(a,b):
            assert add(a,b)[0]<=p+q<=add(a,b)[1]
            assert mul(a,b)[0]<=p*q<=mul(a,b)[1]
            assert sq(a)[0]<=p*p<=sq(a)[1]
            if not b[0]<=0<=b[1]: assert inv(b)[0]<=1/q<=inv(b)[1]
            cases+=1
    print('PASS interval endpoint cases:',cases)
    # partial absorptive spectrum and trace, standard harmonic normalization.
    z=sp.symbols('z'); h=[math.comb(l+7,7)-(math.comb(l+5,7) if l>=2 else 0) for l in (0,2,4)]
    a=[F(783,1280),F(13,768),F(1,3840)]
    eigen=[v*F(int(sp.gegenbauer(l,3,1)),d) for v,l,d in zip(a,(0,2,4),h)]
    assert h==[1,35,294] and eigen==[F(783,1280),F(13,1280),F(1,8960)]
    assert sum(d*v for d,v in zip(h,eigen))==1 and sum(h)==330
    assert sp.expand(sum(sp.Rational(v.numerator,v.denominator)*sp.gegenbauer(l,3,z) for l,v in zip((0,2,4),a))-(3+z*z)**2/16)==0
    print('PASS partial absorptive operator rank 330, normalized trace 1, spectrum',eigen)
    # sample narrow thermal peak limit by splitting at its location.
    mp.mp.dps=45
    d=mp.mpf('0.1'); e=mp.mpf('0.00000001'); kernel=lambda y:y**3*mp.exp(-y)/((y-d)**2+e**2)/6
    I=mp.quad(kernel,[0,d-100*e,d-e,d,d+e,d+100*e,1,mp.inf])
    asym=mp.pi*d**3*mp.exp(-d)/6
    assert abs(e*I/asym-1)<mp.mpf('0.0001')
    print('PASS narrow shifted thermal model sample (numerical, not physical self-energy)')
    # source weights and derivative obstruction examples.
    phi,rho=sp.symbols('phi rho',real=True); Phi=phi+rho/2
    vol=sp.exp(18*phi/7)
    assert sp.simplify(vol*sp.exp(-rho)-sp.exp(18*phi/7-rho))==0
    assert sp.simplify(vol*sp.exp(rho)-sp.exp(18*phi/7+rho))==0
    assert sp.simplify(vol*sp.exp(-Phi)-sp.exp(11*phi/7-rho/2))==0
    b,c,p=sp.symbols('b c p',real=True); E=sp.exp(b*phi-c*sp.exp(-p*phi))
    assert sp.simplify(sp.diff(E,phi)-(b+c*p*sp.exp(-p*phi))*E)==0
    print('PASS flux/tension exponents and suppressed-correction derivative')
if __name__=='__main__': checks()
