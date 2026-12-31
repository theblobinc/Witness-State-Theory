#!/usr/bin/env python3
"""F1 first-crossing descent extension — work_id collatz-f1-descent-extension-20261231.

Semantics EXACTLY as the lab's probe.py (collatzspeed-20261230) traj/do_verify:
accelerated odd map x -> (3x+1) / 2^v2(3x+1); first crossing = first k with
2^A > 3^k (A = sum of v2 steps); a start FAILS if x_k >= n at its first
crossing. Range: odd n in [3, 1162349] (B = 1,162,350), sharded:
  shard1 = [3, 581175]  (290,587 starts)   shard2 = [581177, 1162349] (290,587)
Each node runs the compiled C verifier on its own shard and the exact Python
verify on the OTHER shard (independent cross-node / cross-implementation
recomputation). Extension interval (999999, 1162350] = odd [1000001, 1162349]
is subtotalled separately by both implementations.
"""
import sys, os, json, time, subprocess, hashlib, socket

C_SRC = r"""
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned __int128 u128;
static int v2u(u128 v){ int a=0; while((v&1)==0){ v>>=1; a++; } return a; }
int main(int argc, char**argv){
    unsigned long long lo=strtoull(argv[1],0,10), hi=strtoull(argv[2],0,10);
    unsigned long long slo=strtoull(argv[3],0,10), shi=strtoull(argv[4],0,10);
    if((lo&1)==0) lo++; if((hi&1)==0) hi--;
    long long cnt=0, subcnt=0, subfail=0; int maxk=0; unsigned long long argmax=0;
    int submaxk=0; unsigned long long subargmax=0;
    long long nfail=0, nbord=0; int first=1;
    printf("{\"failures\":[");
    for(unsigned long long n=lo;n<=hi;n+=2){
        u128 x=(u128)n; unsigned A=0; int k=0; u128 P=1; int crossed=0;
        while(k<1000000){
            u128 v=3*x+1; int a=v2u(v); A+=(unsigned)a; k++; x=v>>a;
            if(k<=80){ P*=3; if(A<128 && (((u128)1<<A)>P)){ crossed=1; } }
            else {
                long double thr=(long double)k*1.58496250072115618165L;
                if((long double)A>thr){ crossed=1; if(fabsl((long double)A-thr)<0.005L && nbord<1000) nbord++; }
            }
            if(crossed) break;
        }
        cnt++;
        int fail = !(x < (u128)n);
        if(k>maxk){ maxk=k; argmax=n; }
        if(fail) nfail++;
        if(n>=slo && n<=shi){ subcnt++; if(fail) subfail++; if(k>submaxk){ submaxk=k; subargmax=n; } }
        if(fail && nfail<=100){ printf("%s[%llu,%d,%u]", first?"":",", n, k, A); first=0; }
        if(n==hi) break;
    }
    printf("],\"starts_checked\":%lld,\"fail_count\":%lld,\"max_first_crossing_k\":%d,\"argmax_n\":%llu,"
           "\"sub_starts\":%lld,\"sub_fail_count\":%lld,\"sub_max_k\":%d,\"sub_argmax_n\":%llu,"
           "\"borderline_flagged\":%lld}\n", cnt, nfail, maxk, argmax, subcnt, subfail, submaxk, subargmax, nbord);
    return 0;
}
"""

def v2(m):
    return (m & -m).bit_length() - 1

def traj(n, cap=1000000):
    x = n; A = 0; k = 0
    while k < cap:
        a = v2(3 * x + 1); A += a; k += 1; x = (3 * x + 1) >> a
        if (1 << A) > 3 ** k:
            return k, A, x
    return None, A, x

def py_verify(lo, hi):
    bad = []; maxk = 0; argmax = None; cnt = 0
    n = lo
    while n <= hi:
        k, A, x = traj(n)
        cnt += 1
        if k is not None and k > maxk: maxk = k; argmax = n
        if not (x < n): bad.append([n, k, A, x])
        n += 2
    return dict(starts_checked=cnt, failures=bad, max_first_crossing_k=maxk, argmax_n=argmax)

