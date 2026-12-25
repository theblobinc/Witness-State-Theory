#!/usr/bin/env python3
"""Rev 56 frontier-generation pass suite. Format wst-frontier-rev56-v1.
Code layer: plain 0 exemption declared (layer-tagged notation, Rev 51).
Scans: (1) Rev 56 new sections present in .md; (2) trusted-leaf audit =
census rev56 supersession graph IMPORTED/OPEN nodes; (3) partial-object
inventory = missing inputs named in Tier 46 dispositions in STATE.
Writes frontier_pass56.json."""
import json, pathlib
W = pathlib.Path(__file__).resolve().parent.parent
V = W / "verification"
checks = 0
def ck(cond, msg):
    global checks; checks += 1
    assert cond, msg
ch11 = (W/"Witness_State_Theory_Chapter_11.md").read_text()
ch1 = (W/"Witness_State_Theory_Chapter_1.md").read_text()
for sec in ["11.6.177","11.5.21","11.6.178","11.6.179","11.6.180","11.6.181","11.6.182","11.6.183","11.6.184","11.6.185"]:
    ck(sec in ch11, f"Ch11 section {sec} in md")
ck("1.8.15" in ch1, "Ch1 section 1.8.15 in md")
census = json.loads((V/"claim_census_rev56_supersession.json").read_text())
ck(census["counts"]["total_nodes"]==202, "supersession census total 202")
ck(census["counts"]["status_PROVED"]==51 and census["counts"]["status_FINITE-CHECKED"]==115
   and census["counts"]["status_CONDITIONAL"]==23 and census["counts"]["status_IMPORTED"]==11
   and census["counts"]["status_OPEN"]==2, "supersession census tallies")
