"""Certified modular obstruction to Q-defined low-degree splitting graphs.
The C++ enumeration is a finite-field computational certificate, not a
geometric Picard-rank bound. All projective coefficient pairs are included.
"""
import argparse,json,hashlib,subprocess
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
x=s.symbols('x')

def good_prime(row,p):
    for k in ('x_projection','y_projection'):
        a=s.Poly.from_list(row[k]['discriminant_coefficients_high_to_low'],x,modulus=p)
        if a.degree()!=24 or s.gcd(a,a.diff()).degree()!=0:return False
    return True

def run_one(exe,T,p,d):
    inp=f'{p} {d}\n'+'\n'.join(' '.join(str(v%p) for v in r) for r in T)+'\n'
    res=subprocess.run([str(exe)],input=inp,text=True,capture_output=True,check=True).stdout.splitlines()
    n,f,survivors,zero=map(int,res[0].split())
    assert n==(p**(2*d+2)-1)//(p-1)
    pairs=[list(map(int,r.split())) for r in res[1:]]
    assert len(pairs)==survivors and all(len(r)==2*d+2 for r in pairs)
    # Independently verify every surviving pair with the polynomial factorization.
    for r in pairs:
        A=sum(c*x**i for i,c in enumerate(r[:d+1]));B=sum(c*x**i for i,c in enumerate(r[d+1:]))
        F=s.Poly(sum(T[i][j]*x**i*A**j*B**(4-j) for i in range(5) for j in range(5)),x,modulus=p)
        assert F.is_zero or all(e%2==0 for _,e in s.factor_list(F)[1])
    return {'prime':p,'degree_bound':d,'projective_pairs':n,'character_filter_survivors':f,'exact_square_up_to_scalar_survivors':survivors,'identically_zero_survivors':zero,'surviving_pairs_low_to_high':pairs}

def run(exe,discriminants,max_degree):
    rows=[]
    for row in json.loads(discriminants.read_text())['rows']:
        p,q=row['primes'];T=table(p,q)
        primes=[l for l in s.primerange(3,50) if good_prime(row,l)]
        assert primes
        for flip in (False,True):
            tab=[list(v) for v in zip(*T)] if flip else T
            # A degree <=d graph in either projection; no inferred relation between the directions for d>1.
            checks=[];excluded=False
            for l in primes[:3]:
                r=run_one(exe,tab,l,max_degree);checks.append(r)
                print(p,q,'y->x' if flip else 'x->y',l,max_degree,r['projective_pairs'],r['exact_square_up_to_scalar_survivors'],flush=True)
                if r['exact_square_up_to_scalar_survivors']==0:excluded=True;break
            rows.append({'primes':[p,q],'direction':'y_to_x' if flip else 'x_to_y','checks':checks,'rational_graphs_degree_at_most_bound_excluded':excluded})
    return {'schema':'wst-kalmar-rational-graph-square-sieve/v1','degree_bound':max_degree,'rows':rows,'discriminant_input_sha256':hashlib.sha256(discriminants.read_bytes()).hexdigest(),
            'scope':'Q-defined graphs whose pullback quartic is zero or square up to scalar over Qbar. Projective coefficient reduction and exhaustive modular rejection; includes degenerate pairs in reduction. Not exclusion of graphs defined only over number fields, higher degree, or other divisors.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exe',type=Path,required=True);p.add_argument('--discriminants',type=Path,required=True);p.add_argument('--degree',type=int,default=2);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    a.json_out.write_text(json.dumps(run(a.exe,a.discriminants,a.degree),sort_keys=True,separators=(',',':'))+'\n')
