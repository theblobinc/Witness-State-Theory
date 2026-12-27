"""Warm-plan CPU benchmark of modular image calculation, not full certificate admission."""
import random,time,statistics,json,socket
from wsqit.modular_polynomial import image as schoolbook,PRIMES
from wsqit.modular_ntt import image as ntt
def run():
    rng=random.Random(91824);p=PRIMES[0];rows=[]
    for n in (4,8,16,32,64,128,129):
        a=tuple((rng.randrange(-10000,10000),rng.randrange(-10000,10000)) for _ in range(n))
        b=tuple((rng.randrange(-10000,10000),rng.randrange(-10000,10000)) for _ in range(n))
        expected=schoolbook(a,b,p);assert ntt(a,b,p)==expected
        timings={"schoolbook":[],"ntt":[]}
        for rep in range(9):
            order=(("schoolbook",schoolbook),("ntt",ntt))
            if rep%2:order=order[::-1]
            for name,fn in order:
                start=time.perf_counter_ns();r=fn(a,b,p);elapsed=(time.perf_counter_ns()-start)/1000
                assert r==expected;timings[name].append(elapsed)
        rows.append({"terms":n,**{k:round(statistics.median(v),2) for k,v in timings.items()}})
    return {"host":socket.gethostname(),"prime":p,"reps":9,"unit":"microseconds","results":rows}
if __name__=="__main__":print(json.dumps(run(),sort_keys=True))
