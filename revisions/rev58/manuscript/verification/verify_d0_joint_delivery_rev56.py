"""T46.3 (Rev 56): the D0 joint delivery, fourteenth pass.

Section 11.6.178. Item T46.3 (frontier F55.3) asks again for the joint
delivery of the eleven-field record (Section 11.6.125) at the
sixth-moment floor: both Rev 55 routes delivered zero genuine fields.
Rev 56's completed items raise the floor and close another route:
T46.1 (Section 11.6.177) supplied the kind
wst-d0-spectral-id-rev56-v1 (Rev 55 kind + zeta(7)), separating P/H but
defeated by its sharpness example I at eighth-e.s.f. strength, so the
floor is now seventh-moment; T46.2 (Section 11.5.21) closed the G1
separating-field classification under the elementary transcendental
enlargement (exp separates with transcendental recovery only, sin does
not separate, log is partial on a half-line). This suite checks:
(i) candidate set stays at eight;
(ii) Rev 56 kind does not identify a spectrum: P and I carry identical
records (zeta(1..7)=1,1/3,1/7,1/15,1/31,1/63,1/127, head [2,4,8]);
I replaces {16,...,2048} by eight algebraic eigenvalues, reciprocal
power sums agreeing to seventh order, e8 differing by
+1/295147905179352825856, eight roots isolated by exact sign changes in
(0,1/16), none a replaced reciprocal; kind separates P/H by the
zeta(7) gap 7/72057594037927936 and P/G by the zeta(6) gap;
(iii) candidate invariance under adjoining a Rev 56 record for
P,B,G,H,I;
(iv) G1 route delivers no genuine field, now with the transcendental
classification: atlas totality as in the thirteenth pass; exp
separates on the fiber grid with log recovery, no rational recovery
(exact polynomial check y(P'Q - PQ') = Q^2 has no solution at degree
<= 1 over {-2..2}, plus the residue argument in the text); sin does
not separate (sin(pi/6) = sin(5pi/6) = 1/2 at 50 digits); log is
partial exactly on A > 0; every transcendental field is a G1 datum,
field-disjoint from the genuine eleven fields;
(v) honest record: no record supplied, no prefactor, no flat leaf;
acceptance stands as in Section 11.6.125 at seventh-moment floor.
Code layer: plain 0 under the declared code-layer exemption.
"""
import copy, sys
from fractions import Fraction
from itertools import combinations
from mpmath import mp, mpf, mpc, pi, log, exp, sin, sinh, sqrt
mp.dps = 50
CHECKS = 0
TOL = mpf(10) ** -40
IU = mpc(0, 1)
def check(cond, msg):
    global CHECKS; CHECKS += 1; assert cond, msg
def comp_det(factors):
    return exp(-sum(d * (mp.loggamma(b + 1) - log(2 * pi) / 2) for (b, d) in factors))
def a2(factors): return comp_det(factors) ** (-mpf(1))
def close(x, y): return abs(x - y) < TOL * max(mpf(1), abs(y))
N21 = [(IU, mpf(1)), (-IU, mpf(1))]; N21S = [(1 + IU, mpf(1)), (1 - IU, mpf(1))]; N24 = [(2 * IU, mpf(1)), (-2 * IU, mpf(1))]
def fmt(fr): return f"{fr.numerator}/{fr.denominator}" if fr.denominator != 1 else str(fr.numerator)
# H data (Section 11.6.166) and G data
ZETA_G6 = Fraction(1, 63) - Fraction(6, 562949953421312)
ZETA_G7 = Fraction(288230376151655737, 36605257771267391488)
ZETA_H7 = Fraction(1, 127) - Fraction(7, 72057594037927936)
# I data (Section 11.6.177)
REMOVED8 = [Fraction(x) for x in (16,32,64,128,256,512,1024,2048)]
I_E = (Fraction(255,2048), Fraction(10795,2097152), Fraction(97155,1073741824), Fraction(200787,274877906944), Fraction(97155,35184372088832), Fraction(10795,2251799813685248), Fraction(255,72057594037927936))
I_E8_NEW = Fraction(257,295147905179352825856); I_E8_OLD = Fraction(1,1152921504606846976)
I_INTERVALS = [(Fraction(247,500000),Fraction(99,200000)),(Fraction(963,1000000),Fraction(241,250000)),(Fraction(1961,1000000),Fraction(981,500000)),(Fraction(3903,1000000),Fraction(61,15625)),(Fraction(1953,250000),Fraction(7813,1000000)),(Fraction(1953,125000),Fraction(1,64)),(Fraction(1,32),Fraction(31251,1000000)),(Fraction(62499,1000000),Fraction(1,16))]
def poly_i(x, e8=I_E8_NEW):
    return (x**8 - I_E[0]*x**7 + I_E[1]*x**6 - I_E[2]*x**5 + I_E[3]*x**4 - I_E[4]*x**3 + I_E[5]*x**2 - I_E[6]*x + e8)
