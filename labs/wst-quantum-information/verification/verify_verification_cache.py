from wsqit.verification_cache import verified_bytes,clear,stats,independent_replay,MAX_ENTRIES
calls=[]
@verified_bytes
def v(b):
    calls.append(b)
    if b==b"invalid":raise ValueError("invalid")
    return True
clear()
assert v(b"a") and v(bytes(bytearray(b"a")))
assert len(calls)==1 and stats()["hits"]==1
with independent_replay():
    assert v(b"a") and v(b"b")
assert len(calls)==3 and stats()["entries"]==1
assert v(b"b") and len(calls)==4
for _ in range(2):
    try:v(b"invalid")
    except ValueError:pass
    else:raise AssertionError("invalid")
assert calls.count(b"invalid")==2
@verified_bytes
def other(b):return False
assert other(b"a") is False
for i in range(MAX_ENTRIES+5):assert v(str(i).encode())
assert stats()["entries"]<=MAX_ENTRIES
clear();assert stats()["entries"]==0
print("exact-byte cache, verifier separation, independent bypass, failure rejection and bounded eviction")
