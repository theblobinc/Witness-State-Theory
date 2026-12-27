import time, gzip, json, os
from fractions import Fraction
from collections import Counter
def v2(n):
    return (n & -n).bit_length()-1
def traj(r,steps):
    n=r; ws=[]
    for _ in range(steps):
        a=v2(3*n+1); ws.append(a); n=(3*n+1)//(2**a)
    return ws
t0=time.time()
assert 2**39 < 3**25 < 2**40
assert 2**41 < 3**26 < 2**42
assert 2**42 < 3**27 < 2**43
assert 2**44 < 3**28 < 2**45
P21=3**21; P22=3**22; P23=3**23; P24=3**24; P25=3**25; P26=3**26; P27=3**27; P28=3**28
DEN26=2**42-P26; DEN27=2**43-P27; DEN28=2**45-P28
inv={}
def get_inv(base,mod):
    key=(base,mod)
    v=inv.get(key)
    if v is None:
        v=pow(base,-1,mod); inv[key]=v
    return v
CKPT="ef28.checkpoint.json"
cnt22=0; cnt23=0; cnt24=0; cnt25=0; acnt23=Counter(); acnt24=Counter(); acnt25=Counter()
ana_bad=0; fwd_checked=0; maxb26_num=0; minres26=None
cnt26=0; acnt26=Counter(); maxb27_num=0; minres27=None
cnt27=0; acnt27=Counter(); maxb28_num=0; minres28=None
np=0; resume_np=0
if os.path.exists(CKPT):
    ck=json.load(open(CKPT))
    resume_np=ck["np"]; np=ck["np"]; cnt22=ck["cnt22"]; cnt23=ck["cnt23"]; cnt24=ck["cnt24"]; cnt25=ck["cnt25"]
    acnt23=Counter({int(k):v for k,v in ck["acnt23"].items()}); acnt24=Counter({int(k):v for k,v in ck["acnt24"].items()}); acnt25=Counter({int(k):v for k,v in ck["acnt25"].items()})
    ana_bad=ck["ana_bad"]; fwd_checked=ck["fwd_checked"]; maxb26_num=ck["maxb26_num"]; minres26=ck["minres26"]
    cnt26=ck["cnt26"]; acnt26=Counter({int(k):v for k,v in ck["acnt26"].items()}); maxb27_num=ck["maxb27_num"]; minres27=ck["minres27"]
    cnt27=ck.get("cnt27",0); acnt27=Counter({int(k):v for k,v in ck.get("acnt27",{}).items()}); maxb28_num=ck.get("maxb28_num",0); minres28=ck.get("minres28")
    print("RESUMED from checkpoint np",np,"cnt25",cnt25,flush=True)
def save_ckpt():
    ck={"np":np,"cnt22":cnt22,"cnt23":cnt23,"cnt24":cnt24,"cnt25":cnt25,
        "acnt23":dict(acnt23),"acnt24":dict(acnt24),"acnt25":dict(acnt25),
        "ana_bad":ana_bad,"fwd_checked":fwd_checked,"maxb26_num":maxb26_num,"minres26":minres26,
        "cnt26":cnt26,"acnt26":dict(acnt26),"maxb27_num":maxb27_num,"minres27":minres27,
        "cnt27":cnt27,"acnt27":dict(acnt27),"maxb28_num":maxb28_num,"minres28":minres28}
    with open(CKPT+".tmp","w") as f: json.dump(ck,f)
    os.replace(CKPT+".tmp",CKPT)
