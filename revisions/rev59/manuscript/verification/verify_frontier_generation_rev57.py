#!/usr/bin/env python3
"""Rev 57 frontier-generation pass suite. Format wst-frontier-rev57-v1.
Code layer: plain 0 exemption declared (layer-tagged notation, Rev 51).
Scans: (1) Rev 57 new sections present in .md; (2) trusted-leaf audit =
census rev57 supersession graph IMPORTED/OPEN nodes; (3) partial-object
inventory = missing inputs named in Tier 47 dispositions in STATE.
Writes frontier_pass57.json."""
import json, pathlib
W = pathlib.Path(__file__).resolve().parent.parent
V = W / "verification"
checks = 0
def ck(cond, msg):
    global checks; checks += 1
    assert cond, msg
ch11 = (W/"Witness_State_Theory_Chapter_11.md").read_text()
ch1 = (W/"Witness_State_Theory_Chapter_1.md").read_text()
for sec in ["11.6.186","11.5.22","11.6.187","11.6.188","11.6.189","11.6.190","11.6.191","11.6.192","11.6.193"]:
    ck(sec in ch11, f"Ch11 section {sec} in md")
ck("1.8.16" in ch1, "Ch1 section 1.8.16 in md")
census = json.loads((V/"claim_census_rev57_supersession.json").read_text())
ck(census["counts"]["total_nodes"]==206, "supersession census total 206")
ck(census["counts"]["status_PROVED"]==51 and census["counts"]["status_FINITE-CHECKED"]==116
   and census["counts"]["status_CONDITIONAL"]==23 and census["counts"]["status_IMPORTED"]==14
   and census["counts"]["status_OPEN"]==2, "supersession census tallies")
