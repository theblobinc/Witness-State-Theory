import re, json, sys
red = open('/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/w2b-sieve-20261231/REDUCTION.lean').read()
m = re.search(r'def H1 : Prop :=\s*∀ r : ℕ, r ∈ \(\[(.*?)\] : List ℕ\)', red, re.S)
h1 = [int(x) for x in m.group(1).split(',')]
def getlist(p):
    t = open(p).read()
    mm = re.search(r': List Nat := \[(.*?)\]', t, re.S)
    return [int(x) for x in mm.group(1).split(',')]
A = getlist('/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/w2b-sieve-20261231/SieveStep8192T19ShardA.lean')
B = getlist('/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/w2b-sieve-20261231/SieveStep8192T19ShardB.lean')
def step(n): return n//2 if n % 2 == 0 else 3*n+1
def least(r):
    vals=[]; n=r
    for i in range(22): vals.append(n); n=step(n)
    for t in range(1,22):
        par=[v%2 for v in vals[:t]]; e=par.count(0); o=par.count(1)
        if e<=13 and 3**o<2**e: return (t,e,o)
    return None
T = A+B
res = {
 'h1_count': len(h1), 'h1_unique': len(set(h1)),
 'shardA_count': len(A), 'shardB_count': len(B),
 'tranche_count': len(T), 'tranche_unique': len(set(T)),
 'tranche_subset_of_h1': set(T) <= set(h1),
 'shards_disjoint': not (set(A) & set(B)),
 'least_witnesses_all': sorted(set(least(r) for r in T)),
 'all_145_least': sorted(set(least(r) for r in h1)),
 't21_count_in_h1': sum(1 for r in h1 if least(r)[0]==21),
}
print(json.dumps(res, indent=1))
assert res['h1_count']==145 and res['tranche_count']==60 and res['tranche_subset_of_h1'] and res['shards_disjoint'] and res['least_witnesses_all']==[(19,12,7)]
print('TRANCHE CHECK PASS')
