# AS06: exact alternate-source dependency slicing (2026-12-27)

**Status:** proved transformation under the Elf Calculator verifier semantics; synthetic check only, no prize improvement or submission claim. A follow-up live sample was blocked by MCP timeout.

Assume positive bounded integer register values; operations +, -, *, exact /; operands read before destination overwrite and may coincide. Coverage is permanent, including initial targets. Given a legal original trace, record its pre-instruction values and the latest original writer ID of every defined register (initial values have ID -1). Mark the first birth of each target absent initially. Scan the trace backwards. For each marked instruction, choose any exact operation and pair of registers from its original pre-state yielding its original output, and mark each chosen operand's latest writer (if noninitial). Keep only marked instructions with these alternative source pairs and original destination. A greedy selection minimizes the number of distinct newly marked writer IDs, but need not be globally optimal.

**Proof.** By reverse closure every chosen source's latest original writer is retained, or its source is initial. In the retained trace, no original write to that register intervenes between the chosen latest writer (or start) and the instruction in question; any removed write is necessarily earlier. By induction each retained write has its original output, so both read operands have original values; exact operation legality, positivity, value bound and all required first target births follow. No new writes are inserted. Score cannot increase. Confirm compact byte cap with the actual verifier, since source register encodings can change. If fixed final physical assignments are additionally required, mark their latest writes too; the contest has no such requirement.

Unlike plain dependency slicing, sources themselves may change. Example starting registers [1,2,3], target 6: write r0=r0+r2=4; then r0=r0+r1=6. Replace the second with r0=r2+r2, drop the first. This is two instructions to one. The original source-dependency slice needs both.

For efficient enumeration, build a map from pre-state values to candidate register IDs. For each known x and desired z test y=z-x (sum), y=x-z (difference), y=z/x if exact (product), y=x/z if exact (division), also reversed ordered pairs. Only positive y in the map are eligible. Equal-value registers may have different writer obligations, so preserve their alternatives when choosing dependency cost.

## Reproducible finite synthetic test

Run in JavaScript. This deliberately small brute-force enumerator is independent of contest data. The deterministic 100×20 legal traces all verified; total 2000 to 671 instructions, 100 improved. Gains include ordinary slicing and are NOT a measured improvement over next-use caching. The strict toy above independently demonstrates the extra capability.

```js
let seed=314;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function op(o,a,b){return o=='+'?a+b:o=='-'?a-b:o=='*'?a*b:a%b===0?a/b:NaN}
const ops=['+','-','*','/'];
function slice(S,T,P){
  let R=S.slice(),W=R.map(()=>-1),hist=[],need=new Set(),seen=new Set(S);
  for(let i=0;i<P.length;i++){
    let [o,a,b,d]=P[i],z=op(o,R[a],R[b]);
    hist.push([R.slice(),W.slice(),z]);
    if(T.has(z)&&!seen.has(z))need.add(i);
    seen.add(z);R[d]=z;W[d]=i;
  }
  let out=[];
  for(let i=P.length-1;i>=0;i--){
    if(!need.has(i))continue;
    let [r,w,z]=hist[i],best=P[i],cost=3;
    for(let a=0;a<r.length;a++)for(let b=0;b<r.length;b++)for(let o of ops){
      if(op(o,r[a],r[b])!==z)continue;
      let c=new Set([w[a],w[b]].filter(j=>j>=0&&!need.has(j))).size;
      if(c<cost){cost=c;best=[o,a,b,P[i][3]]}
    }
    for(const j of [w[best[1]],w[best[2]]])if(j>=0)need.add(j);
    out.push(best);
  }
  return out.reverse();
}
function V(S,T,P){
  let R=S.slice(),seen=new Set(S);
  for(let [o,a,b,d] of P){
    let z=op(o,R[a],R[b]);
    if(!Number.isInteger(z)||z<=0||z>1000)return false;
    R[d]=z;seen.add(z);
  }
  return [...T].every(z=>seen.has(z))
}
let totals=[0,0],improved=0;
for(let k=0;k<100;k++){
  let S=[1,2,3,4,5,6],R=S.slice(),P=[],T=new Set();
  for(let i=0;i<20;i++){
    let a,b,d,o,z;
    do{a=rnd(6);b=rnd(6);d=rnd(6);o=ops[rnd(4)];z=op(o,R[a],R[b])}
    while(!Number.isInteger(z)||z<=0||z>1000);
    P.push([o,a,b,d]);R[d]=z;if(i%3==0)T.add(z);
  }
  let Q=slice(S,T,P);
  if(!V(S,T,P)||!V(S,T,Q))throw Error("invalid");
  totals[0]+=P.length;totals[1]+=Q.length;improved+=Q.length<P.length;
}
console.log({totals,improved,synthetic:slice([1,2,3],new Set([6]),[['+',0,2,0],['+',0,1,0]])});
// {totals:[2000,671], improved:100, synthetic:[["*",1,2,0]]}
```

Next experiment: only after checking peer ownership, apply on a small copy of the independently verified next-use cache candidate, compare to it with the actual verifier and retain only valid per-row improvements. No incumbent modification or external submission.
