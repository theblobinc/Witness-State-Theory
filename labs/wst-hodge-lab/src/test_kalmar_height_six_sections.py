import unittest,json
from itertools import product
from pathlib import Path
import sympy as sp
from kalmar_height_four_sections import PAIRS,invariants,mul,evaluate,root_square
from kalmar_height_six_sections import change_chart

ROOT=Path(__file__).resolve().parent.parent
RECEIPT=ROOT/"witnesses/kalmar-height-six-sections.json"

class HeightSixTests(unittest.TestCase):
    def test_chart_change_exact_symbolic(self):
        t=sp.Symbol("t")
        for pair,flip,p in [((2,3),False,7),((2,3),True,13)]:
            I,J=invariants(pair,flip,p)
            for c,d in [(I,8),(J,12)]:
                for a in range(p):
                    exact=sp.Poly(sum(v*(a*t+1)**i*t**(d-i) for i,v in enumerate(c)),t,modulus=p)
                    self.assertEqual(change_chart(c,d,p,a),[int(exact.nth(i))%p for i in range(d+1)])
    def test_receipt_scope_and_hits(self):
        rows=json.loads(RECEIPT.read_text())["rows"]
        self.assertEqual(len(rows),22)
        self.assertEqual(sum(len(r["charts"]) for r in rows),270)
        self.assertEqual(sum(c["counts"][0] for r in rows for c in r["charts"]),65590789)
        self.assertEqual(sum(c["direct_crosscheck"] for r in rows for c in r["charts"]),5)
        self.assertEqual({(tuple(r["primes"]),r["direction"]) for r in rows if r["height_four_sections"]==r["height_six_sections"]==0},
                         {(pair,d) for pair in PAIRS for d in ("x_to_y","y_to_x")})
        positive=[]
        for r in rows:
            p=r["p"];I,J=invariants(tuple(r["primes"]),r["direction"]=="y_to_x",p)
            self.assertEqual([c["pole"] for c in r["charts"]],["infinity",*range(p)])
            self.assertEqual(sum(c["signed_sections"] for c in r["charts"]),r["height_six_sections"])
            for c in r["charts"]:
                A=change_chart(I,8,p,c["pole"]);B=change_chart(J,12,p,c["pole"])
                self.assertEqual(c["signed_sections"],2*len(c["hits"]))
                for h in c["hits"]:
                    U,V=h["U"],h["V"]
                    self.assertEqual((len(U),len(V)),(7,10));self.assertTrue(U[-1] and V[-1])
                    a=mul(mul(U,U,p),U,p);b=mul(A,U,p)
                    self.assertEqual(mul(V,V,p),[(a[i]-27*(b[i] if i<len(b) else 0)-27*(B[i] if i<len(B) else 0))%p for i in range(19)])
                    positive.append((tuple(r["primes"]),r["direction"],p,c["pole"]))
        self.assertEqual(len(positive),2)
        self.assertEqual({(pair,d,p) for pair,d,p,_ in positive},{((3,7),"x_to_y",11),((3,7),"y_to_x",11)})
    def test_independent_python_chart(self):
        p=7;I,J=invariants((2,3),False,p)
        squares={a*a%p for a in range(p)}
        basis=[]
        for i in range(p):
            b=[1];den=1
            for j in range(p):
                if i!=j:b=mul(b,[-j,1],p);den=den*(i-j)%p
            basis.append([v*pow(den,-1,p)%p for v in b])
        allowed=[[u for u in range(p) if (u**3-27*evaluate(I,t,p)*u-27*evaluate(J,t,p))%p in squares] for t in range(p)]
        hits=[];survivors=0;total=0
        for v in product(*allowed):
            total+=1
            lead=sum(v[i]*basis[i][6] for i in range(p))%p
            if not lead or lead not in squares:continue
            survivors+=1
            U=[sum(v[i]*basis[i][j] for i in range(p))%p for j in range(p)]
            cube=mul(mul(U,U,p),U,p);IU=mul(I,U,p)
            rhs=[(cube[i]-27*(IU[i] if i<len(IU) else 0)-27*(J[i] if i<len(J) else 0))%p for i in range(19)]
            V=root_square(rhs,p)
            if V is not None:hits.append({"U":U,"V":V})
        row=json.loads(RECEIPT.read_text())["rows"][0]["charts"][0]
        self.assertEqual(row["pole"],"infinity")
        self.assertEqual(row["counts"],[total,survivors,survivors,len(hits)])
        self.assertEqual(row["hits"],hits)

if __name__=="__main__":unittest.main()
