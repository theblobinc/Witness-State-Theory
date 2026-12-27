#!/usr/bin/env python3
"""Reproduce finite local-obstruction and no-wheel certificates."""
import json, sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'src'))
from neural_codes import mask,word,faces,maximal,link,collapse_path,verify_collapse,interval_order,interval_order_valid,wheel_conditions_count

def require(condition,message):
    if not condition: raise ValueError(message)

def run():
    data=json.loads(Path(__file__).with_name('candidate.json').read_text())
    n=data['neurons']; code=[mask(w) for w in data['base']+data['extension']]
    require(n==6 and len(code)==11 and len(set(code))==11 and 0 in code,"input")
    delta=faces(code)
    require(set(map(word,maximal(delta)))=={'123','1246','145','356'},"maximal words")
    missing=sorted(delta-set(code)-{0})
    collapses={}
    for s in missing:
        k=link(delta,s); path=collapse_path(k)
        require(path is not None and verify_collapse(k,path),"noncollapsible link "+word(s))
        collapses[word(s)]=[[word(a),word(b)] for a,b in path]
    require(len(collapses)==17,"missing link count")
    counts=wheel_conditions_count(code,n)
    require(counts==dict(total=181884,nonface=132660,face=49224,face_empty_spoke=49224),"wheel counts")
    orders={}
    for t in sorted(delta-{0}):
        p=interval_order(code,t,n)
        require(p is not None and interval_order_valid(code,t,n,p),"no interval order "+word(t))
        orders[word(t)]=list(map(word,p))
    require(len(orders)==27,"nonempty faces")
    # Set identities in the separation proof and existence of chosen atoms.
    tr=lambda s:{c for c in code if c&mask(s)==mask(s)}
    require(tr('1')==tr('2')|tr('4'),"cover")
    require(tr('24')=={mask('1246')},"overlap")
    require(tr('36')==tr('56')=={mask('356')},"local equality")
    require(all(mask(s) in code for s in ('123','145','1246','356')),"atoms")
    return dict(schema="wst-neurology-N01-certificate/v1",scope="finite checks only; geometric separation and realization lemmas in PROOF.md",maximal=sorted(map(word,maximal(delta))),missing_nonempty_faces=len(collapses),collapse_paths=collapses,wheels=counts,nonempty_faces=len(orders),interval_orders=orders)
if __name__=='__main__':
    print(json.dumps(run(),indent=2,sort_keys=True))
