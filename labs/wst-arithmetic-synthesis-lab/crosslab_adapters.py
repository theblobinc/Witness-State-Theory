# SPDX-License-Identifier: MIT
"""Cross-domain WCAS experiments using existing lab APIs, never promoting claims."""
import sys,importlib.util,hashlib,json,itertools,random,types
from pathlib import Path
ROOT=Path(__file__).resolve().parent; MATH=ROOT.parent
C=MATH/'wst-collatz-lab';D=MATH/'wst-duo-projection-lab';Q=MATH/'wst-quantum-information'
MEM=MATH/'wst-memory-stack/vendor/xavi-memory/src/xavi_memory'
L=ROOT.parent.parent/'corpus'/'langlands-handbook'
CONTRACT=Path('/datastore2/xavi-wg/corpus/witness_contract/v1.6 - Draft 5.3.18')
SOURCES={
 'collatz-compose':[C/'src/collatz_witness.py',C/'src/realizability.py'],
 'duo-refinement':[D/'src/rref_gauss.py',D/'src/recursive_refinement.py',D/'results/step544_aut_h3_ced2_monsl3p7.json',D/'results/step545_aut_r31_ced1h3_monsl3p11.json'],
 'quantum-compose':[Q/'wsqit/functional_expression_graph.py',Q/'wsqit/functional_witness.py'],
 'memory-retrieval':[MEM/'wg_faiss_snapshot_builder_v1.py',MEM/'wg_faiss_v1.py',MATH/'wst-memory-stack/PIN.json'],
 'local-quotient':[L/'content/01-fields/02-local-fields/05-global-local.md',C/'src/collatz_witness.py'],
 'wst-witness':[Q/'wsqit/functional_witness.py',CONTRACT/'CANONICAL_CORPUS_v1_6_draft_5_3_18.json',CONTRACT/'duotronic_witness_contract_v1_6_draft_5_3_18.md']
}
def loadfile(name,p):
    if name in sys.modules:return sys.modules[name]
    spec=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(spec);sys.modules[name]=m;spec.loader.exec_module(m);return m
def cw():return loadfile('wcas_collatz_witness',C/'src/collatz_witness.py')
def rref():return loadfile('wcas_duo_rref',D/'src/rref_gauss.py').rref
def witness_modules():
    if str(Q) not in sys.path:sys.path.insert(0,str(Q))
    from wsqit.functional_witness import FunctionalWitness,t
    from wsqit import functional_expression_graph as graph
    return FunctionalWitness,t,graph

def affine(word):
    # Compose x -> (3*x+1)/2**a without assuming arbitrary starting values realize the word.
    A,B,K=1,0,0
    for a in word:
        A=3*A;B=3*B+(1<<K);K+=a
    return A,B,K
def compose(u,v):
    A,B,K=u;C,D,J=v
    return C*A,C*B+D*(1<<K),K+J

def collatz(case):
    engine=cw();rng=random.Random(case);seen={};hits=checks=0;examples=[]
    for _ in range(12):
        n=2*rng.randrange(1,8000)+1
        seq=[n];word=[]
        for j in range(40):
            n,a=engine.step(n);seq.append(n);word.append(a)
            if n==1:break
        for i in range(max(0,len(word)-3)):
            w=tuple(word[i:i+4]);x=seq[i];end=seq[i+4]
            u=affine(w[:2]);v=affine(w[2:]);z=compose(u,v)
            assert z==affine(w)
            A,B,K=z
            assert (A*x+B)%(1<<K)==0 and (A*x+B)//(1<<K)==end
            assert engine.closed_form_nk(x,w)==end
            # Existing step verifies the word guard, not just the endpoint equality.
            q=x
            for a in w:q,actual=engine.step(q);assert actual==a
            assert q==end
            if w in seen:
                assert seen[w]==z;hits+=1
            else:
                seen[w]=z
                if len(examples)<8:examples.append({'word':w,'affine':z,'start':x,'end':end})
            checks+=1
    return {'verified_windows':checks,'distinct_word_blocks':len(seen),'reused_blocks':hits,'examples':examples,'claim':'finite guarded affine composition and reuse; no avoidance or density claim'}

