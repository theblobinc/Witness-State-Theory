# SPDX-License-Identifier: MIT OR Apache-2.0
"""Read-only recovery classification across the local ledger and PG anchor.
No rollback, replay, permission grant or automatic repair.
"""
from . import wg_representation_contract_v1 as t
from .wg_arp_postgres_head_v1 import _require_idle
from .wg_arp_release_checkpoint_v1 import _snapshot_locked
from .wg_arp_release_consumption_v1 import _ready
from .wg_arp_release_custody_v1 import _checkpoint

def reconcile(conn,local_conn,*,ledger_ref,expected_anchor_ref,max_records=4096):
    _require_idle(conn)
    _ready(local_conn)
    if not all(t.ref_ok(x) for x in (ledger_ref,expected_anchor_ref)):raise ValueError("recovery_reference")
    with conn.transaction():
        row=conn.execute("SELECT checkpoint_ref,sequence FROM xavi_ingress_anchor_v1 WHERE ledger_ref=%s FOR UPDATE",(ledger_ref,)).fetchone()
        if row is None:raise ValueError("unknown_ledger")
        if row[0]!=expected_anchor_ref:raise ValueError("recovery_anchor_changed")
        # Inspect the local ledger under a reader transaction while the PG head
        # is locked. This is not atomic across independent database authorities.
        local_conn.execute("BEGIN")
        try:
            current,entries=_snapshot_locked(local_conn,ledger_ref=ledger_ref,max_records=max_records,with_entries=True)
            if row[1]>0:
                history=conn.execute("SELECT receipt_ref,payload FROM xavi_ingress_anchor_history_v1 WHERE ledger_ref=%s AND sequence=%s",(ledger_ref,row[1])).fetchone()
                if history is None:raise ValueError("recovery_history_missing")
                payload=history[1]
                if payload.get("receipt_ref")!=history[0] or t.commit("INGRESS-ANCHOR-COMMIT",t.canon({k:v for k,v in payload.items() if k!="receipt_ref"}))!=history[0] or payload.get("ledger_ref")!=ledger_ref or payload.get("sequence")!=row[1] or payload.get("successor_ref")!=row[0]:raise ValueError("recovery_history_integrity")
            pending=None
            if current["record_count"]==row[1] and current["checkpoint_ref"]==row[0]:
                status="aligned"
            elif current["record_count"]==row[1]+1:
                # The sorted checkpoint does not encode insertion order. Locate
                # a unique append by reconstructing the pinned predecessor.
                # Bound recovery work separately from normal checkpoint size.
                if len(entries)>1024:raise ValueError("recovery_scan_budget")
                matches=[entry for i,entry in enumerate(entries) if _checkpoint(ledger_ref,entries[:i]+entries[i+1:])["checkpoint_ref"]==row[0]]
                if len(matches)==1:
                    status="local_append_pending_anchor";pending={"challenge_ref":matches[0][0],"consumption_ref":matches[0][1]}
                else:status="divergence_requires_custody_review"
            else:status="divergence_requires_custody_review"
            local_conn.commit()
        except BaseException:
            local_conn.rollback();raise
        body={"schema":"xavi-wg/ingress-anchor-recovery/v1","ledger_ref":ledger_ref,"anchor_ref":row[0],"anchor_sequence":row[1],"local_checkpoint_ref":current["checkpoint_ref"],"local_record_count":current["record_count"],"status":status,"pending":pending,"mutation_performed":False,"external_pins_authenticated_here":False,"atomic_cross_database_snapshot":False,"production_authority":False}
        return dict(body,receipt_ref=t.commit("INGRESS-ANCHOR-RECOVERY",t.canon(body)))
