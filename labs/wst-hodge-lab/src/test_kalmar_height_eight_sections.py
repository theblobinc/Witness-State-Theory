import json,os,subprocess,tempfile,unittest
from pathlib import Path
from collections import Counter
from math import prod
from kalmar_height_four_sections import invariants,evaluate
from kalmar_height_eight_sections import denominators,check_hit,compile_engine,scan

ROOT=Path(__file__).resolve().parent.parent
DEFAULT=ROOT/"witnesses/kalmar-height-eight-sections.json"

def kind(D,p):
    if D[2]==0:return "double" if D[1]==0 else "split"
    n=sum(evaluate(D,t,p)==0 for t in range(p))
    return {0:"irreducible",1:"double",2:"split"}[n]

def call(exe,I,J,p,D,direct=False):
    r=subprocess.run([str(exe),*map(str,D)]+(["direct"] if direct else []),
                     input=" ".join(map(str,[p]+I+J))+"\n",text=True,capture_output=True,check=True)
    lines=r.stdout.splitlines();h=list(map(int,lines[0].split()))
    assert h[:3]==D and len(lines)==1+h[-1]
    hits=[]
    for ln in lines[1:]:
        a=list(map(int,ln.split()));A,B=a[:9],a[9:]
        check_hit(I,J,p,D,A,B);hits.append({"A":A,"B":B})
    return h[3:],hits

class HeightEightTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=json.loads(Path(os.environ.get("KALMAR_HEIGHT_EIGHT_RECEIPT",DEFAULT)).read_text())["rows"]
        cls.temp=tempfile.TemporaryDirectory()
        cls.exe=Path(os.environ.get("KALMAR_HEIGHT_EIGHT_ENGINE",Path(cls.temp.name)/"sieve"))
        if not cls.exe.exists():compile_engine(cls.exe)
    @classmethod
    def tearDownClass(cls):cls.temp.cleanup()
    def test_pole_types(self):
        for p in (7,11,13,17):
            self.assertEqual(len(denominators(p)),p*p+p+1)
            self.assertEqual(Counter(kind(D,p) for D in denominators(p)),{"double":p+1,"split":p*(p+1)//2,"irreducible":p*(p-1)//2})
    def test_receipt_accounting_and_hits(self):
        for r in self.rows:
            p=r["p"];I,J=invariants(tuple(r["primes"]),r["direction"]=="y_to_x",p)
            self.assertEqual([c["D"] for c in r["charts"]],denominators(p))
            squares={a*a%p for a in range(p)}
            ij=[(evaluate(I,t,p),evaluate(J,t,p)) for t in range(p)]+[(I[8],J[12])]
            for c in r["charts"]:
                D=c["D"];dv=[evaluate(D,t,p) for t in range(p)]+[D[2]]
                sizes=sorted(sum((d or a) and (a**3-27*i*a*pow(d,4,p)-27*j*pow(d,6,p))%p in squares for a in range(p)) for d,(i,j) in zip(dv,ij))
                expected=prod(sizes[:9])*(p if p==7 else 1)
                self.assertEqual(c["counts"][0],expected)
                if p==7:self.assertEqual(c["counts"][1],expected)
                self.assertEqual(len(c["hits"]),c["counts"][-1])
                for h in c["hits"]:check_hit(I,J,p,D,h["A"],h["B"])
                self.assertEqual(c["signed_sections"],sum(2 if any(h["B"]) else 1 for h in c["hits"]))
            self.assertEqual(r["height_eight_sections"],sum(c["signed_sections"] for c in r["charts"]))
    def test_direct_no_extension_filter_controls(self):
        controls=[]
        for typ in ("double","split","irreducible"):
            controls.append(min(((r,c) for r in self.rows if r["p"]==7 for c in r["charts"] if kind(c["D"],7)==typ),key=lambda z:z[1]["counts"][0]))
        controls.append(min(((r,c) for r in self.rows if r["p"]==11 for c in r["charts"]),key=lambda z:z[1]["counts"][0]))
        positives=[(r,c) for r in self.rows for c in r["charts"] if c["hits"]]
        self.assertEqual(len(positives),1)
        self.assertEqual(kind(positives[0][1]["D"],positives[0][0]["p"]),"irreducible")
        controls.extend(positives)
        for r,c in controls:
            p=r["p"];I,J=invariants(tuple(r["primes"]),r["direction"]=="y_to_x",p)
            standard,hits=call(self.exe,I,J,p,c["D"])
            self.assertEqual((standard,hits),(c["counts"],c["hits"]))
            direct,other=call(self.exe,I,J,p,c["D"],True)
            self.assertEqual(direct[:2],standard[:2]);self.assertEqual(direct[2],direct[1])
            self.assertEqual(other,hits)
    def test_known_square_control(self):
        # Deliberately singular synthetic polynomial identity, not a K3 claim.
        A=[0]*8+[1];B=[0]*12+[1];D=[1,0,0];I=[0]*9;J=[0]*13
        counts,hits=call(self.exe,I,J,7,D)
        self.assertIn({"A":A,"B":B},hits)
        self.assertEqual(call(self.exe,I,J,7,D,True)[1],hits)

if __name__=="__main__":unittest.main()
