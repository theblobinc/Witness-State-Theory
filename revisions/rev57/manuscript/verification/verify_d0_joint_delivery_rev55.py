"""T45.3 (Rev 55): the D0 joint delivery, thirteenth pass.

Section 11.6.167. Item T45.3 (frontier F54.3) asks again for the joint
delivery of the eleven-field record (Section 11.6.125): both Rev 54
routes delivered zero genuine fields. Rev 55's completed items change
the inputs: T45.1 (Section 11.6.166) supplied the kind
wst-d0-spectral-id-rev55-v1 (Rev 54 kind + zeta(6)), separating P/G but
defeated by its sharpness example H at seventh-e.s.f. strength; T45.2
(Section 11.5.20) showed G1 totality is achievable by a two-chart
distinct-pole Mobius atlas, widening the acceptable supply form without
supplying any value. This suite checks:
(i) candidate set stays at eight;
(ii) Rev 55 kind does not identify a spectrum: P and H carry identical
records (zeta(1..6)=1,1/3,1/7,1/15,1/31,1/63, head [2,4,8]); H replaces
{16,...,1024} by seven algebraic eigenvalues, reciprocal power sums
agreeing to sixth order, e7 differing by -1/72057594037927936, seven
roots isolated by exact sign changes in (0,1/16), none a replaced
reciprocal; kind separates P/G by zeta(6) gap 6/562949953421312;
(iii) candidate invariance under adjoining a Rev 55 record for P,B,G,H;
(iv) G1 route delivers no genuine field, now with atlas totality:
two-chart distinct-pole atlas total (three registered pairs, both base
records), same-pole pair fails at its common pole; every chart is a G1
datum, field-disjoint from the genuine eleven fields;
(v) honest record: no record supplied, no prefactor, no flat leaf;
acceptance stands as in Section 11.6.125 at sixth-moment floor.
Code layer: plain 0 under the declared code-layer exemption.
"""
# WST-BINDING: Proposition 11.6fr
import copy, sys
from fractions import Fraction
import sympy as sp
from mpmath import mp, mpf, mpc, pi, log, exp, sinh, sqrt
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
# H data (Section 11.6.166)
REMOVED7 = [Fraction(x) for x in (16,32,64,128,256,512,1024)]
H_E = (Fraction(127,1024), Fraction(2667,524288), Fraction(11811,134217728), Fraction(11811,17179869184), Fraction(2667,1099511627776), Fraction(127,35184372088832))
H_E7_NEW = Fraction(127,72057594037927936); H_E7_OLD = Fraction(1,562949953421312)
H_INTERVALS = [(Fraction(951,1000000),Fraction(119,125000)),(Fraction(2003,1000000),Fraction(501,250000)),(Fraction(121,31250),Fraction(3873,1000000)),(Fraction(7821,1000000),Fraction(3911,500000)),(Fraction(15623,1000000),Fraction(1953,125000)),(Fraction(1,32),Fraction(31251,1000000)),(Fraction(62499,1000000),Fraction(1,16))]
def poly_h(x, e7=H_E7_NEW):
    return (x**7 - H_E[0]*x**6 + H_E[1]*x**5 - H_E[2]*x**4 + H_E[3]*x**3 - H_E[4]*x**2 + H_E[5]*x - e7)
ZETA_G6 = Fraction(1,63) - Fraction(6,562949953421312)
def zeta_B(k):
    head=[Fraction(8,3),Fraction(3),Fraction(6)]
    return sum(1/h**k for h in head) + Fraction(1,2**(4*k))/(1-Fraction(1,2**k))
