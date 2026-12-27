"""Bounded process-local memoization of successful immutable wire checks.

Cache keys are exact bytes and verifier identity, not digest-only matches.
Exceptions and unsuccessful results are never cached. No disk or cross-process
trust, no cached mutable parsed objects. Disable or clear for independent replay.
"""
from collections import OrderedDict
from functools import wraps
from threading import RLock
from contextvars import ContextVar
from contextlib import contextmanager

MAX_BYTES=16*1024*1024
MAX_ENTRIES=128
_cache=OrderedDict()
_lock=RLock()
_size=0
_hits=0
_misses=0
_enabled=ContextVar("wsqit_verification_cache_enabled",default=True)

def clear():
    global _size,_hits,_misses
    with _lock:
        _cache.clear();_size=0;_hits=0;_misses=0

def stats():
    with _lock:return {"entries":len(_cache),"bytes":_size,"hits":_hits,"misses":_misses}

@contextmanager
def independent_replay():
    token=_enabled.set(False)
    try:yield
    finally:_enabled.reset(token)

def verified_bytes(fn):
    @wraps(fn)
    def check(raw):
        global _size,_hits,_misses
        if not _enabled.get() or type(raw) is not bytes or len(raw)>MAX_BYTES:return fn(raw)
        k=(fn,raw)
        with _lock:
            if k in _cache:
                _cache.move_to_end(k);_hits+=1;return True
            _misses+=1
        out=fn(raw)
        if out is True:
            with _lock:
                if k not in _cache:
                    while _cache and (_size+len(raw)>MAX_BYTES or len(_cache)>=MAX_ENTRIES):
                        old,_=_cache.popitem(last=False);_size-=len(old[1])
                    _cache[k]=True;_size+=len(raw)
        return out
    return check
