"""Opt-in cross-record expression candidate reuse.

Stored nodes are hints. Every published/admitted record must pass uncached
canonical replay through Store.put. No trusted cache or changed worker receipt.
"""
from . import functional_expression_graph as expr
from . import task_expression_evidence as task
from .expression_object_store import Store,load,key

class CandidateLookup:
    def __init__(self,store):
        if not isinstance(store,Store):raise TypeError("local store required")
        self.store=store;self.hits=0;self.misses=0
    def __call__(self,domain,definition):
        ident=expr.digest({"profile":expr.PROFILE,"domain":domain,"definition":definition})
        row=self.store.db.execute("SELECT payload FROM nodes WHERE id=?",(key(ident),)).fetchone()
        if row is None:
            self.misses+=1
            return None
        o=load(row[0]);n=o["node"]
        if o["domain"]!=domain or n["id"]!=ident or n["definition"]!=definition:
            raise ValueError("cached definition mismatch")
        self.hits+=1
        return n["value"]

def admit_expression(store,sources,steps,outputs):
    lookup=CandidateLookup(store)
    with store.transaction(False):
        raw=expr.record(sources,steps,outputs,candidate_lookup=lookup)
    ident=store.put(raw)
    return raw,{"record_digest":ident,"candidate_hits":lookup.hits,"candidate_misses":lookup.misses,"uncached_admission":True}

def admit_completion(store,completion):
    lookup=CandidateLookup(store)
    with store.transaction(False):
        raw=task.completion_evidence(completion,candidate_lookup=lookup)
    ident=store.put(raw)
    return raw,{"record_digest":ident,"candidate_hits":lookup.hits,"candidate_misses":lookup.misses,"uncached_admission":True}
