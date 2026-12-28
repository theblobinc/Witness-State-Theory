# AS-06: whole-trace value-representative compaction

## Statement and algorithm

For the positive, bounded integer machine with exact division, read-before-write
semantics, equal source registers and destination aliasing allowed, a legal program
can be translated to a legal program of no greater instruction count preserving
the set of ever produced values (including starting values). No fixed final
register identities are assumed: this is a whole-program candidate for the Prize
verifier, where successful target coverage is permanent. It is not directly a
local-window replacement with fixed live-out register constraints.

Simulate the original register array G and maintain a separate physical array P
for the candidate, initially identical to G. Maintain the invariant that every
defined value in G is available somewhere in P, not necessarily at the same
register index or with the same multiplicity.

For each original instruction, compute its result z using the original values
x,y; update G as specified. If z is already available in P, emit nothing.
Otherwise select a physical representative for each distinct defined value in
the post-step G except z. There are at most R−1 such values for an R-register
machine, so a physical register k outside these representatives exists. Use the
physical indices of x and y (both available by the pre-step invariant) and emit
the original operation into k. k may coincide with a source, because both sources
are read before overwrite. All chosen post-step representatives remain available,
and k now holds z. This proves the invariant inductively. Arithmetic guards are
unchanged because the same concrete operand values are used. If z was already
available, it had necessarily been a starting value or a prior candidate result,
so skipping its write does not lose target coverage. Every emitted operation
produces an original result, and every original result has occurred in the
candidate by that point; the ever-produced sets are equal. At most one candidate
instruction is emitted per original instruction.

This procedure can preserve extra physical values no longer present in G;
subsequent coincident results can be skipped. Choosing which nonrepresentative
slot to overwrite affects opportunities to retain such extra values, not
soundness. This is a concrete constructive consequence of value-set quotient
and register-alias semantics; it is not a claim of global optimality or novelty
priority.

## Reproducible bounded synthetic test

The following standalone JavaScript uses only small exact integers (value limit
100, three registers). It checks a specific duplicate-production example, then
100 deterministic legal 20-instruction traces against an independent replay.
The fixed generator and iteration order produced 737 removed instructions out
of 2000, with all originally seen values retained. Synthetic results are not a
Prize-incumbent gain. For actual puzzle magnitudes use exact integer arithmetic
rather than JavaScript Number.

```js
// SPDX-License-Identifier: MIT
const L=100,R=3;
const calc=(o,a,b)=>o==="+"?a+b:o==="-"?a-b:
  o==="*"?a*b:b&&a%b===0?a/b:0;
function replay(s,p){
  let r=[...s],seen=new Set(r.filter(x=>x));
  for(const [o,a,b,d] of p){
    if(r[a]==null||r[b]==null)throw Error("undef");
    let z=calc(o,r[a],r[b]);
    if(z<1||z>L)throw Error("illegal");
    r[d]=z;seen.add(z);
  }
  return {r,seen};
}
function compress(s,p){
  let g=[...s],a=[...s],out=[];
  for(const [o,i,j,d] of p){
    let x=g[i],y=g[j],z=calc(o,x,y);g[d]=z;
    if(!a.includes(z)){
      let keep=new Set(g.filter(v=>v!=null&&v!==z)
        .map(v=>a.indexOf(v)));
      let k=a.findIndex((_,i)=>!keep.has(i));
      let u=a.indexOf(x),v=a.indexOf(y);
      if(k<0||u<0||v<0)throw Error("lift");
      out.push([o,u,v,k]);a[k]=z;
    }
    if(g.some(v=>v!=null&&!a.includes(v)))throw Error("availability");
  }
  return out;
}
let s=[2,3,null],
    p=[["+",0,1,2],["+",1,0,0],["*",0,2,2]],
    q=compress(s,p);
if(q.length!==2||!replay(s,q).seen.has(25))throw Error("example");
let n=0,total=0,saved=0,seed=17;
function rng(){seed=(1664525*seed+1013904223)>>>0;return seed}
for(let i=0;i<100;i++){
  let r=[...s],p=[];
  for(let j=0;j<20;j++){
    let all=[];
    for(let a=0;a<R;a++)for(let b=0;b<R;b++)
      if(r[a]!=null&&r[b]!=null)
        for(let o of ["+","-","*","/"]){
          let z=calc(o,r[a],r[b]);
          if(z>=1&&z<=L)
            for(let d=0;d<R;d++)all.push([o,a,b,d,z]);
        }
    let x=all[rng()%all.length];p.push(x.slice(0,4));r[x[3]]=x[4];
  }
  let q=compress(s,p), A=replay(s,p).seen,B=replay(s,q).seen;
  if(A.size!==B.size||[...A].some(x=>!B.has(x)))throw Error("coverage");
  n++;total+=p.length;saved+=p.length-q.length;
}
if(n!==100||total!==2000||saved!==737)throw Error("receipt");
console.log({q,n,total,saved});
```

Compact syntax with register indices 0–47 has at most 15n+1 bytes for n
instructions, so it remains below the Prize cell limit for n≤4096. Use the
actual exact arithmetic verifier on both original and candidate before entering
the existing candidate/collector flow. No incumbent change or external
submission follows from this proof.
