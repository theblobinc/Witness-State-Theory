"""Exact height-eight rational section sieve on Kalmár Jacobians."""
import argparse,json,subprocess,tempfile
from pathlib import Path
from kalmar_height_four_sections import PAIRS,invariants,mul,root_square,evaluate

def denominators(p):
    return [[1,0,0]]+[[a,1,0] for a in range(p)]+[[a,b,1] for b in range(p) for a in range(p)]

def check_hit(I,J,p,D,A,B):
    assert len(A)==9 and len(B)==13 and all(0<=v<p for v in A+B)
    assert all(evaluate(D,t,p)!=0 or evaluate(A,t,p)!=0 for t in range(p))
    assert D[2] or A[8]
    if D[2] and all(evaluate(D,t,p) for t in range(p)):
        r=A.copy()
        for k in range(8,1,-1):
            c=r[k]*pow(D[2],-1,p)%p
            for j in range(3):r[k-2+j]=(r[k-2+j]-c*D[j])%p
        assert r[0] or r[1]
    D2=mul(D,D,p);D4=mul(D2,D2,p);D6=mul(D4,D2,p)
    C=mul(mul(A,A,p),A,p);F=mul(mul(I,D4,p),A,p);G=mul(J,D6,p)
    rhs=[(C[i]-27*F[i]-27*G[i])%p for i in range(25)]
    assert mul(B,B,p)==rhs
    root=root_square(rhs,p);assert root is not None and B==root+[0]*(13-len(root))

def scan(exe,pair,flip,p,only=None):
    ij=invariants(pair,flip,p)
    if ij is None:return None
    I,J=ij
    r=subprocess.run([str(exe)]+([] if only is None else list(map(str,only))),input=" ".join(map(str,[p]+I+J))+"\n",text=True,capture_output=True,check=True)
    lines=iter(r.stdout.splitlines());charts=[]
    for D in denominators(p) if only is None else [only]:
        h=list(map(int,next(lines).split()));assert len(h)==8 and h[:3]==D
        count=h[3:];assert count[0]>=count[1]>=count[2]>=count[3]>=count[4]>=0
        hits=[]
        for _ in range(count[4]):
            v=list(map(int,next(lines).split()));assert len(v)==22
            A,B=v[:9],v[9:];check_hit(I,J,p,D,A,B);hits.append({"A":A,"B":B})
        assert len({tuple(h["A"]) for h in hits})==len(hits)
        charts.append({"D":D,"counts":count,"hits":hits,"signed_sections":sum(2 if any(h["B"]) else 1 for h in hits)})
    assert next(lines,None) is None
    return {"primes":list(pair),"direction":"y_to_x" if flip else "x_to_y","p":p,"disc_degree":24,"disc_squarefree":True,
            "height_eight_sections":sum(c["signed_sections"] for c in charts),"charts":charts}

def compile_engine(exe):
    subprocess.run(["g++","-std=c++17","-O3",str(Path(__file__).with_suffix(".cpp")),"-o",str(exe)],check=True)

def run(exe,limit,previous,out):
    # Start at the common good prime from the height-six certificate.
    old=json.loads(previous.read_text())["rows"]
    common={(tuple(r["primes"]),r["direction"]):r["p"] for r in old if r["height_four_sections"]==r["height_six_sections"]==0}
    rows=[]
    for pair in PAIRS:
        for flip in (False,True):
            d="y_to_x" if flip else "x_to_y";p0=common[pair,d]
            if p0>limit:continue
            for p in [p0]+[p for p in (7,11,13,17) if p<=limit and p!=p0]:
                row=scan(exe,pair,flip,p)
                if row is None:continue
                rows.append(row)
                print(pair,d,p,row["height_eight_sections"],flush=True)
                data={"schema":"wst-hodge-kalmar-height-eight-section-sieve/v1","prime_limit":limit,"rows":rows,
                      "scope":"exhaustive prime-field height-eight sections; no geometric rank closure"}
                tmp=out.with_suffix(".tmp");tmp.write_text(json.dumps(data,sort_keys=True,separators=(",",":"))+"\n");tmp.replace(out)
                if row["height_eight_sections"]==0:break

def replay(exe,receipt,out):
    raw=receipt.read_bytes();data=json.loads(raw)
    for old in data["rows"]:
        new=scan(exe,tuple(old["primes"]),old["direction"]=="y_to_x",old["p"])
        assert new==old,(old["primes"],old["direction"],old["p"])
        print(old["primes"],old["direction"],old["p"],"exact row replay",flush=True)
    out.write_bytes(raw)

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--json-out",type=Path,required=True);p.add_argument("--prime-limit",type=int,choices=(7,11,13,17),default=11)
    p.add_argument("--previous",type=Path,default=Path("witnesses/kalmar-height-six-sections.json"));p.add_argument("--exe",type=Path);p.add_argument("--replay-receipt",type=Path)
    a=p.parse_args()
    def execute(exe):
        if a.replay_receipt:replay(exe,a.replay_receipt,a.json_out)
        else:run(exe,a.prime_limit,a.previous,a.json_out)
    if a.exe:execute(a.exe)
    else:
        with tempfile.TemporaryDirectory() as t:
            exe=Path(t)/"sieve";compile_engine(exe);execute(exe)
