#!/usr/bin/env python3
"""Scoped rational chain-certificate DAG, using the WST AND-hypergraph pathfinder.

No untrusted chain model or provenance reference is promoted to a geometric fact.
Composite support means a sum of the supplied homology images, not an assertion
about the homology of a geometric union. See HODGE_RECURSIVE_SUPPORT_ENGINE.md.
"""
import argparse
from copy import deepcopy
import json
from pathlib import Path
import re
from sympy import Matrix, diag, zeros
from hodge_supported_homology_gate import audit, matrix, vector
from kalmar_exclusion_pathfinder import digest, reconstruct

SCHEMA = "wst-hodge-support-search/v1"
RECEIPT_SCHEMA = "wst-hodge-recursive-support/v1"
SCOPE = ("Exact chain algebra on identified supplied chain maps only. No geometric "
         "provenance is verified here; sums are sums of the supplied homology images. "
         "No global Hodge or geometric-union completeness claim. "
         "Path costs are a deterministic proxy 1+sum(support chain dimensions)^2 per direct receipt; "
         "not runtime or minimum DAG size.")

def insist(condition, message):
    if not condition:
        raise ValueError(message)

def validate_name(n):
    insist(type(n) is str and re.fullmatch(r"[A-Za-z0-9_.-]{1,80}", n), "invalid support name")

def checked_fields(x, required, optional=()):
    insist(type(x) is dict and set(required) <= set(x) <= set(required)|set(optional), "invalid fields")

def rectangular(data, r, c):
    insist(type(data) is list and len(data)==r and all(type(row) is list and len(row)==c for row in data), "invalid matrix shape")
    insist(all(type(x) in (int,str) for row in data for x in row), "only exact rational integers/strings")
    return matrix(data,r,c)

def column(data,n):
    insist(type(data) is list and len(data)==n and all(type(x) in (int,str) for x in data), "invalid rational vector")
    return vector(data,n)

def decode(c):
    checked_fields(c, ("X","Y","map","functional","target"))
    for obj in (c["X"],c["Y"]):
        checked_fields(obj,("dims","down","up"))
        insist(type(obj["dims"]) is list and len(obj["dims"])==3 and all(type(n) is int and n>=0 for n in obj["dims"]), "invalid dimensions")
    checked_fields(c["map"],("lower","middle","upper"))
    xl,xm,xu=c["X"]["dims"]; yl,ym,yu=c["Y"]["dims"]
    dx=rectangular(c["X"]["down"],xl,xm); ux=rectangular(c["X"]["up"],xm,xu)
    dy=rectangular(c["Y"]["down"],yl,ym); uy=rectangular(c["Y"]["up"],ym,yu)
    fl=rectangular(c["map"]["lower"],xl,yl); fm=rectangular(c["map"]["middle"],xm,ym); fu=rectangular(c["map"]["upper"],xu,yu)
    l=column(c["functional"],xm).T; t=column(c["target"],xm)
    insist(dx*ux==zeros(xl,xu) and dy*uy==zeros(yl,yu),"nonzero boundary composite")
    insist(dx*fm==fl*dy and fm*uy==ux*fu,"invalid chain map")
    insist(l*ux==zeros(1,xu) and dx*t==zeros(xl,1),"invalid residual or target")
    return dx,ux,dy,uy,fl,fm,fu,l,t

def rows(m):
    return [[str(m[i,j]) for j in range(m.cols)] for i in range(m.rows)]

def check_receipt(case, receipt):
    """Verify returned witnesses by direct identities: no trust in a solver's status."""
    dx,ux,dy,uy,fl,fm,fu,l,t=decode(case)
    xl,xm=dx.shape; yl,ym=dy.shape; xu=ux.cols
    B=dy.nullspace(); K=Matrix.hstack(*B) if B else zeros(ym,0)
    M=Matrix.hstack(fm*K,ux)
    expected_rank=M.rank()-ux.rank()
    insist(type(receipt.get("image_homology_rank")) is int and receipt["image_homology_rank"]==expected_rank,"wrong image rank")
    insist(type(receipt.get("Hq_X_dim")) is int and receipt["Hq_X_dim"]==xm-dx.rank()-ux.rank(),"wrong ambient homology dimension")
    insist(type(receipt.get("Hq_Y_dim")) is int and receipt["Hq_Y_dim"]==ym-dy.rank()-uy.rank(),"wrong support homology dimension")
    state=receipt.get("status")
    if state=="detected":
        z=column(receipt["cycle"],ym); w=column(receipt["image"],xm)
        p=column([receipt["pairing"]],1)[0]
        insist(dy*z==zeros(yl,1) and fm*z==w and dx*w==zeros(xl,1) and (l*w)[0]==p and p!=0,"invalid detector")
    elif state=="zero_on_supplied_support_homology":
        row=column(receipt["row_factor"],yl)
        insist(l*fm==row.T*dy,"invalid row factor")
    else: raise ValueError("invalid receipt status")
    tr=receipt["target"]
    if tr["status"]=="reconstructed_mod_boundary":
        z=column(tr["cycle"],ym); b=column(tr["boundary_chain"],xu)
        insist(dy*z==zeros(yl,1) and t==fm*z+ux*b,"invalid target reconstruction")
    elif tr["status"]=="outside_supplied_image":
        a=column(tr["separator"],xm).T; v=column([tr["value"]],1)[0]
        insist(a*M==zeros(1,M.cols) and (a*t)[0]==v and v!=0,"invalid target separator")
    else: raise ValueError("unknown target status")
    return True