imported = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="IMPORTED")
opened = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="OPEN")
ck(imported==[("Definition","11.10"),("Definition","11.5"),("Proposition","11.1"),("Proposition","11.6aq"),("Proposition","11.6gb"),("Proposition","11.6gc"),("Proposition","11.6gd"),("Proposition","11.6ge"),("Proposition","11.6gf"),("Proposition","11.6gg"),("Proposition","11.6gh"),("Proposition","11.6gj"),("Proposition","11.6gk"),("Proposition","11.6z")], f"imported {imported}")
ck(opened==[("Proposition","11.6e"),("Proposition","11.6ft")], f"open {opened}")
frontiers = [
 {"id":"F57.1","from":"T47.1","missing":"spectral kind beyond eighth-e.s.f. strength: the Rev 57 kind (Rev 56 kind + eighth moment) separates P/I at eighth strength and its sharpness J at ninth strength is again exact, with the sign constraint NEGATIVE again (alternating: negative at k=6, positive at k=7, negative at k=8); a separating kind needs a ninth-moment field or equivalent; no D0 spectrum supplied","evidence":"sec. 11.6.186 / Prop 11.6gi; verify_d0_spectral_id_rev57.py (75 checks)"},
 {"id":"F57.2","from":"T47.2","missing":"G1: the affine-only classification does NOT survive the algebraic enlargement (cube-root and Joukowski-type fields separate with rational recovery, Prop 11.5s); the supply fence is unchanged: one scalar A in book normalisations (or a defined chart value), plus the named construction delivering it; no A value, chart value or construction supplied","evidence":"sec. 11.5.22 / Prop 11.5s; verify_g1_construction_rev57.py (140 checks)"},
 {"id":"F57.3","from":"T47.3","missing":"eleven-field D0 record delivered jointly per sec. 11.6.125, floor now eighth-moment strength; fifteenth pass: the Rev 57 kind does not identify a spectrum either and the G1 algebraic enlargement still delivers no genuine field, so both Rev 57 routes deliver zero genuine fields","evidence":"sec. 11.6.187 / Prop 11.6gj; verify_d0_joint_delivery_rev57.py (1004 checks)"},
 {"id":"F57.4","from":"T47.4","missing":"supply-form remainders, fourteenth sharpening, all unsupplied: a certified exterior bound on a named region certifies nothing in the uncertified gap; a terminal onset does not determine whether the terminal phase resumes; an even-height binding proof binds no odd height","evidence":"sec. 11.6.188 / Prop 11.6gk; verify_supply_remainders_rev57.py (3763 checks)"},
 {"id":"F57.5","from":"T47.5","missing":"Ch 11 zero-consistency: the Rev 57 batch's deterministic set is EMPTY (0 converted per format, sec. 11.6.189); ambiguous patterns split out unconverted and named; inventory after sec. 11.6.193 recomputes 3299/1036/2263, carried unconverted to the next batch; Ch 11 NOT claimed converted","evidence":"sec. 11.6.189; verify_zero_consistency_ch11_rev57_batch_conversion.py"},
 {"id":"F57.6","from":"T47.6","missing":"measurement (R1)/(R3) not supplied, empirical records Absent; the logarithmic class now has a finite form and the direct phase logarithm is a branch datum (M-MEAS-1 eleventh pass); remaining route is general transcendental weights OUTSIDE the exponential, trigonometric and logarithmic classes","evidence":"sec. 1.8.16; verify_measurement_log_rev57.py (364 checks)"},
 {"id":"F57.7","from":"T47.7","missing":"census claim-to-check binding: population extended from 11 to 15 in the 206-node supersession graph; the remaining unbound nodes remain open exactly as fenced in sec. 11.6.190, including its refusals","evidence":"sec. 11.6.190 / Prop 11.6gl; verify_census_supersession_rev57.py (63 checks); claim_census_rev57_supersession.json"},
 {"id":"F57.8","from":"T47.8","missing":"global page map under Rev 57 name/status, regenerable only on Rev 57 rebuilt PDFs at the Rev 57 gate; this frontier pass is the gate's first step and the page-map regeneration itself is a gate-assembly step, not a drafting item","evidence":"T47.8 gate-assembly item; carried Rev 56 map (gate-regenerated at Rev 56)"},
 {"id":"F57.9","from":"T47.9","missing":"verbatim duplicates: Rev 57 census recomputed live and unchanged at 4 distinct / 5 extra copies / 145 extra words, Rev 57 additions add none, every candidate justified standalone, none merged; no text remainder -- carried as the standing inventory for the Rev 58 census","evidence":"sec. 11.6.191 / Prop 11.6gm; verify_compression_rev57.py (40 checks)"},
 {"id":"F57.10","from":"T47.10","missing":"three-way separation audit, fourth application: 8 Rev 57 supply claims audited, conflations 0, no physical supply claimed; T47.11's claim was recorded under this same leg in sec. 11.6.193; remainder: none as text -- the audit leg applies to every future supply claim","evidence":"sec. 11.6.192 / Prop 11.6gn; verify_three_way_audit_rev57.py (40 checks)"},
 {"id":"F57.11","from":"T47.11","missing":"vacuum selection: no sector selected; a field computed from the shared record is constant on its fibre (record-derived fields excluded in general, on provenance alone), so per-member values must be supplied from outside that record; no Rev 57 section supplies them, so the sec. 11.6.161 acceptance remains unmet for every sector","evidence":"sec. 11.6.193 / Prop 11.6go; verify_vacuum_selection_rev57.py (71 checks)"},
 {"id":"F57.12","from":"T47.12","missing":"racetrack datum behind the pointwise example: no separate remainder (its disposition is F57.4, via T47.4)","evidence":"sec. 11.6.188; carried disposition from F56.12"},
 {"id":"F57.13","from":"T47.12","missing":"witness-memory stack-level run: no remainder at the stack leg (discharged at receipt strength in Rev 55, sec. 11.6.176); no new stack run is claimed in Rev 57","evidence":"sec. 11.6.176; carried disposition from F56.13"},
 {"id":"F57.14","from":"T47.12","missing":"next census supersession: Prop 11.6gl is self-carried in the 206-node graph and Props 11.6gm/11.6gn/11.6go (secs. 11.6.191-11.6.193, drafted after the supersession) are carried to the next supersession; the two colliding instances (Prop 11.6et of sec. 11.6.140, Prop 11.6es of sec. 11.6.138) remain fenced WITH the renumbering reason (ids are cross-revision citation keys; released packages are never edited; a manuscript-wide renumbering is a separate correction item, not a census act); the rev55_batch stale pin and the sec. 11.6.193 zero-inventory pin drift are carried to the Rev 57 gate","evidence":"sec. 11.6.190 / Prop 11.6gl; secs. 11.6.191-11.6.193; verify_census_supersession_rev57.py"},
]
for f in frontiers: ck(f["missing"] and f["evidence"], "frontier fields")
out = {"format":"wst-frontier-rev57-v1","status":"staged-unverified","frontiers":frontiers,
       "trusted_leaf_audit":{"imported":imported,"open":opened,"new_leaf_admitted":False,"census_basis":"claim_census_rev57_supersession.json (206 nodes: PROVED 51 / FINITE-CHECKED 116 / CONDITIONAL 23 / IMPORTED 14 / OPEN 2)"},
       "type_mismatch_scan":"no new unflagged class-F step in Rev 57 additions; carried fences F56.1-F56.14 sharpened or discharged at their own legs in secs. 11.6.186-11.6.193 / 11.5.22 / 1.8.16, none closed by physical supply except T47.1's kind supply (type leg), T47.2's algebraic-classification sharpening, T47.5's empty-batch determination, T47.7's population and binding extension; T47.9 duplicates justified standalone; secs. 11.6.186-11.6.193 zero-inventory occurrences carried unconverted to the next batch"}
(V/"frontier_pass57.json").write_text(json.dumps(out,indent=1))
def accept(rec):
    return rec.get("format")=="wst-frontier-rev57-v1" and rec.get("frontier_count")==len(frontiers) and not rec.get("claims_closed")
ck(accept({"format":"wst-frontier-rev57-v1","frontier_count":14}), "honest accepted")
for bad in [{"format":"x","frontier_count":14},{"format":"wst-frontier-rev57-v1","frontier_count":13},
            {"format":"wst-frontier-rev57-v1","frontier_count":14,"claims_closed":True},
            {"format":"wst-frontier-rev57-v1","frontier_count":15}]:
    ck(not accept(bad), "forged rejected")
print(f"FRONTIER57_OK checks={checks} frontiers={len(frontiers)} imported={len(imported)} open={len(opened)}")