seen=0
for line in gzip.open("../staging254/tables254.txt.gz","rt"):
    seen+=1
    if seen<=resume_np: continue
    head,rest=line.split(": A21=")
    A21=int(rest.split(",")[0]); S22=int(rest.split("S22=")[1].split(",")[0]); need22=int(rest.split("need=")[1].split(",")[0])
    S21=(S22-2**A21)//3
    assert 3*S21+2**A21==S22
    D21=2**A21; M21=2*D21
    r21=((D21-S21)*get_inv(P21,M21))%M21
    num21=P21*r21+S21
    assert num21%D21==0
    n21=num21//D21
    m0=3*n21+1; step_m=2*P22
    np+=1
    for a22 in range(1,need22):
        mod=2**a22
        t_=((2**(a22-1) - (m0//2)) * get_inv(P22,mod))%mod
        m=m0+t_*step_m
        if v2(m)!=a22: ana_bad+=1; continue
        r22=r21+t_*M21; n22=m>>a22; A22=A21+a22
        cnt22+=1
        S23=3*S22+2**A22
        need23=37-A22
        m0_23=3*n22+1; step_m23=2*P23
        for a23 in range(1,need23):
            mod23a=2**a23
            t23=((2**(a23-1) - (m0_23//2)) * get_inv(P23,mod23a))%mod23a
            m23=m0_23+t23*step_m23
            if v2(m23)!=a23: ana_bad+=1; continue
            r23=r22+t23*2**(A22+1); n23=m23>>a23; A23=A22+a23
            cnt23+=1; acnt23[A23]+=1
            S24=3*S23+2**A23
            need24=39-A23
            m0_24=3*n23+1; step_m24=2*P24
            for a24 in range(1,need24):
                mod24a=2**a24
                t24=((2**(a24-1) - (m0_24//2)) * get_inv(P24,mod24a))%mod24a
                m24=m0_24+t24*step_m24
                if v2(m24)!=a24: ana_bad+=1; continue
                r24=r23+t24*2**(A23+1); n24=m24>>a24; A24=A23+a24
                cnt24+=1; acnt24[A24]+=1
                S25=3*S24+2**A24
                need25=40-A24
                m0_25=3*n24+1; step_m25=2*P25
                for a25 in range(1,need25):
                    mod25a=2**a25
                    t25=((2**(a25-1) - (m0_25//2)) * get_inv(P25,mod25a))%mod25a
                    m25=m0_25+t25*step_m25
                    if v2(m25)!=a25: ana_bad+=1; continue
                    r25=r24+t25*2**(A24+1); n25=m25>>a25; A25=A24+a25
                    cnt25+=1; acnt25[A25]+=1
                    if cnt25%1000000==1:
                        w25chk=tuple(int(x) for x in head.split(","))+(a22,a23,a24,a25)
                        if tuple(traj(r25,25))!=w25chk: ana_bad+=1
                        fwd_checked+=1
                    S26=3*S25+2**A25
                    need26=42-A25
                    assert need26>=1
                    mod26=2**(need26-1)
                    s0=((-((3*n25+1)//2)) * get_inv(P26,mod26))%mod26
                    rdesc=r25+s0*2**(A25+1)
                    n25d=n25+2*P25*s0
                    md=3*n25d+1; a26=v2(md)
                    if not (a26>=need26 and (md>>a26)<rdesc): ana_bad+=1
                    if S26>maxb26_num: maxb26_num=S26
                    if minres26 is None or rdesc<minres26: minres26=rdesc
                    m0_26=3*n25+1; step_m26=2*P26
                    for a26 in range(1,need26):
                        mod26a=2**a26
                        t26=((2**(a26-1) - (m0_26//2)) * get_inv(P26,mod26a))%mod26a
                        m26=m0_26+t26*step_m26
                        if v2(m26)!=a26: ana_bad+=1; continue
                        r26=r25+t26*2**(A25+1); n26=m26>>a26; A26=A25+a26
                        cnt26+=1; acnt26[A26]+=1
                        if cnt26%1000000==1:
                            w26chk=tuple(int(x) for x in head.split(","))+(a22,a23,a24,a25,a26)
                            if tuple(traj(r26,26))!=w26chk: ana_bad+=1
                            fwd_checked+=1
                        S27=3*S26+2**A26
                        need27=43-A26
                        assert need27>=1
                        mod27=2**(need27-1)
                        s0_27=((-((3*n26+1)//2)) * get_inv(P27,mod27))%mod27
                        rdesc27=r26+s0_27*2**(A26+1)
                        n26d=n26+2*P26*s0_27
                        md27=3*n26d+1; a27=v2(md27)
                        if not (a27>=need27 and (md27>>a27)<rdesc27): ana_bad+=1
                        if S27>maxb27_num: maxb27_num=S27
                        if minres27 is None or rdesc27<minres27: minres27=rdesc27
                        m0_27=3*n26+1; step_m27=2*P27
                        for a27 in range(1,need27):
                            mod27a=2**a27
                            t27=((2**(a27-1) - (m0_27//2)) * get_inv(P27,mod27a))%mod27a
                            m27=m0_27+t27*step_m27
                            if v2(m27)!=a27: ana_bad+=1; continue
                            r27=r26+t27*2**(A26+1); n27=m27>>a27; A27=A26+a27
                            cnt27+=1; acnt27[A27]+=1
                            if cnt27%1000000==1:
                                w27chk=tuple(int(x) for x in head.split(","))+(a22,a23,a24,a25,a26,a27)
                                if tuple(traj(r27,27))!=w27chk: ana_bad+=1
                                fwd_checked+=1
                            S28=3*S27+2**A27
                            need28=45-A27
                            assert need28>=1
                            mod28=2**(need28-1)
                            s0_28=((-((3*n27+1)//2)) * get_inv(P28,mod28))%mod28
                            rdesc28=r27+s0_28*2**(A27+1)
                            n27d=n27+2*P27*s0_28
                            md28=3*n27d+1; a28=v2(md28)
                            if not (a28>=need28 and (md28>>a28)<rdesc28): ana_bad+=1
                            if S28>maxb28_num: maxb28_num=S28
                            if minres28 is None or rdesc28<minres28: minres28=rdesc28
    if np%250000==0:
        print("parents",np,"cnt25",cnt25,"t",round(time.time()-t0,1),flush=True)
        save_ckpt()
print("w21 parents:",np); assert np==32825181, np
print("surv22 words:",cnt22,"expected 72310081"); assert cnt22==72310081, cnt22
print("surv23 words:",cnt23,"expected 212217937"); assert cnt23==212217937, cnt23
exp_acnt23={23:1, 24:21, 25:230, 26:1743, 27:10251, 28:49738, 29:206375, 30:749775, 31:2420136, 32:6969799, 33:17704806, 34:39484900, 35:72310081, 36:72310081}
print("acnt23 match note255:",dict(acnt23)==exp_acnt23); assert dict(acnt23)==exp_acnt23
print("surv24 words:",cnt24,"expected 675263712"); assert cnt24==675263712, cnt24
exp_acnt24={24:1, 25:22, 26:252, 27:1995, 28:12246, 29:61984, 30:268359, 31:1018134, 32:3438270, 33:10408069, 34:28112875, 35:67597775, 36:139907856, 37:212217937, 38:212217937}
print("acnt24 match note256:",dict(acnt24)==exp_acnt24); assert dict(acnt24)==exp_acnt24
print("surv25 words:",cnt25,"expected 1565191546 (ef257)"); assert cnt25==1565191546, cnt25
exp_acnt25={25: 1, 26: 23, 27: 275, 28: 2270, 29: 14516, 30: 76500, 31: 344859, 32: 1362993, 33: 4801263, 34: 15209332, 35: 43322207, 36: 110919982, 37: 250827838, 38: 463045775, 39: 675263712}
print("acnt25 match ef257:",dict(acnt25)==exp_acnt25); assert dict(acnt25)==exp_acnt25
dens25=sum(Fraction(c,2**A) for A,c in acnt25.items())
print("surv25 density:",dens25,"== 2650960395/274877906944:",dens25==Fraction(2650960395,274877906944))
assert dens25==Fraction(2650960395,274877906944)
print("analytic scan: ana_bad",ana_bad,"fwd_checked",fwd_checked); assert ana_bad==0
surv26cnt=0; surv26acnt=Counter()
for A,c in acnt25.items():
    need26=42-A
    surv26cnt+=c*(need26-1)
    for a in range(1,need26):
        surv26acnt[A+a]+=c
surv26dens=sum(Fraction(c,2**A) for A,c in surv26acnt.items())
sub=dens25-Fraction(cnt25,2**41)
print("surv26 words:",surv26cnt)
print("surv26 density (word sum):",surv26dens)
print("surv26 density (subtraction):",sub,"match:",sub==surv26dens)
assert sub==surv26dens
maxb=Fraction(maxb26_num,DEN26)
print("max threshold bound S26/(2^42-3^26) =",float(maxb))
print("min descending residue:",minres26,"bound<minres:",maxb<minres26)
assert maxb<minres26
print("surv26acnt:",dict(sorted(surv26acnt.items())))
print("surv26 counted words:",cnt26,"expected 4719149621"); assert cnt26==4719149621, cnt26
print("acnt26 match surv26acnt:",dict(acnt26)==dict(surv26acnt)); assert dict(acnt26)==dict(surv26acnt)
surv27cnt=0; surv27acnt=Counter()
for A,c in surv26acnt.items():
    need27=43-A
    surv27cnt+=c*(need27-1)
    for a in range(1,need27):
        surv27acnt[A+a]+=c
surv27dens=sum(Fraction(c,2**A) for A,c in surv27acnt.items())
sub27=surv26dens-Fraction(cnt26,2**42)
print("surv27 words:",surv27cnt)
print("surv27 density (word sum):",surv27dens)
print("surv27 density (subtraction):",sub27,"match:",sub27==surv27dens)
assert sub27==surv27dens
maxb27=Fraction(maxb27_num,DEN27)
print("max threshold bound S27/(2^43-3^27) =",float(maxb27))
print("min descending residue step27:",minres27,"bound<minres:",maxb27<minres27)
assert maxb27<minres27
print("surv27acnt:",dict(sorted(surv27acnt.items())))
print("surv27 counted words:",cnt27,"expected 10571338526"); assert cnt27==10571338526, cnt27
print("acnt27 match surv27acnt:",dict(acnt27)==dict(surv27acnt)); assert dict(acnt27)==dict(surv27acnt)
surv28cnt=0; surv28acnt=Counter()
for A,c in surv27acnt.items():
    need28=45-A
    surv28cnt+=c*(need28-1)
    for a in range(1,need28):
        surv28acnt[A+a]+=c
surv28dens=sum(Fraction(c,2**A) for A,c in surv28acnt.items())
sub28=surv27dens-Fraction(cnt27,2**43)
print("surv28 words:",surv28cnt)
print("surv28 density (word sum):",surv28dens)
print("surv28 density (subtraction):",sub28,"match:",sub28==surv28dens)
assert sub28==surv28dens
maxb28=Fraction(maxb28_num,DEN28)
print("max threshold bound S28/(2^45-3^28) =",float(maxb28))
print("min descending residue step28:",minres28,"bound<minres:",maxb28<minres28)
assert maxb28<minres28
print("surv28acnt:",dict(sorted(surv28acnt.items())))
print("done t",round(time.time()-t0,1))