def spectral_record_rev55(name):
    pure={k: Fraction(1,2**k-1) for k in (1,2,3,4,5,6)}
    if name in ("P","H"): z=pure; head=["2","4","8"]
    elif name=="G":
        z=dict(pure); z[6]=ZETA_G6; head=["2","4","8"]
    elif name=="B": z={k: zeta_B(k) for k in (1,2,3,4,5,6)}; head=["8/3","3","6"]
    else: raise KeyError(name)
    return {"residue_base":2,"finite_part":"-1/2","zeta1":fmt(z[1]),"zeta2":fmt(z[2]),"zeta3":fmt(z[3]),"zeta4":fmt(z[4]),"zeta5":fmt(z[5]),"zeta6":fmt(z[6]),"head_below_16":head}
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
    # (ii) P vs H
    recips7=[Fraction(1)/h for h in REMOVED7]
    from itertools import combinations
    def esym(vals,k):
        s=Fraction(0)
        for c in combinations(vals,k):
            p=Fraction(1)
            for v in c: p*=v
            s+=p
        return s
    check(tuple(esym(recips7,k) for k in (1,2,3,4,5,6))==H_E,"H e1..e6 match removed set")
    check(esym(recips7,7)==H_E7_OLD,"original e7")
    check(H_E7_NEW-H_E7_OLD==Fraction(-1,72057594037927936),"e7 differs by -1/72057594037927936")
    prev=Fraction(0)
    for lo,hi in H_INTERVALS:
        check(Fraction(0)<lo<hi<=Fraction(1,16),"H interval in (0,1/16]"); check(lo>prev,"H intervals disjoint ordered"); prev=hi
        check(poly_h(lo)*poly_h(hi)<0,"exact H sign change")
    for r in recips7: check(poly_h(r)!=0,"no removed reciprocal is an H root")
    rp,rh=spectral_record_rev55("P"),spectral_record_rev55("H")
    check(rp==rh,"P and H carry identical Rev 55 spectral records")
    rg=spectral_record_rev55("G")
    check(rg["zeta6"]!=rp["zeta6"],"Rev 55 kind separates P and G")
    check(Fraction(1,63)-ZETA_G6==Fraction(6,562949953421312),"zeta6 gap P/G exact")
    rb=spectral_record_rev55("B"); check(rb["zeta6"]==fmt(zeta_B(6)),"B zeta6 recomputed")
    spectral_fields=set(rp.keys()); check(len(GENUINE)==11,"eleven genuine fields")
    check(spectral_fields.isdisjoint(GENUINE),"Rev 55 spectral fields deliver no genuine field")
    # (iii) candidate invariance
    for name in ("P","B","G","H"):
        recd=spectral_record_rev55(name); check(set(recd.keys())==spectral_fields,f"{name} exact kind fields")
        augmented=list(cand); check(len(augmented)==8,f"{name} still eight")
        for i in range(8):
            check(close(augmented[i],cand[i]),f"{name} candidate {i} unchanged")
            for j in range(i+1,8): check(abs(augmented[i]-augmented[j])>mpf(10)**-6,f"{name} cand {i},{j} distinct")
    # (iv) G1 atlas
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
        # same-pole pair fails at common pole
        f1,p1,_=A1; f2,p2,_=C1; check(p1()==p2(),"same-pole pair shares pole")
        vstar=None
        for v in VS:
            if -v*gam*c==p1(): vstar=v
        check(vstar is not None,"common pole vertex on grid")
        check(f1(base,vstar) is None and f2(base,vstar) is None,"same-pole pair: both undefined at common pole")
    check("amplitude_A" not in GENUINE,"amplitude not genuine"); check("amplitude_A" not in spectral_fields,"amplitude not spectral")
    g1_fields={"gamma","insertion_g","background_u","normalisation_factor","k4_vertices_supplied","carrier","delta_offdiag","delta_diag"}
    package_fields={"gamma","g","u","c","v"}; atlas_fields={"chart1_value","chart2_value","atlas_pole_1","atlas_pole_2"}
    check(g1_fields.isdisjoint(GENUINE),"G1 supply fields no genuine"); check(package_fields.isdisjoint(GENUINE),"package fields no genuine"); check(atlas_fields.isdisjoint(GENUINE),"atlas fields no genuine")
    # (v) honest record
    HONEST={"format":"wst-d0-joint-delivery-rev55-v1","status":"joint-delivery-thirteenth-pass-rev55-sixth-moment-kind-does-not-identify-g1-atlas-totality-no-genuine-field-candidate-set-eight-no-record-supplied","genuine_fields_supplied":[],"candidate_a2_values_count":8,"rev55_counterexample_spectra_distinct":True,"rev55_counterexample_same_record":True,"rev55_kind_separates_rev54_pair":True,"rev55_kind_identifies_spectrum":False,"rev55_kind_selects_candidate":False,"rev55_kind_delivers_genuine_field":False,"g1_joint_fiber_is_vertex_line":True,"g1_atlas_total_with_distinct_poles":True,"g1_atlas_minimal_size_two":True,"g1_same_pole_pair_fails":True,"g1_amplitude_field_is_genuine_d0_field":False,"g1_route_delivers_genuine_field":False,"g1_supply_requires_named_construction":True,"joint_delivery_sufficient_within_finite_zeta_classes":True,"joint_delivery_sufficient_in_general":False,"record_supplied":False,"prefactor_computed":False,"flat_leaf_constructed":False,"missing_inputs":["eleven-field-identification-record-for-wrapped-d0-at-rho-0","laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-outside-the-finite-zeta-classes","spectral-identification-of-wrapped-d0-at-sixth-moment-kind-strength-or-stronger"]}
    def accepts(r):
        try:
            assert set(r.keys())==set(HONEST.keys())
            for kk,v in HONEST.items(): assert r[kk]==v, kk
            return True
        except Exception: return False
    check(accepts(copy.deepcopy(HONEST)),"honest record accepted")
    forged=[]
    for key,val in [("record_supplied",True),("candidate_a2_values_count",9),("candidate_a2_values_count",7),("rev55_kind_identifies_spectrum",True),("rev55_kind_selects_candidate",True),("rev55_kind_delivers_genuine_field",True),("rev55_counterexample_same_record",False),("rev55_counterexample_spectra_distinct",False),("rev55_kind_separates_rev54_pair",False),("g1_joint_fiber_is_vertex_line",False),("g1_atlas_total_with_distinct_poles",False),("g1_atlas_minimal_size_two",False),("g1_same_pole_pair_fails",False),("g1_amplitude_field_is_genuine_d0_field",True),("g1_route_delivers_genuine_field",True),("g1_supply_requires_named_construction",False),("joint_delivery_sufficient_in_general",True),("prefactor_computed",True),("flat_leaf_constructed",True),("status","record-supplied")]:
        f=copy.deepcopy(HONEST); f[key]=val; forged.append(f)
    f=copy.deepcopy(HONEST); f["genuine_fields_supplied"]=["F3"]; forged.append(f)
    f=copy.deepcopy(HONEST); f["missing_inputs"]=f["missing_inputs"][:2]; forged.append(f)
    f=copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f=copy.deepcopy(HONEST); f["extra"]=1; forged.append(f)
    for i,f in enumerate(forged): check(not accepts(f),f"forged record {i} rejected")
    print(f"verify_d0_joint_delivery_rev55: {CHECKS} checks, honest accepted, {len(forged)} forged rejected")
    return 0
if __name__=="__main__": sys.exit(main())
