"""Adapter for the existing WCAS ledger, with pinned memory projection; no new storage."""
import hashlib,json,sys,types
from pathlib import Path
from fractions import Fraction
ROOT=Path(__file__).resolve().parents[1]
MEM=ROOT.parent/"wst-memory-stack/vendor/xavi-memory/src/xavi_memory"
def measurement(case):
    from cycle_certificates import project_support
    from frontier import census_general
    r=project_support(); blocks=r["rational_blocks"]["blocks"]
    case=int(case); chosen=blocks[case%len(blocks)]
    gram=[[Fraction(x) for x in row] for row in chosen["gram"]]
    det=gram[0][0] if len(gram)==1 else gram[0][0]*gram[1][1]-gram[0][1]*gram[1][0]
    assert det==Fraction(chosen["determinant"]) and det
    d=(3,4,5,6,7,8,9,10,12,15,21,22)[case%12]
    front=census_general(d,4)
    # Bind and use the exact same pinned memory projection mechanism as the corpus worker.
    if "xavi_memory" not in sys.modules:
        pkg=types.ModuleType("xavi_memory");pkg.__path__=[str(MEM)];sys.modules["xavi_memory"]=pkg
    from xavi_memory import wg_faiss_snapshot_builder_v1 as sb
    texts=["linear cycle exact pairing", "Aoki Shioda rational projector algebraic cycle", "type 3 algebraic cycle nonzero rank"]
    query=chosen["family"]+" rational projector intersection determinant"
    vectors=[list(map(float,sb.project(t,256))) for t in [query]+texts]
    assert all(len(v)==256 for v in vectors)
    scores=[sum(x*y for x,y in zip(vectors[0],v)) for v in vectors[1:]]
    ranked=sorted(range(3),key=lambda i:(-scores[i],i))
    return {"case":case,"selected_block":chosen,"block_determinant":str(det),"sextic_rank":r["rational_blocks"]["rank"],
            "frontier":{"degree":d,"candidate_count":front["candidate_count"],"symmetry_orbits":front["symmetry_orbits"]},
            "memory":{"projection_dimensions":256,"ranked_labels":[texts[i] for i in ranked],
                      "input_sha256":hashlib.sha256(json.dumps([query]+texts).encode()).hexdigest(),
                      "scope":"retrieval ranking only, not proof"},
            "scope":"source-bound finite replay of published geometry, frontier screening; no theorem promotion"}
