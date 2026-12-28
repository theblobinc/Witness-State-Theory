"""Exhaustive rational height-six section sieve using one marked pole on P1."""
import argparse,json,subprocess,tempfile
from pathlib import Path
from math import comb,prod
from kalmar_height_four_sections import PAIRS,invariants,sieve,mul,root_square,evaluate

PRIMES=(7,11,13,17)

def change_chart(coeff,degree,p,pole):
    # x=a+1/t; multiply by t^degree to transport the homogeneous form.
    if pole=="infinity":return list(coeff)
    out=[0]*(degree+1)
    for i,c in enumerate(coeff):
        for k in range(i+1):
            out[degree-k]=(out[degree-k]+c*comb(i,k)*pow(pole,i-k,p))%p
    # Check the transformation on all nonzero t and at zero (old infinity).
    assert out[0]==coeff[degree]%p
    for t in range(1,p):
        assert evaluate(out,t,p)==pow(t,degree,p)*evaluate(coeff,(pole+pow(t,-1,p))%p,p)%p
    return out

def compile_engine(out):
    src=Path(__file__).with_suffix(".cpp")
    subprocess.run(["g++","-std=c++17","-O3",str(src),"-o",str(out)],check=True)

def scan_chart(exe,I,J,p,pole,check=False):
    A=change_chart(I,8,p,pole);B=change_chart(J,12,p,pole)
    data=" ".join(map(str,[p]+A+B))+"\n"
    def call(direct=False):
        r=subprocess.run([str(exe)]+(["direct"] if direct else []),input=data,capture_output=True,text=True,check=True)
        lines=r.stdout.splitlines();counts=list(map(int,lines[0].split()))
        assert len(counts)==4 and len(lines)==counts[3]+1
        hits=[]
        for line in lines[1:]:
            v=list(map(int,line.split()));assert len(v)==17
            U,V=v[:7],v[7:]
            assert U[-1] and V[-1] and all(0<=a<p for a in v)
            cube=mul(mul(U,U,p),U,p);IU=mul(A,U,p)
            rhs=[(cube[i]-27*(IU[i] if i<len(IU) else 0)-27*(B[i] if i<len(B) else 0))%p for i in range(19)]
            assert mul(V,V,p)==rhs and root_square(rhs,p)==V
            hits.append({"U":U,"V":V})
        assert len({tuple(h["U"]) for h in hits})==len(hits)
        return counts,hits
    counts,hits=call()
    squares={a*a%p for a in range(p)}
    allowed_sizes=sorted(sum((u**3-27*evaluate(A,t,p)*u-27*evaluate(B,t,p))%p in squares for u in range(p)) for t in range(p))
    assert counts[0]==prod(allowed_sizes[:7]) and counts[0]>=counts[1]>=counts[2]>=counts[3]
    if check:
        direct,other=call(True)
        assert direct[0]==p**7 and direct[2]==counts[2] and other==hits
    return {"pole":pole,"counts":counts,"hits":hits,"signed_sections":2*len(hits),"direct_crosscheck":check}

def scan(exe,pair,flip,p,check=False):
    inv=invariants(pair,flip,p)
    if inv is None:return None
    I,J=inv
    charts=[scan_chart(exe,I,J,p,pole,check=check and pole=="infinity") for pole in ["infinity",*range(p)]]
    h4=sieve(I,J,p)["section_count"]
    return {"primes":list(pair),"direction":"y_to_x" if flip else "x_to_y","p":p,
            "disc_degree":24,"disc_squarefree":True,"height_four_sections":h4,
            "height_six_sections":sum(c["signed_sections"] for c in charts),"charts":charts}

def run(exe):
    rows=[]
    for pair in PAIRS:
        for flip in (False,True):
            for p in PRIMES:
                row=scan(exe,pair,flip,p,check=p==7)
                if row is None:continue
                rows.append(row)
                print(pair,row["direction"],p,row["height_four_sections"],row["height_six_sections"],flush=True)
                if row["height_four_sections"]==row["height_six_sections"]==0:break
    return {"schema":"wst-hodge-kalmar-height-six-section-sieve/v1","scope":"prime-field sections with intersection one with zero; no geometric rank closure","rows":rows}

if __name__=="__main__":
    a=argparse.ArgumentParser();a.add_argument("--json-out",type=Path,required=True);args=a.parse_args()
    with tempfile.TemporaryDirectory() as t:
        exe=Path(t)/"sieve";compile_engine(exe)
        result=run(exe)
    args.json_out.write_text(json.dumps(result,sort_keys=True,separators=(",",":"))+"\n")
