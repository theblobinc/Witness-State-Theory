lines = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/Work027.lean", "rb").read().split(b"\n")
for i in range(1990, 1995):
    print(i + 1, repr(lines[i][:200]))
blk = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/block027.txt", "rb").read()
print("block starts:", repr(blk[:80]))
print("block has /- inside comment region:", blk.count(b"/-"), blk.count(b"-/"))
