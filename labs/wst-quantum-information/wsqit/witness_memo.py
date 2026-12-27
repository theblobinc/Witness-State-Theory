"""Contraction-local exact witness memoization, never reference-value caching.

The cache is optional, bounded and scoped to one execution. Canonical bytes
are cached, not mutable wire dictionaries. No hashes alone establish equality.
"""
import json
from collections import OrderedDict
from .edge_witness import _function_wire,_raw
MAX_ENTRIES=4096
MAX_WIRE_BYTES=8*1024*1024
class WitnessMemo:
    def __init__(self,entries=MAX_ENTRIES,wire_bytes=MAX_WIRE_BYTES):
        if type(entries) is not int or not 1<=entries<=MAX_ENTRIES or type(wire_bytes) is not int or not 1<=wire_bytes<=MAX_WIRE_BYTES:
            raise ValueError("memo limits")
        self.entries=entries;self.wire_bytes=wire_bytes
        self._types=OrderedDict();self._wire=OrderedDict();self._normalized=OrderedDict()
        self._interned=OrderedDict();self._products=OrderedDict()
        self.bytes=0;self.hits={"type":0,"wire":0,"normalized":0,"intern":0,"product":0}
    def _remember(self,cache,key,value):
        cache[key]=value
        if len(cache)>self.entries:cache.popitem(last=False)
        return value
    def intern(self,w):
        # Full carrier and witness equality; occurrence identity is external.
        key=(type(w),w)
        if key in self._interned:
            self.hits["intern"]+=1;self._interned.move_to_end(key);return self._interned[key]
        return self._remember(self._interned,key,w)
    def multiply(self,a,b):
        # Ordered full operands, not their collapsed values or digests.
        key=(type(a),a,type(b),b)
        if key in self._products:
            self.hits["product"]+=1;self._products.move_to_end(key);return self._products[key]
        return self._remember(self._products,key,a*b)
    def classify(self,w):
        if w in self._types:
            self.hits["type"]+=1;self._types.move_to_end(w);return self._types[w]
        return self._remember(self._types,w,w.zero_type())
    def normalize(self,cls,expr,point):
        # Expression structure, full carrier type and point. No collapse,
        # numerical approximation or leading-term equivalence.
        key=(cls,expr,point)
        if key in self._normalized:
            self.hits["normalized"]+=1;self._normalized.move_to_end(key);return self._normalized[key]
        return self._remember(self._normalized,key,self.intern(cls(expr,point)))
    def wire(self,w):
        if w in self._wire:
            self.hits["wire"]+=1;self._wire.move_to_end(w);return json.loads(self._wire[w])
        raw=_raw(_function_wire(w))
        if len(raw)<=self.wire_bytes:
            while self._wire and (len(self._wire)>=self.entries or self.bytes+len(raw)>self.wire_bytes):
                _,old=self._wire.popitem(last=False);self.bytes-=len(old)
            self._wire[w]=raw;self.bytes+=len(raw)
        return json.loads(raw)
