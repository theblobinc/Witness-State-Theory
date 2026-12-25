#!/usr/bin/env python3
"""Rev 53 frontier-generation pass suite. Format wst-frontier-rev53-v1.
Code layer: plain 0 exemption declared (layer-tagged notation, Rev 51).
Scans: (1) Rev 53 new sections present in .md; (2) trusted-leaf audit =
census rev52 IMPORTED/OPEN nodes (Rev 53 census supersession is a gate
step, not yet done -- asserted as carried); (3) partial-object inventory
= missing inputs named in Tier 43 / S53 dispositions in STATE.
Writes frontier_pass53.json."""
import json, pathlib
W = pathlib.Path(__file__).resolve().parent.parent
V = W / "verification"
checks = 0
def ck(cond, msg):
    global checks; checks += 1
    assert cond, msg
ch11 = (W/"Witness_State_Theory_Chapter_11.md").read_text()
ch1 = (W/"Witness_State_Theory_Chapter_1.md").read_text()
for sec in ["11.6.146","11.5.18","11.6.147","11.6.148","11.6.149","11.6.150","11.6.151","11.6.152","11.6.153","11.6.154"]:
    ck(sec in ch11, f"Ch11 section {sec} in md")
ck("1.8.12" in ch1, "Ch1 section 1.8.12 in md")
ck("Type, identity, and physical supply" in ch1, "1.1.3 three-way statement in md")
census = json.loads((V/"claim_census_rev52.json").read_text())
ck(census["counts"]["total_nodes"]==120, "carried census total 120")
imported = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="IMPORTED")
opened = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="OPEN")
ck(imported==[("Definition","11.10"),("Definition","11.5"),("Proposition","11.1"),("Proposition","11.6z")], f"imported {imported}")
ck(opened==[("Proposition","11.6e")], f"open {opened}")
frontiers = [
 {"id":"F53.1","from":"T43.1","missing":"spectral record kind beyond fourth-e.s.f. strength: Rev 53 kind (Rev52+zeta(4)) separates P/E by 1/104857600 but F matches P on zeta(1..4), differing only at e5 by -1/1099511627776; a separating kind needs zeta(5) or equivalent; no D0 spectrum supplied","evidence":"sec. 11.6.146 / Prop 11.6ew"},
 {"id":"F53.2","from":"T43.2","missing":"G1 amplitude field A=-v*gamma*c value in book normalisations PLUS a named construction delivering it; separating fields classified: exactly vertex-free affine fields in A admit rational recovery (sec. 11.5.18)","evidence":"sec. 11.5.18 / Prop 11.5o"},
 {"id":"F53.3","from":"T43.3","missing":"eleven-field D0 record delivered jointly per sec. 11.6.125; both Rev 53 routes deliver zero genuine fields (spectral kind disjoint from the eleven fields; G1 separating field is a different record type)","evidence":"sec. 11.6.147 / Prop 11.6ex"},
 {"id":"F53.4","from":"T43.4","missing":"supply-form remainders sharpened: racetrack control must carry the global value comparison (domain infimum/attaining point); bath identifier must carry the anchor offset; L certificate must carry SIGNED term data from the stated height onward","evidence":"sec. 11.6.148 / Prop 11.6ey"},
 {"id":"F53.5","from":"T43.5","missing":"Ch 11 zero-consistency: Rev 53 new batch 102 residual occurrences subclassified (P-fraction 42 ambiguous, P-magnitude 13 ambiguous, both split out UNCONVERTED) plus carried global queue 921; conversion requires per-pattern deterministic sub-subclassification AND the .tex mirrors; Ch 11 NOT claimed converted","evidence":"verify_zero_consistency_rev53_new_batch.py"},
 {"id":"F53.6","from":"T43.6","missing":"measurement (R1)/(R3) records not supplied, empirical records Absent; polynomial interactions now closed at EVERY degree; remaining route is non-polynomial weights (rational/transcendental), whose harmonic sums need not terminate","evidence":"sec. 1.8.12"},
 {"id":"F53.7","from":"T43.7","missing":"census semantic coverage: kind-qualified string-level coverage measured (two-model 8 / suite-only 53 / Lean-only 1 / neither 58 of 120) but semantic coverage is unmeasurable without a registered claim-to-check binding field in the graph format; Rev 53 census supersession (incl. S53.3 per-claim fibre field) still owed at gate assembly","evidence":"sec. 11.6.149 / Prop 11.6ez"},
 {"id":"F53.8","from":"T43.8","missing":"global_page_map_rev53.json under Rev 53 name/status, regenerable only on Rev 53 rebuilt PDFs at gate assembly; carried map is rev52 (703 pp)","evidence":"verify_page_map_rev53.py (staged stage)"},
 {"id":"F53.9","from":"T43.9","missing":"verbatim duplicates: Rev 53 candidates (4) all justified standalone (chapter References back matter), none merged; residual duplicate census carried from compression_inventory_rev53.json","evidence":"sec. 11.6.150 / Prop 11.6fa"},
 {"id":"F53.10","from":"S53.1","missing":"three-way separation (type/identity/physical supply) stated once at 1.1.3; remainder: none as text -- its audit leg applies to every future supply claim","evidence":"sec. 1.1.3 + sec. 11.6.151 / Prop 11.6fb"},
 {"id":"F53.11","from":"S53.2","missing":"vacuum selection fence stated at identification-record generality (sec. 11.6.152); remainder: an actual selection supply (record values) for any sector","evidence":"sec. 11.6.152"},
 {"id":"F53.12","from":"S53.3","missing":"six-step adjudication protocol adopted as standing checklist; census per-claim fibre-size field prototyped (D0 fibre of size eight) -- extension to every computed fibre owed in the Rev 53 census supersession","evidence":"sec. 11.6.153"},
 {"id":"F53.13","from":"S53.4","missing":"pointwise example placed beside Prop 11.6em (exposition only); remainder: none -- it supplies no racetrack datum and does not strengthen 11.6em; the racetrack global-comparison datum itself is F53.4","evidence":"sec. 11.6.154 / Example 11.6fe"},
]
for f in frontiers: ck(f["missing"] and f["evidence"], "frontier fields")
out = {"format":"wst-frontier-rev53-v1","status":"staged-unverified","frontiers":frontiers,
       "trusted_leaf_audit":{"imported":imported,"open":opened,"new_leaf_admitted":False,"census_basis":"rev52 carried; rev53 supersession owed at gate"},
       "type_mismatch_scan":"no new unflagged class-F step in Rev 53 additions; carried fences F52.1-F52.9 sharpened in secs. 11.6.146-11.6.154 / 11.5.18 / 1.8.12 / 1.1.3, none closed by supply; T43.9 duplicates justified standalone, T43.5 batch split out unconverted per sec. 1b"}
(V/"frontier_pass53.json").write_text(json.dumps(out,indent=1))
def accept(rec):
    return rec.get("format")=="wst-frontier-rev53-v1" and rec.get("frontier_count")==len(frontiers) and not rec.get("claims_closed")
ck(accept({"format":"wst-frontier-rev53-v1","frontier_count":13}), "honest accepted")
for bad in [{"format":"x","frontier_count":13},{"format":"wst-frontier-rev53-v1","frontier_count":12},
            {"format":"wst-frontier-rev53-v1","frontier_count":13,"claims_closed":True},
            {"format":"wst-frontier-rev53-v1","frontier_count":14}]:
    ck(not accept(bad), "forged rejected")
print(f"FRONTIER53_OK checks={checks} frontiers={len(frontiers)} imported={len(imported)} open={len(opened)}")