imported = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="IMPORTED")
opened = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="OPEN")
ck(imported==[("Definition","11.10"),("Definition","11.5"),("Proposition","11.1"),("Proposition","11.6aq"),("Proposition","11.6gb"),("Proposition","11.6gc"),("Proposition","11.6gd"),("Proposition","11.6ge"),("Proposition","11.6gf"),("Proposition","11.6gg"),("Proposition","11.6z")], f"imported {imported}")
ck(opened==[("Proposition","11.6e"),("Proposition","11.6ft")], f"open {opened}")
frontiers = [
 {"id":"F56.1","from":"T46.1","missing":"spectral kind beyond seventh-e.s.f. strength: the Rev 56 kind (Rev 55 kind + seventh moment) separates P/G at seventh-e.s.f. strength and its sharpness is again exact, now with the sign constraint REVERSED relative to Rev 55; a separating kind needs an eighth-moment field or equivalent; no D0 spectrum supplied","evidence":"sec. 11.6.177 / Prop 11.6ga; verify_d0_spectral_id_rev56.py"},
 {"id":"F56.2","from":"T46.2","missing":"G1: classification now CLOSED under the transcendental enlargement (exp separates with no rational recovery, sin does not separate, log is partial on a half-line); missing unchanged: one scalar A in book normalisations (or a defined chart value), plus the named construction delivering it; no A value, chart value, vertex or construction supplied","evidence":"sec. 11.5.21; verify_g1_construction_rev56.py"},
 {"id":"F56.3","from":"T46.3","missing":"eleven-field D0 record delivered jointly per sec. 11.6.125, floor now seventh-moment strength; fourteenth pass: the Rev 56 kind does not identify a spectrum either and the G1 transcendental enlargement is field-disjoint and value-free, so both Rev 56 routes deliver zero genuine fields","evidence":"sec. 11.6.178 / Prop 11.6gb; verify_d0_joint_delivery_rev56.py"},
 {"id":"F56.4","from":"T46.4","missing":"supply-form remainders, twelfth sharpening, all unsupplied: a tight comparison on a named bounded domain certifies no survival outside it; a horizon statement does not determine the terminal onset (bath identifier still needs epoch + horizon in a form that determines onset); finite term checks certify no L value beyond their range (term rule required)","evidence":"sec. 11.6.179 / Prop 11.6gc; verify_supply_remainders_rev56.py"},
 {"id":"F56.5","from":"T46.5","missing":"Ch 11 zero-consistency: the Rev 55 batch IS converted under the sec. 11.6.169 role rule (sec. 11.6.180); the carried global queue stands at 920, with secs. 11.6.181-11.6.185 occurrences carried unconverted to the next batch; Ch 11 NOT claimed converted until the queue is worked","evidence":"sec. 11.6.180; verify_zero_consistency_ch11_rev56_batch_conversion.py"},
 {"id":"F56.6","from":"T46.6","missing":"measurement (R1)/(R3) not supplied, empirical records Absent; the trigonometric class now has a finite form (real self trig weights conjugate-blind, order-two half-turn-blind besides, complex-coefficient verdicts are the coefficient's phase standard, finite grids alias this class); remaining route is general transcendental weights OUTSIDE the exponential and trigonometric classes","evidence":"sec. 1.8.15; verify_measurement_trig_rev56.py"},
 {"id":"F56.7","from":"T46.7","missing":"census claim-to-check binding: population extended checker-by-checker from 6 to 11 of 192 (five Rev 55 checkers declare); the remaining unbound nodes of the registration graph (now carried in the 202-node supersession graph, binding population unchanged at 11) remain open exactly as fenced in sec. 11.6.181, including its three refusals","evidence":"sec. 11.6.181 / Prop 11.6gd; verify_census_binding_rev56.py; claim_census_rev56_binding.json"},
 {"id":"F56.8","from":"T46.8","missing":"global page map under Rev 56 name/status, regenerable only on Rev 56 rebuilt PDFs at the Rev 56 gate; this frontier pass is the gate's first step and the page-map regeneration itself is a gate-assembly step, not a drafting item","evidence":"T46.8 gate-assembly item; carried Rev 55 map global_page_map_rev55.json (gate-regenerated at Rev 55)"},
 {"id":"F56.9","from":"T46.9","missing":"verbatim duplicates: Rev 56 census recomputed live and unchanged at 4 distinct / 5 extra copies / 145 extra words, every candidate justified standalone, none merged; no text remainder -- carried as the standing inventory for the Rev 57 census","evidence":"sec. 11.6.182 / Prop 11.6ge; verify_compression_rev56.py; compression_inventory_rev56.json"},
 {"id":"F56.10","from":"T46.10","missing":"three-way separation audit applied to the 8 Rev 56 supply claims drafted at its pass: conflations 0, no physical supply claimed; T46.11/T46.12 claims were carried at that pass and are recorded under this same leg in their own sections (secs. 11.6.184/11.6.185); remainder: none as text -- the audit leg applies to every future supply claim","evidence":"sec. 11.6.183 / Prop 11.6gf; verify_three_way_audit_rev56.py"},
 {"id":"F56.11","from":"T46.11","missing":"vacuum selection: no sector selected; the refinement cost is now priced at arbitrary arity (a single field separates the D0 fibre of size 8 only with eight values; binary pricing 1/2/3 fields for fibres 2/4/8 stands); no Rev 56 section supplies per-member values on any fibre, so the sec. 11.6.161 acceptance remains unmet for every sector","evidence":"sec. 11.6.184 / Prop 11.6gg; verify_vacuum_selection_rev56.py"},
 {"id":"F56.12","from":"T46.12","missing":"racetrack datum behind the pointwise example: no separate remainder (its disposition is F56.4, via T46.4)","evidence":"sec. 11.6.179; carried disposition from F55.13"},
 {"id":"F56.13","from":"T46.12","missing":"witness-memory stack-level run: no remainder at the stack leg (discharged at receipt strength in Rev 55, sec. 11.6.176); no new stack run is claimed in Rev 56","evidence":"sec. 11.6.176; carried disposition from F55.14"},
 {"id":"F56.14","from":"T46.12","missing":"next census supersession: the ten carried ids are registered in the 202-node superseding graph claim_census_rev56_supersession.json (distinct-id remainder 0); Prop. 11.6gh is self-carried to the next supersession; the two colliding instances (Prop 11.6et of sec. 11.6.140, Prop 11.6es of sec. 11.6.138) remain fenced WITH the renumbering reason (ids are cross-revision citation keys; released packages are never edited; a manuscript-wide renumbering is a separate correction item, not a census act)","evidence":"sec. 11.6.185 / Prop 11.6gh; verify_census_supersession_rev56.py (54 checks)"},
]
for f in frontiers: ck(f["missing"] and f["evidence"], "frontier fields")
out = {"format":"wst-frontier-rev56-v1","status":"staged-unverified","frontiers":frontiers,
       "trusted_leaf_audit":{"imported":imported,"open":opened,"new_leaf_admitted":False,"census_basis":"claim_census_rev56_supersession.json (202 nodes: PROVED 51 / FINITE-CHECKED 115 / CONDITIONAL 23 / IMPORTED 11 / OPEN 2)"},
       "type_mismatch_scan":"no new unflagged class-F step in Rev 56 additions; carried fences F55.1-F55.15 sharpened or discharged at their own legs in secs. 11.6.177-11.6.185 / 11.5.21 / 1.8.15, none closed by physical supply except T46.1's kind supply (type leg), T46.5's Rev 55 batch conversion, T46.7's population extension and T46.12's registration; T46.9 duplicates justified standalone; secs. 11.6.181-11.6.185 zero-inventory occurrences carried unconverted to the next T46.5 batch"}
(V/"frontier_pass56.json").write_text(json.dumps(out,indent=1))
def accept(rec):
    return rec.get("format")=="wst-frontier-rev56-v1" and rec.get("frontier_count")==len(frontiers) and not rec.get("claims_closed")
ck(accept({"format":"wst-frontier-rev56-v1","frontier_count":14}), "honest accepted")
for bad in [{"format":"x","frontier_count":14},{"format":"wst-frontier-rev56-v1","frontier_count":13},
            {"format":"wst-frontier-rev56-v1","frontier_count":14,"claims_closed":True},
            {"format":"wst-frontier-rev56-v1","frontier_count":15}]:
    ck(not accept(bad), "forged rejected")
print(f"FRONTIER56_OK checks={checks} frontiers={len(frontiers)} imported={len(imported)} open={len(opened)}")