def duo(case):
    row=json.loads(SOURCES['duo-refinement'][2].read_text());col=json.loads(SOURCES['duo-refinement'][3].read_text())
    # Already measured signatures, not a new finite-field automorphism enumeration.
    features={n:tuple(d[f'{f}_{n}_p{p}'] for p in (2,3,5,7) for f in ('aut','mon','idx')) for n,d in [('h3',row),('r31',col)]}
    def bracket(n,i,j):
        if i==j:return [0,0,0]
        if i>j:return [-v for v in bracket(n,j,i)]
        if (i,j)==(0,1):return [0,0,1] if n=='h3' else [0,1,0]
        if (i,j)==(0,2) and n=='r31':return [0,0,1]
        return [0,0,0]
    # Change coordinates by an arbitrary nonzero diagonal / permutation, then
    # compute ranks over Q using existing exact RREF.
    rng=random.Random(case);perm=list(range(3));rng.shuffle(perm)
    scales=[rng.choice((-3,-2,-1,1,2,3)) for _ in range(3)]
    inv={v:i for i,v in enumerate(perm)}
    from fractions import Fraction
    def transform(n,i,j):
        out=bracket(n,perm[i],perm[j]);return [Fraction(scales[i]*scales[j]*out[perm[k]],scales[k]) for k in range(3)]
    centers={};derived={}
    for n in features:
        B=[transform(n,i,j) for i in range(3) for j in range(i+1,3)]
        M=[[transform(n,i,j)[k] for i in range(3)] for j in range(3) for k in range(3)]
        rr=rref();r=len(rr(M)[1]);b=len(rr(B)[1])
        def minor_rank(rows):
            # Independent exact nonzero-minor test for the small 3-column matrices.
            for k in range(min(len(rows),3),0,-1):
                for ri in itertools.combinations(range(len(rows)),k):
                    for ci in itertools.combinations(range(3),k):
                        det=sum((-1)**sum(perm[i]>perm[j] for i in range(k) for j in range(i+1,k))*__import__('math').prod(rows[ri[i]][ci[perm[i]]] for i in range(k)) for perm in itertools.permutations(range(k)))
                        if det:return k
            return 0
        assert r==minor_rank(M) and b==minor_rank(B)
        centers[n]=3-r;derived[n]=b
    assert centers=={'h3':1,'r31':0} and derived=={'h3':1,'r31':2}
    f=loadfile('wcas_duo_refinement',D/'src/recursive_refinement.py')
    part=f.refine_partition([list(features)],features);truth={'h3':'nilpotent','r31':'solvable-nonnilpotent'}
    before=f.bmin_of_partition(part,truth);after=f.bmin_of_partition(f.refine_partition(part,centers),truth)
    assert before==1 and after==0
    return {'observed_signature_collision':features['h3']==features['r31'],'center_dimension_Q':centers,'derived_dimension_Q':derived,'ambiguity_before_bits':before,'ambiguity_after_bits':after,'basis_permutation':perm,'basis_scales':scales,'claim':'two-object task-relative witness refinement over Q; recorded finite-field signatures only'}

def quantum(case):
    F,t,G=witness_modules()
    import sympy as s
    # Reuse exact rational functional DAG; include poles and cancellation.
    a=F((t+case+1)/(t if case%2 else t+1),0);b=F(t+case+2,0);c=F(-t+case+3,0)
    src=[('a',a),('b',b),('c',c)]
    old=[('u','mul',('a','b')),('v','mul',('a','c')),('z','add',('u','v'))]
    new=[('u','add',('b','c')),('z','mul',('a','u'))]
    o=G.record(src,old,['z']);n=G.record(src,new,['z'])
    assert G.verify(o) and G.verify(n)
    x=G.results(o)['z'];y=G.results(n)['z']
    assert s.cancel(x.expr-y.expr)==0 and x.zero_type()==y.zero_type()
    return {'before_ops':len(old),'after_ops':len(new),'exact_expression':str(x.expr),'zero_kind':x.zero_type().kind,'before_graph_sha256':hashlib.sha256(o).hexdigest(),'after_graph_sha256':hashlib.sha256(n).hexdigest(),'before_graph':json.loads(o),'after_graph':json.loads(n),'claim':'exact rational functional-germ distributivity only; no quantum physical claim'}

