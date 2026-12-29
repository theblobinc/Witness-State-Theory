#!/usr/bin/env python3
"""Scoped Kalmár graph obstructions and AND-hypergraph witness reconstruction."""
import argparse
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
import hashlib
import heapq
import json
from pathlib import Path
from kalmar_graph_square_sieve import run_one

def digest(obj):
    return hashlib.sha256(json.dumps(obj,sort_keys=True,separators=(",",":")).encode()).hexdigest()

def reconstruct(edges):
    """Generalized Dijkstra: minimum additive proof-tree cost, not minimum DAG size."""
    wait=defaultdict(list); pending=[]; cost=[]; heap=[]; dist={}; via={}
    for i,e in enumerate(edges):
        tails=e["premises"]
        if len(set(tails))!=len(tails) or type(e["cost"]) is not int or e["cost"]<0:
            raise ValueError("unique premises, nonnegative integer costs required")
        pending.append(len(tails)); cost.append(e["cost"])
        if not tails: heapq.heappush(heap,(cost[i],i,e["conclusion"]))
        for t in tails: wait[t].append(i)
    while heap:
        c,i,node=heapq.heappop(heap)
        if node in dist: continue
        dist[node]=c; via[node]=i
        for j in wait[node]:
            pending[j]-=1;cost[j]+=c
            if not pending[j]:
                heapq.heappush(heap,(cost[j],j,edges[j]["conclusion"]))
    return {n:{"cost":dist[n],"edge":edges[via[n]]["id"],"premises":edges[via[n]]["premises"]} for n in sorted(dist)}

def run(input_path,exe,workers=4,max_degree=2):
    data=json.loads(input_path.read_text())
    tables={}; labels=[]
    for row in data["rows"]:
        for sl in row["slices"]:
            T=sl["table"]
            h=digest(T); tables[h]=T
            labels.append({"degree_index":row["degree_index"],"freeze":sl["freeze"],"table_sha256":h})
    # A tested direction never implies the opposite direction for d>1.
    tasks=[(h,direction) for h in sorted(tables) for direction in ("x_to_y","y_to_x")]
    def scan(task):
        h,direction=task;T=tables[h]
        if direction=="y_to_x":T=list(map(list,zip(*T)))
        checks=[]
        for d in range(max_degree,0,-1):
            primes={1:[7,11,13,5,3],2:[7,11,13,5,3],3:[7,5,3]}[d]
            for p in primes:
                r=run_one(exe,T,p,d)
                r["receipt_sha256"]=digest(r)
                checks.append(r)
                if r["exact_square_up_to_scalar_survivors"]==0:
                    break
        return {"table_sha256":h,"direction":direction,"checks":checks}
    with ThreadPoolExecutor(max_workers=workers) as ex:
        scans=list(ex.map(scan,tasks))
    edges=[];nodes={}
    def add(premises,conclusion,cost,rule):
        e={"premises":premises,"conclusion":conclusion,"cost":cost,"rule":rule}
        e["id"]=digest(e);edges.append(e)
    def claim(h,di,d):return f"kalmar:{h}:{di}:Q:degree_le_{d}"
    for scan in scans:
        h,di=scan["table_sha256"],scan["direction"]
        for r in scan["checks"]:
            rid="kalmar:receipt:"+digest([h,di,r["receipt_sha256"]])
            nodes[rid]={"id":rid,"kind":"EXACT_COMPUTATIONAL_RECEIPT","table_sha256":h,"direction":di,
                        "prime":r["prime"],"degree_bound":r["degree_bound"],
                        "survivors":r["exact_square_up_to_scalar_survivors"]}
            # A survival is not a proof, nor a claim that a graph exists.
            if r["exact_square_up_to_scalar_survivors"]==0:
                add([],rid,r["projective_pairs"],"exhaustive_modular_scan")
                add([rid],claim(h,di,r["degree_bound"]),0,"primitive_integer_reduction")
        for d in range(1,max_degree+1):
            cid=claim(h,di,d)
            nodes[cid]={"id":cid,"domain":"NonKummer_K3","field":"Q","table_sha256":h,
                        "direction":di,"degree_bound":d,"kind":"OPEN_REDUCTION_STEP"}
            if d>1:add([cid],claim(h,di,d-1),0,"degree_bound_monotonicity")
    for h in sorted(tables):
        T=tables[h]
        axis=f"kalmar:{h}:literal_axis_swap"
        if T[0][0]!=0 and T[1][0]!=T[0][1]:
            rid=f"kalmar:{h}:axis_jet"
            nodes[rid]={"id":rid,"kind":"EXACT_COMPUTATIONAL_RECEIPT","table_sha256":h,
                        "constant":T[0][0],"dx_at_origin":T[1][0],"dy_at_origin":T[0][1],
                        "difference":T[1][0]-T[0][1]}
            add([],rid,1,"integer_first_jet")
            add([rid],axis,0,"nonzero_constant_fixes_swap_scalar_and_unequal_first_jets")
        nodes[axis]={"id":axis,"domain":"NonKummer_K3","kind":"CERTIFIED_DEAD_END" if T[0][0]!=0 and T[1][0]!=T[0][1] else "OPEN_REDUCTION_STEP",
                     "table_sha256":h,"summary":"Literal coordinate interchange of the branch polynomial up to scalar; no general automorphism exclusion."}
        for d in range(1,max_degree+1):
            cid=claim(h,"both",d)
            nodes[cid]={"id":cid,"domain":"NonKummer_K3","kind":"OPEN_REDUCTION_STEP","field":"Q",
                        "table_sha256":h,"direction":"both","degree_bound":d}
            add([claim(h,"x_to_y",d),claim(h,"y_to_x",d)],cid,0,"both_projection_families")
    for d in range(1,max_degree+1):
        cid=f"kalmar:all_slice_families:Q:degree_le_{d}"
        nodes[cid]={"id":cid,"kind":"OPEN_REDUCTION_STEP","domain":"NonKummer_K3","field":"Q","degree_bound":d}
        add([claim(h,"both",d) for h in sorted(tables)],cid,0,"finite_union_of_scoped_families")
    paths=reconstruct(edges)
    for cid,n in nodes.items():
        if n["kind"]=="OPEN_REDUCTION_STEP" and "degree_bound" in n:
            n["kind"]="CERTIFIED_DEAD_END" if cid in paths else "OPEN_REDUCTION_STEP"
            n["summary"]=("Excluded" if cid in paths else "Not excluded")+f": Q-defined splitting graphs, degree <= {n['degree_bound']}; exact table/direction scope only."
    # Open geometry remains even when every bounded Q graph family is excluded.
    for h in sorted(tables):
        cid=f"kalmar:{h}:geometric_correspondence"
        nodes[cid]={"id":cid,"kind":"OPEN_REDUCTION_STEP","domain":"NonKummer_K3","table_sha256":h,
                    "summary":"Construct a divisor or correspondence over a number field with a nonzero target pairing.",
                    "blocked_approaches":[claim(h,"both",d) for d in range(1,max_degree+1) if claim(h,"both",d) in paths]}
    for n in nodes.values():
        n.setdefault("source","WST exact exclusion replay; not Lean kernel proof")
        if n["kind"]=="OPEN_REDUCTION_STEP":
            n.setdefault("priority_fanout",0)
            n.setdefault("next_action","Search number-field or higher-degree candidates; require independent geometry and nonzero pairing.")
    dead=[n for n in nodes.values() if n["kind"]=="CERTIFIED_DEAD_END"]
    opened=[n for n in nodes.values() if n["kind"]=="OPEN_REDUCTION_STEP"]
    report={"schema":"wst-kalmar-exclusion-hypergraph/v1","input_sha256":hashlib.sha256(input_path.read_bytes()).hexdigest(),
            "sieve_executable_sha256":hashlib.sha256(exe.read_bytes()).hexdigest(),"max_degree":max_degree,
            "labels":labels,"distinct_tables":len(tables),"scans":scans,"nodes":list(nodes.values()),"hyperedges":edges,
            "paths":paths,"certified_dead_ends":dead,"next_frontier_ranked":opened,
            "edges":[{"from":t,"to":e["conclusion"],"rel":"AND_PREMISE","hyperedge":e["id"]} for e in edges for t in e["premises"]],
            "counts":{"certified_dead_ends":len(dead),"open_reduction_steps":len(opened),"proved_bridges":0},
            "scope":"Computational certificates only. No number-field, higher-degree or non-graph exclusion inferred; failure is not nonexistence. Cost is additive enumeration count of a proof tree, not unique DAG work."}
    return report

