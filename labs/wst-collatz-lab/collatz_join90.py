import hashlib
p1=open("/datastore2/xavi-wg/math/collatz_lean76_p1.txt","rb").read()
p2=open("/datastore2/xavi-wg/math/collatz_lean76_p2.txt","rb").read()
data=p1+b"\n"+p2 if not p1.endswith(b"\n") else p1+p2
open("/datastore2/xavi-wg/math/collatz_lean76.py","wb").write(data)
print("JOINED sha256", hashlib.sha256(data).hexdigest(), "bytes", len(data))