def joined_case(base, names, cases):
    """Direct sum of leaf complexes; chain map assembled by horizontal blocks."""
    all_dec=[decode(cases[n]) for n in names]
    dy=diag(*[d[2] for d in all_dec]); uy=diag(*[d[3] for d in all_dec])
    fl=Matrix.hstack(*[d[4] for d in all_dec]); fm=Matrix.hstack(*[d[5] for d in all_dec]); fu=Matrix.hstack(*[d[6] for d in all_dec])
    result=deepcopy(base)
    result.update(Y={"dims":[dy.rows,dy.cols,uy.cols],"down":rows(dy),"up":rows(uy)},map={"lower":rows(fl),"middle":rows(fm),"upper":rows(fu)})
    decode(result)
    return result

def make_case(base,leaf):
    checked_fields(leaf,("name","Y","map","provenance_ref"))
    insist(type(leaf["provenance_ref"]) is str and 0<len(leaf["provenance_ref"])<=500,"missing/invalid provenance reference")
    case=deepcopy(base); case.update(Y=deepcopy(leaf["Y"]),map=deepcopy(leaf["map"]))
    decode(case)
    return case

def run(data):
    checked_fields(data,("schema","ambient","functional","target","leaves","groups"))
    insist(data["schema"]==SCHEMA,"unknown input schema")
    insist(type(data["leaves"]) is list and data["leaves"] and type(data["groups"]) is list,"invalid support lists")
    base={"X":data["ambient"],"functional":data["functional"],"target":data["target"]}
    scope_id=digest(base)
    leaves={}; groups={}; cases={}; refs={}; membership={}; reports={}; edges=[]; nodes={}
    def node(key,kind,**fields):
        if key in nodes: insist(nodes[key]==dict(id=key,kind=kind,**fields),"node collision")
        else:nodes[key]=dict(id=key,kind=kind,**fields)
    def edge(premises,conclusion,cost,rule):
        e=dict(premises=premises,conclusion=conclusion,cost=cost,rule=rule); e["id"]=digest(e);edges.append(e)
    for item in data["leaves"]:
        n=item["name"]; validate_name(n); insist(n not in leaves,"duplicate support")
        leaves[n]=item;cases[n]=make_case(base,item);refs[n]=item["provenance_ref"]
    for item in data["groups"]:
        checked_fields(item,("name","children"));n=item["name"];validate_name(n)
        ch=item["children"]
        insist(type(ch) is list and ch and all(type(c) is str for c in ch) and len(ch)==len(set(ch)),"invalid children")
        insist(n not in leaves and n not in groups,"duplicate support")
        groups[n]=ch
    visiting=set()
    def visit(n):
        if n in reports:return reports[n]
        insist(n in leaves or n in groups,"unknown support")
        insist(n not in visiting,"recursive support cycle")
        visiting.add(n)
        ch=groups.get(n,[]); child_reports=[visit(c) for c in ch]
        names=sorted(set(v for c in ch for v in membership[c])) if ch else [n]
        membership[n]=names
        case=joined_case(base,names,cases) if ch else cases[n]
        cases[n]=case
        leaf_binding={v:{"chain_case_sha256":digest(cases[v]),"provenance_ref":refs[v]} for v in names}
        support_id=digest({"scope_id":scope_id,"leaf_binding":leaf_binding})
        prefix="hodge:"+scope_id+":"+support_id
        r=audit(case);check_receipt(case,r)
        # User-facing scope identity is independent of grouping/order. Exact receipt
        # identity includes the chain case and solver result; no edge from raw labels.
        receipt_id=prefix+":receipt:"+digest({"case":case,"receipt":r})
        result_id=prefix+":"+r["status"]
        target_id=prefix+":"+r["target"]["status"]
        node(receipt_id,"EXACT_CHAIN_RECEIPT",case_sha256=digest(case),status=r["status"])
        node(result_id,"SCOPED_CHAIN_CLAIM",scope_id=scope_id,leaf_binding=leaf_binding,status=r["status"])
        node(target_id,"SCOPED_TARGET_CLAIM",scope_id=scope_id,leaf_binding=leaf_binding,status=r["target"]["status"])
        edge([],receipt_id,1+sum(case["Y"]["dims"])**2,"exact_rational_chain_certificate_replay")
        edge([receipt_id],result_id,0,"verified_detector_or_row_factor")
        edge([receipt_id],target_id,0,"verified_target_reconstruction_or_separator")
        for cr in child_reports:
            if cr["support_id"]==support_id:continue # alias, not strictly larger sum
            if cr["receipt"]["status"]=="detected":
                insist(r["status"]=="detected","detector propagation inconsistency")
                edge([cr["result_node"]],result_id,0,"detector_inherits_to_sum")
            if cr["receipt"]["target"]["status"]=="reconstructed_mod_boundary":
                insist(r["target"]["status"]=="reconstructed_mod_boundary","reconstruction propagation inconsistency")
                edge([cr["target_node"]],target_id,0,"target_reconstruction_inherits_to_sum")
        if child_reports and all(cr["receipt"]["status"]=="zero_on_supplied_support_homology" for cr in child_reports) and all(cr["support_id"]!=support_id for cr in child_reports):
            insist(r["status"]=="zero_on_supplied_support_homology","exclusion propagation inconsistency")
            edge(sorted(set(cr["result_node"] for cr in child_reports)),result_id,0,"all_children_zero_on_sum")
        offsets={};offset=0
        for v in names:
            width=cases[v]["Y"]["dims"][1]; offsets[v]=[offset,offset+width];offset+=width
        reports[n]={"support_id":support_id,"scope_id":scope_id,"leaf_binding":leaf_binding,"leaf_middle_slices":offsets,"case_sha256":digest(case),"children":ch,"receipt":r,"receipt_node":receipt_id,"result_node":result_id,"target_node":target_id,"geometry":"EXTERNAL_UNCHECKED"}
        visiting.remove(n)
        return reports[n]
    for name in sorted(set(leaves)|set(groups)):visit(name)
    # Duplicate hyperedges from aliases are equal; canonicalize for deterministic replay.
    edges=sorted({e["id"]:e for e in edges}.values(),key=lambda e:e["id"])
    paths=reconstruct(edges)
    for r in reports.values():
        insist(r["result_node"] in paths and r["target_node"] in paths,"unreachable verified claim")
    return {"schema":RECEIPT_SCHEMA,"input_sha256":digest(data),"scope_id":scope_id,"scope":SCOPE,
            "supports":reports,"nodes":sorted(nodes.values(),key=lambda n:n["id"]),"hyperedges":edges,"paths":paths,
            "counts":{"leaves":len(leaves),"groups":len(groups),"distinct_support_scopes":len(set(r["support_id"] for r in reports.values())),"detected":sum(r["receipt"]["status"]=="detected" for r in reports.values()),"scoped_zero":sum(r["receipt"]["status"]=="zero_on_supplied_support_homology" for r in reports.values()),"target_reconstructed":sum(r["receipt"]["target"]["status"]=="reconstructed_mod_boundary" for r in reports.values()),"proved_geometric_bridges":0}}