CONTROLS = {703: (51, 83, 157), 1055: (50, 82, 157), 1407: (51, 84, 157),
            2111: (50, 83, 157), 4591: (41, 65, 4541)}

def main():
    share_root, outdir, node = sys.argv[1], sys.argv[2], sys.argv[3]
    own = (int(sys.argv[4]), int(sys.argv[5]))
    other = (int(sys.argv[6]), int(sys.argv[7]))
    ext = (1000001, 1162349)
    t0 = time.time()
    build = "/tmp/f1build-" + node
    os.makedirs(build, exist_ok=True)
    cpath = os.path.join(build, "f1verify.c")
    with open(cpath, "w") as f: f.write(C_SRC)
    csha = hashlib.sha256(C_SRC.encode()).hexdigest()
    exe = os.path.join(build, "f1verify")
    comp = subprocess.run(["/usr/bin/gcc", "-O3", "-o", exe, cpath, "-lm"],
                          capture_output=True, text=True)
    if comp.returncode != 0:
        receipt = dict(node=node, error="gcc failed", stderr=comp.stderr[-2000:])
        with open(os.path.join(outdir, "receipt-%s.json" % node), "w") as f:
            json.dump(receipt, f)
        return
    t1 = time.time()
    run = subprocess.run([exe, str(own[0]), str(own[1]), str(ext[0]), str(ext[1])],
                         capture_output=True, text=True)
    t2 = time.time()
    cout = json.loads(run.stdout)
    c_shard = dict(range=[own[0], own[1]], starts_checked=cout["starts_checked"],
                   failures=cout["failures"],
                   fail_count=cout["fail_count"], max_first_crossing_k=cout["max_first_crossing_k"],
                   argmax_n=cout["argmax_n"], borderline_flagged=cout["borderline_flagged"],
                   seconds=round(t2 - t1, 3), rc=run.returncode)
    ext_c = dict(starts_checked=cout["sub_starts"], fail_count=cout["sub_fail_count"],
                 max_first_crossing_k=cout["sub_max_k"], argmax_n=cout["sub_argmax_n"])
    t3 = time.time()
    py_other = py_verify(other[0], other[1])
    t4 = time.time()
    ext_py = None
    if other[0] <= ext[0] and ext[1] <= other[1]:
        ext_py = py_verify(ext[0], ext[1])
        ext_py = dict(starts_checked=ext_py["starts_checked"], fail_count=len(ext_py["failures"]),
                      failures=ext_py["failures"], max_first_crossing_k=ext_py["max_first_crossing_k"],
                      argmax_n=ext_py["argmax_n"])
    controls = {}
    for n, exp in CONTROLS.items():
        got = traj(n)
        controls[str(n)] = dict(expected=list(exp), got=list(got), match=(tuple(got) == exp))
    receipt = dict(work_id="collatz-f1-descent-extension-20261231", node=node,
                   hostname=socket.gethostname(), c_source_sha256=csha,
                   c_shard=c_shard, ext_subtotal_c=ext_c,
                   py_crosscheck_other_shard=dict(range=[other[0], other[1]], **py_other,
                                                  seconds=round(t4 - t3, 3)),
                   ext_subtotal_py=ext_py, controls=controls,
                   total_seconds=round(time.time() - t0, 3))
    with open(os.path.join(outdir, "receipt-%s.json" % node), "w") as f:
        json.dump(receipt, f, indent=1)
    with open(os.path.join(outdir, "DONE-%s" % node), "w") as f:
        f.write("done\n")

if __name__ == "__main__":
    if "--detach" in sys.argv:
        sys.argv.remove("--detach")
        outdir = sys.argv[2]
        pid = os.fork()
        if pid > 0:
            print(json.dumps({"detached_pid": pid}))
            sys.exit(0)
        os.setsid()
        log = open(os.path.join(outdir, "driver-%s.log" % sys.argv[3]), "w")
        sys.stdout = log; sys.stderr = log
    main()