def merge_v11(base,report):
    """Append namespaced records to collaborator report, retaining all original claims."""
    out=json.loads(json.dumps(base))
    known={n["id"] for n in out.get("nodes",[])}
    incoming={n["id"] for n in report["nodes"]}
    if known & incoming:
        raise ValueError("node collision: use the original unmerged report")
    for key in ("nodes","edges","certified_dead_ends","next_frontier_ranked"):
        out.setdefault(key,[]).extend(report[key])
    for key in ("certified_dead_ends","open_reduction_steps"):
        out.setdefault("counts",{})[key]=out["counts"].get(key,0)+report["counts"][key]
    out["wst_exclusion_hypergraph"]={"schema":report["schema"],"hyperedges":report["hyperedges"],"paths":report["paths"],"input_sha256":report["input_sha256"],"scope":report["scope"]}
    return out

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input",type=Path,required=True);p.add_argument("--exe",type=Path,required=True)
    p.add_argument("--workers",type=int,default=4);p.add_argument("--degree",type=int,choices=[1,2,3],default=2)
    p.add_argument("--json-out",type=Path,required=True)
    p.add_argument("--base-report",type=Path);p.add_argument("--merged-out",type=Path);a=p.parse_args()
    if bool(a.base_report)!=bool(a.merged_out):p.error("--base-report and --merged-out must be supplied together")
    if a.base_report and a.base_report.resolve()==a.merged_out.resolve():p.error("do not overwrite collaborator base report")
    report=run(a.input,a.exe.resolve(),a.workers,a.degree)
    a.json_out.write_text(json.dumps(report,sort_keys=True,separators=(",",":"))+"\n")
    if a.base_report:a.merged_out.write_text(json.dumps(merge_v11(json.loads(a.base_report.read_text()),report),sort_keys=True,separators=(",",":"))+"\n")