def verify(data,receipt):
    """Replay all exact receipts and generated rules. Reject changed scope, proofs or edges."""
    insist(digest(run(data))==digest(receipt),"report differs from independently replayed contract")
    return True

def example(functional=(1,-1,1)):
    from hodge_supported_homology_gate import segre_support
    base=segre_support([0],functional)
    leaf=[]
    for i,n in enumerate(("A","C","B")):
        c=segre_support([i],functional)
        leaf.append(dict(name=n,Y=c["Y"],map=c["map"],provenance_ref="Segre coordinate product CW control; see HODGE_SUPPORTED_HOMOLOGY_ENCODING.md"))
    return {"schema":SCHEMA,"ambient":base["X"],"functional":list(functional),"target":base["target"],"leaves":leaf,"groups":[{"name":"AB","children":["A","B"]},{"name":"AC","children":["A","C"]},{"name":"ABC","children":["AB","AC"]}]}

def compact(report):
    rule_by_id={e["id"]:e["rule"] for e in report["hyperedges"]}
    return {"schema":"wst-hodge-recursive-support-compact/v1","scope":SCOPE,
        "input_sha256":report["input_sha256"],"report_sha256":digest(report),
        "counts":report["counts"],"supports":{n:{"receipt":v["receipt"],
        "selected_result_rule":rule_by_id[report["paths"][v["result_node"]]["edge"]],
        "selected_target_rule":rule_by_id[report["paths"][v["target_node"]]["edge"]],
        "leaf_middle_slices":v["leaf_middle_slices"]} for n,v in report["supports"].items()}}

def summary():
    out={"schema":"wst-hodge-recursive-support-controls/v1","scope":SCOPE,"cases":{}}
    for name,data in (("segre_primitive",example()),("segre_scoped_zero",example((0,1,0)))):
        report=run(data); verify(data,report);out["cases"][name]=compact(report)
    return out

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--input",type=Path);p.add_argument("--verify",type=Path);p.add_argument("--json-out",type=Path);p.add_argument("--summary",action="store_true");p.add_argument("--compact",action="store_true")
    args=p.parse_args();data=json.loads(args.input.read_text()) if args.input else example()
    if args.summary and (args.input or args.verify or args.compact):p.error("summary uses only built-in controls")
    if args.compact and args.verify:p.error("verify takes a full report, not a compact summary")
    if args.verify:
        verify(data,json.loads(args.verify.read_text()));print("verified exact scoped search certificate")
    else:
        r=summary() if args.summary else run(data)
        if args.compact:
            verify(data,r);r=compact(r)
        s=json.dumps(r,indent=2,sort_keys=True)+"\n"
        if args.json_out: args.json_out.write_text(s)
        else:print(s,end="")
if __name__=="__main__":main()
