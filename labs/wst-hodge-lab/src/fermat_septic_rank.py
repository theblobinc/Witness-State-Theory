"""Degree-seven linear cycles: arithmetic rank at the only degree prime."""
from pathlib import Path
import json,subprocess,tempfile,hashlib
import numpy as np
from fermat_degree_scan import hodge,linear_support,plane_rows

def minor(exe,m):
    a=np.ascontiguousarray(m%7,dtype=np.uint8)
    result=subprocess.check_output([str(exe)],input=f'{a.shape[0]} {a.shape[1]}\n'.encode()+a.tobytes()).decode().splitlines()
    rank,det=map(int,result[0].split());rows=list(map(int,result[1].split()));cols=list(map(int,result[2].split()))
    if len(rows)!=rank or len(cols)!=rank or len(set(rows))!=rank or len(set(cols))!=rank or not 1<=det<=6:raise ValueError('receipt')
    return {'rank':rank,'ordered_minor_det':det,'rows':rows,'columns':cols,'matrix_mod7_sha256':hashlib.sha256(a.tobytes()).hexdigest()}
def run():
    H=set(hodge(7)); L=linear_support(7)
    if H!=L or len(H)!=1860:raise ValueError('character census')
    a,descs=plane_rows(7)
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'rank'
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('fermat_septic_rank.cpp')),'-o',str(exe)],check=True)
        r=minor(exe,a);m=minor(exe,a[np.ix_(r['rows'],r['columns'])])
    if r['rank']!=len(H) or (m['rank'],m['ordered_minor_det'])!=(r['rank'],r['ordered_minor_det']):raise ValueError('minor replay')
    return {'schema':'wst-hodge-septic-rank/v1','degree':7,'rational_primitive_rank':len(H),'linear_character_rank':len(L),'matrix_shape':list(a.shape),'result':r,'minor_replayed':True,'scope':'Plane period model over F7. Classical integral Pham and linear-plane comparison, and away-from-7 Fourier argument, required for geometric conclusion.'}
if __name__=='__main__':
    import sys
    r=run();Path(sys.argv[1]).write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
    print(r['matrix_shape'],r['result']['rank'],r['result']['ordered_minor_det'])
