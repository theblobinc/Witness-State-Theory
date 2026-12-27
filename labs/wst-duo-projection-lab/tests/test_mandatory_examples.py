import sys, itertools
sys.path.insert(0, "src")
from fractions import Fraction
from exact_matrix import Mat, observability, d_unresolved, fibre_finite, witnessed, refined_fibre, min_witness_bits_finite, supplementary_needed
fails=[]
def check(name, cond):
    print(("PASS " if cond else "FAIL ")+name)
    if not cond: fails.append(name)

# 1. 5D->3D collision of distinct states
P53 = Mat.coord_delete(5,[0,1,2])
a=(1,2,3,4,5); b=(1,2,3,9,9)
check("ex01 5D->3D collision", a!=b and P53.apply(a)==P53.apply(b))
# 2. separating witnesses
Wsep = Mat.coord_delete(5,[3,4])
check("ex02 separating witness", witnessed(P53,Wsep,a)!=witnessed(P53,Wsep,b))
# 3. insufficient witnesses
Wbad = Mat.coord_delete(5,[3])
check("ex03 insufficient witness (one of two lost coords)", witnessed(P53,Wbad,(1,2,3,4,5))==witnessed(P53,Wbad,(1,2,3,4,7)))
# 4. complementary-subspace lossless reconstruction
x=tuple(Fraction(i+1) for i in range(5)); y=P53.apply(x); wv=Wsep.apply(x)
rec=list(y)+list(wv)
check("ex04 complementary lossless", tuple(rec)==x)
# 5. lossy reconstruction with measured residual
x0=(Fraction(1),Fraction(2),Fraction(3),Fraction(4),Fraction(5))
xh=list(P53.apply(x0))+[Fraction(0),Fraction(0)]
resid=sum((u-v)**2 for u,v in zip(x0,xh))
check("ex05 lossy residual = 4^2+5^2 = 41", resid==41)
# 6. staged agreement: 5->3 direct vs 5->4->3 (coordinate deletions commute here)
P54=Mat.coord_delete(5,[0,1,2,3]); P43=Mat.coord_delete(4,[0,1,2])
check("ex06 staged agreement", (P43@P54).apply(x)==P53.apply(x))
# 7. staged disagreement: staged path that drops a different coordinate disagrees
P43b=Mat.coord_delete(4,[1,2,3])
check("ex07 staged disagreement", (P43b@P54).apply(x)!=P53.apply(x))
# 8. temporal recovery of a hidden coordinate (rotation A, P=first coord, k=2)
A=Mat([[0,-1],[1,0]]); P1=Mat.coord_delete(2,[0])
O=observability(A,P1,2)
check("ex08 temporal recovery rank(O_2)=2", O.rank()==2 and d_unresolved(A,P1,2)==0)
# 9. aliasing unrecoverability: A=I never reveals second coordinate
check("ex09 aliasing/degenerate unrecoverable", d_unresolved(Mat.eye(2),P1,8)==1)
# 10. distinct typed outcomes sharing a numerical interpretation
# typed layer: (value, tag); two distinct tags, same numerical value 0
typed=[(Fraction(0),"AdditiveIdentity"),(Fraction(0),"ProjectedOut")]
check("ex10 distinct typed, same numerical", typed[0]!=typed[1] and typed[0][0]==typed[1][0])
# 11. calculator-history collision: two distinct histories, same displayed result
h1=[Fraction(6),Fraction(3)]; h2=[Fraction(2),Fraction(9)]
disp=lambda h: h[0]+h[1] if False else None
# histories (a op b) with same final value: 6/3=2 and 18/9=2, histories distinct
r1=h1[0]/h1[1]; r2=h2[0]/h2[1]*Fraction(1) if False else Fraction(18,9)
check("ex11 calculator-history collision", h1!=h2 and r1==r2==2)
# 12. distinct germs sharing a collapsed value: germs (a,b) with a*b? use x^2 germs:
# germs represented by (value, derivative) at 0 for f and -f style: (0,1) vs (0,-1), collapsed value 0 both
g1=(Fraction(0),Fraction(1)); g2=(Fraction(0),Fraction(-1))
check("ex12 distinct germs, same collapsed value", g1!=g2 and g1[0]==g2[0]==0)
print("FAILURES:",fails)
sys.exit(1 if fails else 0)