def memory(case):
    if str(MEM.parent) not in sys.path:sys.path.insert(0,str(MEM.parent))
    if 'xavi_memory' not in sys.modules:
        pkg=types.ModuleType('xavi_memory');pkg.__path__=[str(MEM)];sys.modules['xavi_memory']=pkg
    from xavi_memory.wg_faiss_snapshot_builder_v1 import project
    import math
    q=f'guarded arithmetic recurrence witness {case} exact composition'
    texts=[q,q+' register renaming','guarded recurrence exact witness composition negated',f'authority claimed without proof {case}']
    vecs=[list(project(x,256)) for x in texts]
    def cos(x,y):return sum(a*b for a,b in zip(x,y))/max(1e-12,math.sqrt(sum(a*a for a in x)*sum(b*b for b in y)))
    order=sorted(range(len(texts)),key=lambda i:(-cos(vecs[0],vecs[i]),i))
    assert order[0]==0 and all(len(v)==256 for v in vecs)
    ids=[hashlib.sha256(x.encode()).hexdigest() for x in texts]
    assert len(set(ids))==len(texts)
    return {'projection_dimension':256,'ranking':order,'text_ids':ids,'identity_exact_only':True,'claim':'retrieval smoke on synthetic cross-domain witness texts; ranking never establishes equivalence or authority'}

def local(case):
    engine=cw();rng=random.Random(case);checks=ambiguous=0;example=None
    for m in (8,9,12,16,27,32):
        for _ in range(24):
            x=2*rng.randrange(1,8000)+1;y,a=engine.step(x)
            u=(3*x+1)%m;v=pow(2,a,m)
            allowed=[z for z in range(m) if v*z%m==u]
            assert y%m in allowed
            if len(allowed)>1:
                ambiguous+=1
                if example is None:example={'modulus':m,'start':x,'valuation':a,'allowed':allowed,'actual':y%m}
            checks+=1
    return {'exact_transitions_simulated':checks,'nonunique_quotient_outputs':ambiguous,'counterexample_to_unique_inverse':example,'claim':'finite simulation of exact division through local quotients; not Collatz avoidance, not a Langlands theorem'}

def wst(case):
    F,t,G=witness_modules()
    import sympy as s
    q=case+1;a=F(t**q,0);b=F(t**(q+1),0)
    assert a.collapse()==b.collapse()==0 and a.zero_type().order!=b.zero_type().order
    descriptor=json.loads(SOURCES['wst-witness'][1].read_text())
    assert descriptor['authority_default']=='disabled' and descriptor['production_eligible'] is False
    return {'same_collapsed_value':str(a.collapse()),'distinct_orders':[str(a.zero_type().order),str(b.zero_type().order)],'distinct_germs':[str(a.expr),str(b.expr)],'authority_default':descriptor['authority_default'],'production_eligible':False,'claim':'finite witness-blindness counterexample for collapse; no manuscript-wide or contract-conformance claim'}

ADAPTERS={'collatz-compose':collatz,'duo-refinement':duo,'quantum-compose':quantum,'memory-retrieval':memory,'local-quotient':local,'wst-witness':wst}

# WST Hodge lab v2: source-bound finite evidence, no theorem or production authority.
_HODGE=MATH/'wst-hodge-lab'
def _hodge_measurement(case):
    import sys
    p=str(_HODGE/'src')
    if p not in sys.path: sys.path.insert(0,p)
    from wcas_hodge import measurement
    return measurement(case)
SOURCES['hodge-research']=[_HODGE/'src'/n for n in ('cycle_certificates.py','characters.py','frontier.py','wcas_hodge.py')]+[MATH/'wst-memory-stack/PIN.json',_HODGE/'docs/replication-v2.md']+sorted(MEM.glob('wg_faiss*.py'))+sorted(MEM.glob('faiss_*.py'))
ADAPTERS['hodge-research']=_hodge_measurement

# WCAS Hodge geometry v2: apolarity/syzygy/determinantal/pairing workloads.
def _hodge_geometry_measurement(case):
    import sys
    p=str(_HODGE/'src')
    if p not in sys.path: sys.path.insert(0,p)
    from wcas_hodge_geometry import geometry_measurement
    return geometry_measurement(case)
SOURCES['hodge-geometry-v2']=[_HODGE/'src'/n for n in ('apolarity_extractor.py','wcas_hodge_geometry.py')]+[_HODGE/'docs/APOLARITY_EXTRACTOR.md']
ADAPTERS['hodge-geometry-v2']=_hodge_geometry_measurement