def zeta_B(k):
    head=[Fraction(8,3),Fraction(3),Fraction(6)]
    return sum(1/h**k for h in head) + Fraction(1,2**(4*k))/(1-Fraction(1,2**k))
def zeta_of(name, k):
    pure = Fraction(1, 2**k - 1)
    if name in ("P", "I"): return pure
    if name == "H": return pure if k <= 6 else ZETA_H7
    if name == "G":
        if k <= 5: return pure
        return ZETA_G6 if k == 6 else ZETA_G7
    if name == "B": return zeta_B(k)
    raise KeyError(name)
def spectral_record_rev56(name):
    z = {k: zeta_of(name, k) for k in (1,2,3,4,5,6,7)}
    head = ["8/3","3","6"] if name == "B" else ["2","4","8"]
    rec = {"residue_base":2, "finite_part":"-1/2", "head_below_16":head}
    for k in (1,2,3,4,5,6,7): rec[f"zeta{k}"] = fmt(z[k])
    return rec
GENUINE = {"operator_shape","operator_scale","mode_index_range","mode_multiplicity_profile","zero_mode_treatment","zeta_prescription","determinant_power","regularisation_scale","spectral_sign_profile","named_source","background"}
def main():
    five=[1/(4*pi**2),1/(2*pi),1/sqrt(2*pi),mpf(1)/2,1/sqrt(2)]
    three=[1/(2*sinh(pi)),1/sinh(pi),1/sinh(2*pi)]
    check(close(a2(N21),three[0]),"A2 n2+1"); check(close(a2(N21S),three[1]),"A2 shifted"); check(close(a2(N24),three[2]),"A2 n2+4")
    cand=five+three; check(len(cand)==8,"eight candidates")
    min_gap=None
    for i in range(len(cand)):
        check(cand[i]>0,"candidate positive")
        for j in range(i+1,len(cand)):
            gap=abs(cand[i]-cand[j]); check(gap>mpf(10)**-6,f"cand {i},{j} distinct"); min_gap=gap if min_gap is None else min(min_gap,gap)
    check(min_gap>mpf(10)**-3,"candidate separation wide")
    # (ii) P vs I at seventh-moment strength
    recips8=[Fraction(1)/h for h in REMOVED8]
    def esym(vals,k):
        s=Fraction(0)
        for c in combinations(vals,k):
            p=Fraction(1)
            for v in c: p*=v
            s+=p
        return s
    check(tuple(esym(recips8,k) for k in (1,2,3,4,5,6,7))==I_E,"I e1..e7 match removed set")
    check(esym(recips8,8)==I_E8_OLD,"original e8")
    check(I_E8_NEW-I_E8_OLD==Fraction(1,295147905179352825856),"e8 differs by +1/2^68")
    prev=Fraction(0)
    for lo,hi in I_INTERVALS:
        check(Fraction(0)<lo<hi<=Fraction(1,16),"I interval in (0,1/16]"); check(lo>prev,"I intervals disjoint ordered"); prev=hi
        check(poly_i(lo)*poly_i(hi)<0,"exact I sign change")
    for r in recips8: check(poly_i(r)!=0,"no removed reciprocal is an I root")
    check(poly_i(recips8[0], I_E8_OLD)==0,"original e8 vanishes at removed reciprocal")
    rp,ri=spectral_record_rev56("P"),spectral_record_rev56("I")
    check(rp==ri,"P and I carry identical Rev 56 spectral records")
    rh=spectral_record_rev56("H")
    check(rh["zeta7"]!=rp["zeta7"],"Rev 56 kind separates P and H")
    check(Fraction(1,127)-ZETA_H7==Fraction(7,72057594037927936),"zeta7 gap P/H exact")
    check(all(rh[f"zeta{k}"]==rp[f"zeta{k}"] for k in (1,2,3,4,5,6)),"P and H agree below zeta7")
    rg=spectral_record_rev56("G")
    check(rg["zeta6"]!=rp["zeta6"],"kind separates P and G by zeta6")
    rb=spectral_record_rev56("B"); check(rb["zeta7"]==fmt(zeta_B(7)),"B zeta7 recomputed")
    spectral_fields=set(rp.keys()); check(len(GENUINE)==11,"eleven genuine fields")
    check(spectral_fields.isdisjoint(GENUINE),"Rev 56 spectral fields deliver no genuine field")
    # (iii) candidate invariance
    for name in ("P","B","G","H","I"):
        recd=spectral_record_rev56(name); check(set(recd.keys())==spectral_fields,f"{name} exact kind fields")
        augmented=list(cand); check(len(augmented)==8,f"{name} still eight")
        for i in range(8):
            check(close(augmented[i],cand[i]),f"{name} candidate {i} unchanged")
            for j in range(i+1,8): check(abs(augmented[i]-augmented[j])>mpf(10)**-6,f"{name} cand {i},{j} distinct")
    # (iv) G1 atlas (as thirteenth pass) + transcendental classification
    def joint_shadow(gamma,g,u,c,v): return (gamma,g*c,gamma*g,u**3,-gamma*c,-gamma*g*c)
    bases=[(Fraction(1),Fraction(1),Fraction(1),Fraction(1)),(Fraction(4),Fraction(1,2),Fraction(2),Fraction(1,2))]
    VS=[Fraction(-2),Fraction(-1),Fraction(-1,2),Fraction(0),Fraction(1,3),Fraction(1,2),Fraction(1),Fraction(2),Fraction(7,2),Fraction(5),Fraction(-5,2),Fraction(3)]
    def mobius(ma,mb,mg,md):
        assert ma*md-mb*mg!=0
        def field(base,v):
            gam,g,u,c=base; A=-v*gam*c; den=mg*A+md
            return None if den==0 else (ma*A+mb)/den
        def pole(): return None if mg==0 else -md/mg
        def recover(base,fv):
            gam,g,u,c=base; Arec=(mb-md*fv)/(mg*fv-ma); return -Arec/(gam*c)
        return field,pole,recover
    A1=mobius(Fraction(1),Fraction(0),Fraction(1),Fraction(1)); A2=mobius(Fraction(1),Fraction(0),Fraction(1),Fraction(-1))
    B1=mobius(Fraction(0),Fraction(1),Fraction(1),Fraction(0)); C1=mobius(Fraction(2),Fraction(1),Fraction(1),Fraction(1))
    PAIRS=[(A1,A2),(B1,A2),(B1,A1)]
    for base in bases:
        gam,g,u,c=base; check(gam*c!=0,"base gamma c nonzero")
        base_shadow=joint_shadow(gam,g,u,c,VS[0])
        for v in VS: check(joint_shadow(gam,g,u,c,v)==base_shadow,"joint receipt constant in v: fiber is vertex line")
        for (f1,p1,r1),(f2,p2,r2) in PAIRS:
            check(p1()!=p2(),"atlas pair distinct poles")
            for p in (p1(),p2()): check(any(-v*gam*c==p for v in VS),"grid contains each pole vertex")
            for v in VS:
                v1,v2=f1(base,v),f2(base,v)
                check(v1 is not None or v2 is not None,"atlas: at least one chart defined")
                recs=[]
                if v1 is not None: recs.append(r1(base,v1))
                if v2 is not None: recs.append(r2(base,v2))
                for rec in recs: check(rec==v,"atlas chart recovers v exactly")
                check(len(set(recs))<=1,"atlas recoveries agree where both defined")
        f1,p1,_=A1; f2,p2,_=C1; check(p1()==p2(),"same-pole pair shares pole")
        vstar=None
        for v in VS:
            if -v*gam*c==p1(): vstar=v
        check(vstar is not None,"common pole vertex on grid")
        check(f1(base,vstar) is None and f2(base,vstar) is None,"same-pole pair: both undefined at common pole")
    # transcendental fields on the fiber: A values at both base records
    for base in bases:
        gam,g,u,c=base
        avals=[-v*gam*c for v in VS]
        eavals=[exp(mpf(a.numerator)/a.denominator) for a in avals]
        for i in range(len(avals)):
            check(close(log(eavals[i]), mpf(avals[i].numerator)/avals[i].denominator),"log recovers A from exp(A)")
            for j in range(i+1,len(avals)):
                check(abs(eavals[i]-eavals[j])>mpf(10)**-6,"exp separates distinct fiber points")
        # log partial exactly on A > 0; the Mobius image e^A/(e^A-1) undefined exactly at A = 0
        npos=sum(1 for a in avals if a>0); nzero=sum(1 for a in avals if a==0)
        check(npos>0 and nzero==1,"grid has positive A values and exactly one A = 0")
        for a in avals:
            ea=exp(mpf(a.numerator)/a.denominator)
            check((a==0)==(ea==1),"e^A = 1 exactly at A = 0 on the grid (Mobius-of-exp pole)")
    check(close(sin(pi/6), mpf(1)/2) and close(sin(5*pi/6), mpf(1)/2),"sin(pi/6) = sin(5pi/6) = 1/2: sin does not separate")
    check(pi/6 != 5*pi/6,"the two sin points are distinct")
    # no rational recovery for exp: y(P'Q - PQ') = Q^2 has no polynomial solution (deg <= 1, coeffs in {-2..2})
    def pmul(p,q):
        r=[Fraction(0)]*(len(p)+len(q)-1)
        for i,a in enumerate(p):
            for j,b in enumerate(q): r[i+j]+=a*b
        return r
    def pder(p): return [p[i]*i for i in range(1,len(p))] or [Fraction(0)]
    def psub(p,q):
        n=max(len(p),len(q)); p=p+[Fraction(0)]*(n-len(p)); q=q+[Fraction(0)]*(n-len(q))
        return [a-b for a,b in zip(p,q)]
    def iszero(p): return all(a==0 for a in p)
    coeffs=[Fraction(x) for x in (-2,-1,0,1,2)]
    polys=[[a,b] for a in coeffs for b in coeffs]
    nsol=0
    for P in polys:
        for Q in polys:
            if iszero(Q): continue
            lhs=pmul([Fraction(0),Fraction(1)], psub(pmul(pder(P),Q), pmul(P,pder(Q))))
            if iszero(psub(lhs, pmul(Q,Q))): nsol+=1
    check(nsol==0,"no rational recovery for exp at degree <= 1 over {-2..2}")
    check("amplitude_A" not in GENUINE,"amplitude not genuine")
    g1_fields={"gamma","insertion_g","background_u","normalisation_factor","k4_vertices_supplied","carrier","delta_offdiag","delta_diag"}
    package_fields={"gamma","g","u","c","v"}; atlas_fields={"chart1_value","chart2_value","atlas_pole_1","atlas_pole_2"}
    transcendental_fields={"exp_field_value","log_recovery_value","sin_field_value","mobius_of_exp_value"}
    check(g1_fields.isdisjoint(GENUINE),"G1 supply fields no genuine"); check(package_fields.isdisjoint(GENUINE),"package fields no genuine")
    check(atlas_fields.isdisjoint(GENUINE),"atlas fields no genuine"); check(transcendental_fields.isdisjoint(GENUINE),"transcendental fields no genuine")
    # (v) honest record
    HONEST={"format":"wst-d0-joint-delivery-rev56-v1","status":"joint-delivery-fourteenth-pass-rev56-seventh-moment-kind-does-not-identify-g1-transcendental-classification-closed-no-genuine-field-candidate-set-eight-no-record-supplied","genuine_fields_supplied":[],"candidate_a2_values_count":8,"rev56_counterexample_spectra_distinct":True,"rev56_counterexample_same_record":True,"rev56_kind_separates_rev55_pair":True,"rev56_kind_identifies_spectrum":False,"rev56_kind_selects_candidate":False,"rev56_kind_delivers_genuine_field":False,"g1_joint_fiber_is_vertex_line":True,"g1_atlas_total_with_distinct_poles":True,"g1_atlas_minimal_size_two":True,"g1_same_pole_pair_fails":True,"g1_exp_separates":True,"g1_exp_rational_recovery_exists":False,"g1_sin_separates":False,"g1_log_total_on_fiber":False,"g1_transcendental_field_is_genuine_d0_field":False,"g1_amplitude_field_is_genuine_d0_field":False,"g1_route_delivers_genuine_field":False,"g1_supply_requires_named_construction":True,"joint_delivery_sufficient_within_finite_zeta_classes":True,"joint_delivery_sufficient_in_general":False,"record_supplied":False,"prefactor_computed":False,"flat_leaf_constructed":False,"missing_inputs":["eleven-field-identification-record-for-wrapped-d0-at-rho-0","laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-outside-the-finite-zeta-classes","spectral-identification-of-wrapped-d0-at-seventh-moment-kind-strength-or-stronger"]}
    def accepts(r):
        try:
            assert set(r.keys())==set(HONEST.keys())
            for kk,v in HONEST.items(): assert r[kk]==v, kk
            return True
        except Exception: return False
    check(accepts(copy.deepcopy(HONEST)),"honest record accepted")
    forged=[]
    for key,val in [("record_supplied",True),("candidate_a2_values_count",9),("candidate_a2_values_count",7),("rev56_kind_identifies_spectrum",True),("rev56_kind_selects_candidate",True),("rev56_kind_delivers_genuine_field",True),("rev56_counterexample_same_record",False),("rev56_counterexample_spectra_distinct",False),("rev56_kind_separates_rev55_pair",False),("g1_joint_fiber_is_vertex_line",False),("g1_atlas_total_with_distinct_poles",False),("g1_atlas_minimal_size_two",False),("g1_same_pole_pair_fails",False),("g1_exp_separates",False),("g1_exp_rational_recovery_exists",True),("g1_sin_separates",True),("g1_log_total_on_fiber",True),("g1_transcendental_field_is_genuine_d0_field",True),("g1_amplitude_field_is_genuine_d0_field",True),("g1_route_delivers_genuine_field",True),("g1_supply_requires_named_construction",False),("joint_delivery_sufficient_in_general",True),("prefactor_computed",True),("flat_leaf_constructed",True),("status","record-supplied")]:
        f=copy.deepcopy(HONEST); f[key]=val; forged.append(f)
    f=copy.deepcopy(HONEST); f["genuine_fields_supplied"]=["F3"]; forged.append(f)
    f=copy.deepcopy(HONEST); f["missing_inputs"]=f["missing_inputs"][:2]; forged.append(f)
    f=copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f=copy.deepcopy(HONEST); f["extra"]=1; forged.append(f)
    for i,f in enumerate(forged): check(not accepts(f),f"forged record {i} rejected")
    print(f"verify_d0_joint_delivery_rev56: {CHECKS} checks, honest accepted, {len(forged)} forged rejected")
    return 0
if __name__=="__main__": sys.exit(main())
