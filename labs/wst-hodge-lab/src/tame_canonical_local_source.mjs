// WST Hodge: canonical local tame-projection source tables.
// Run from the lab: node src/tame_canonical_local_source.mjs
// Optional compact input data for Lean generation:
//   node src/tame_canonical_local_source.mjs --emit --prime 2 --start 0 --stop 4
// --start/--stop form a half-open component range, not a qualification run.
// All code is math-only, read-only; no Lean execution, no external data.
//
// Proof of the additional cache compression, beyond disjoint factorization:
// for a free coordinate x=qw+pt+s mod 6, write b=qw+s=qu+pr mod 6
// by CRT, where p in {2,3}, q=6/p, u in Z/p, r in Z/q. Substitute
// t'=t+r. Then omega^(-a*t)=omega^(a*r)*omega^(-a*t'). Each local
// factor sum is a canonical signed sum at wild coordinate u, times the
// scalar omega^(a*r). Fixed sixth coordinate is unchanged and not summed.
// Products of local sums multiply the phases; no bad-prime division.
//
// A canonical local key consists of block function ID, ordered pairs of
// (tame frequency, wild coordinate), or (-1, fixed homogeneous phase) for
// a nonsummed coordinate. Output terms are [negative character exponent
// mod q, signed integer value]. The certificate expressions multiply
// canonical table values, row sign and omega^(phase); each gives one
// selected projected field entry. The orbit-pair F4->F2 ground conversion
// is explicitly checked against the actual manifest. Row permutation is
// recorded for downstream binding to the generated packed rank inputs;
// that kernel equality is not proved here.
//
// Input mathematical premises: exact integer blocks of
// nonlinear_block_period_independent.mjs, classical surface/cone lift
// and linear-plane topology, actual source row descriptors. No saved
// projected value is used to compute the canonical local sums.
//
// On the published full manifest, all 154 projected blocks and 149,562
// ground literals agree. Global canonical tables: p2 100 / 1,476 terms,
// p3 321 / 2,310 terms, total 421 / 3,786 signed terms. Whole literal DFT
// requires 5,830,970 terms. 122,307 field product/phase equalities and
// the ground-to-packed source binding still require kernel checks.
// This is a compact arithmetic certificate, not a qualification receipt.
//
// Published provenance (blob IDs): tame-block-rank.json a8f28264103c6be795b600a8d6dd3a9d5a6d1898;
// tame-block-lean-manifest.json 9e16580a19ed76f26c524fdf7a1679e32c0f0e2c;
// cone-completion.json 8188801a8db40171eb8c1aa766a6cf58730f22c8;
// translate-basis-certificate.json 5813d4b9e4a8c83b03a2bc29e2ffb8342f913638;
// nonlinear_block_period_independent.mjs fc99045ce181a382742e130c469c680a06af5ed5.

import {readFileSync} from "node:fs";
import {replay} from "./nonlinear_block_period_independent.mjs";

function runCanonical(data, blocks, opts={}){
 const manifest=data["tame-block-rank"],cone=data["cone-completion"],basis=data["translate-basis-certificate"],rankManifest=data["tame-block-lean-manifest"];
 const rows=basis.groups.flatMap(g=>g.translate_indices.map(t=>[g.family,g.permutation,t]));
 rows.push(["h2",null,null]);
 for(const n of ["orbit-enlargement","orbit-closure-3","new-family-search","contact-conic-search"]){
  const a=data[n]; rows.push(...(a.added_cycles??a.additional_rows??[]).map(d=>[d.family,d.permutation,d.translate_index]));
 }
 const familyBlocks={"aoki-shioda":["A","L",false],type3:["A","A",false],"cubic-triple-linear":["D","L",true],"cubic-triple-pair":["D","D",false],"aoki-diagonal":["A","D",false],"weighted-linear":["W","L",false],"aoki-weighted":["A","W",false],"diagonal-weighted":["D","W",false],"weighted-weighted":["W","W",false]};
 const mod=(x,m)=>(x%m+m)%m, idx=(a,b)=>a.reduce((x,y)=>x*b+y,0);
 const grid=(base,n)=>Array.from({length:base**n},(_,i)=>Array.from({length:n},(_,j)=>Math.floor(i/base**(n-1-j))%base));
 const parity=a=>a.reduce((s,x,i)=>s+a.slice(i+1).filter(y=>y<x).length,0)%2?-1:1;
 const side=e=>mod(e,12)===1?1:mod(e,12)===11?-1:0;
 const functions={...Object.fromEntries(Object.entries(blocks).map(([id,B])=>[id,x=>B[idx(x,6)]])),
  C:x=>cone.surface_periods[idx(x.slice(0,3).map(v=>mod(v-x[3]+1,6)),6)],
  d:x=>[1,-1,0,0,0,0][mod(x[0]-x[1],6)],
  "L-":x=>side(-1+2*(x[0]-x[1])),
  "L+":x=>side(1+2*(x[0]-x[1]))
 };
 const F4=[[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]];
 if(rows.length+cone.independent_orbit_words.length!==manifest.source_matrix_shape[0])throw Error("descriptor count");
 function descriptor(row){
  if(row>=rows.length){
   let order=[0,1,2,3,4,5],shift=[0,0,0,0,0,0],sign=1;
   for(let j of [...cone.independent_orbit_words[row-rows.length]].reverse()){
    if(j<5)shift[j]++;else if(j<10){let k=j-5;[order[k],order[k+1]]=[order[k+1],order[k]];[shift[k],shift[k+1]]=[shift[k+1],shift[k]];sign=-sign;}else throw Error("word");
   }
   return {sign,order,shift,parts:[["C",[0,1,2,5]],["d",[3,4]]]};
  }
  const [kind,p,t]=rows[row];
  if(kind==="h2")return {sign:0,order:[0,1,2,3,4,5],shift:[0,0,0,0,0,0],parts:[]};
  let z=(137*t+19)%7776,s=Array.from({length:5},(_,i)=>Math.floor(z/6**i)%6).concat(0);
  const order=[0,1,2,3,4,5].sort((i,j)=>p[i]-p[j]),shift=order.map(i=>s[i]);
  if(kind==="linear")return {sign:parity(p),order,shift,parts:[["L-",[0,1]],["L-",[2,3]],["L+",[5,4]]]};
  const [l,r,cycle]=familyBlocks[kind];
  return {sign:-parity(p),order,shift,parts:[[l,[0,1,2]],[r,cycle?[5,3,4]:[3,4,5]]]};
 }
 const desc=Array.from({length:manifest.source_matrix_shape[0]},(_,i)=>descriptor(i));
 let result={},certificate={};
 for(let p of (opts.prime?[opts.prime]:[2,3])){
  const q=6/p,ws=grid(p,5),root=p===2?[1,2,3]:[1,2];
  const mul=p===2?(a,b)=>F4[a][b]:(a,b)=>a*b%3,add=p===2?(a,b)=>a^b:(a,b)=>(a+b)%3;
  const crt=Array.from({length:6},(_,x)=>{
   const possibilities=grid(p,1).flatMap(([w])=>grid(q,1).map(([t])=>[w,t])).filter(([w,t])=>mod(q*w+p*t,6)===x);
   if(possibilities.length!==1)throw Error("CRT");
   return possibilities[0];
  });
  const all=new Map(),canonical=new Map(),tables=[],expressions=[];
  let allRaw=0,whole=0,fieldEntries=0,groundEntries=0,blockTotals=0,blockCanonicalTotals=0,largestBlock=0,largestLocal=0,blockCount=0;
  function sumPart(id,args,canon){
   let free=args.map(([a],i)=>a>=0?i:-1).filter(i=>i>=0),v=0,terms=[];
   for(let t of grid(q,free.length)){
    let x=args.map(([a,b])=>mod(a<0?b:canon?q*b:b,6)),phase=0;
    for(let k=0;k<free.length;k++){let j=free[k];phase-=args[j][0]*t[k];x[j]=mod(x[j]+p*t[k],6)}
    let a=mod(phase,q),signed=functions[id](x);
    if(!Number.isSafeInteger(signed))throw Error("signed factor");
    terms.push([a,signed]);v=add(v,mul(root[a],mod(signed,p)));
   }
   return {v,terms};
  }
  let start=opts.start??0,stop=opts.stop??manifest.primes[p].components.length;
  if(!Number.isInteger(start)||!Number.isInteger(stop)||start<0||stop>manifest.primes[p].components.length||start>=stop)throw Error("range");
  for(let ordinal=start;ordinal<stop;ordinal++){
   let c=manifest.primes[p].components[ordinal],cache=new Map(),ccache=new Map(),expr=[];
   let rm=rankManifest.modules.find(x=>x.prime===p&&x.component===ordinal);
   const pair=p===2&&c.orbit.length===2,M=c.ground_matrix,n=M.length;
   if(!rm||rm.dimension!==n||rm.row_permutation.length!==n||new Set(rm.row_permutation).size!==n||rm.row_permutation.some(x=>x<0||x>=n))throw Error("rank input row permutation");
   for(let [ri,row] of c.rows.entries())for(let [ci,col] of c.columns.entries()){
    let d=desc[row],a=c.character,w=ws[col],value=mod(d.sign,p),totalPhase=0,ids=[];
    fieldEntries++;whole+=q**5;
    for(let [id,pos]of d.parts){
     let args=pos.map(j=>d.order[j]===5?[-1,mod(d.shift[j],6)]:[a[d.order[j]],mod(q*w[d.order[j]]+d.shift[j],6)]);
     let phase=0,canonArgs=args.map(([a,b])=>{if(a<0)return[a,b];let [u,r]=crt[b];phase+=a*r;return[a,u]});
     phase=mod(phase,q);totalPhase=mod(totalPhase+phase,q);
     let key=JSON.stringify([id,args]),ckey=JSON.stringify([id,canonArgs]),free=pos.filter(j=>d.order[j]!==5),n=q**free.length;
     allRaw+=n;largestLocal=Math.max(largestLocal,n);
     if(!all.has(key))all.set(key,sumPart(id,args,false));
     if(!canonical.has(ckey)){
      let r=sumPart(id,canonArgs,true),b={id:tables.length,part:id,args:canonArgs,value:r.v,terms:r.terms};
      tables.push(b);canonical.set(ckey,b);
     }
     let b=canonical.get(ckey),transport=mul(root[phase],b.value);
     if(all.get(key).v!==transport)throw Error("CRT shift sign "+key);
     cache.set(key,n);ccache.set(ckey,n);ids.push(b.id);value=mul(value,b.value);
    }
    value=mul(value,root[totalPhase]);
    const ok=pair?M[2*ri][2*ci]===(value&1)&&M[2*ri+1][2*ci]===(value>>1)&&M[2*ri][2*ci+1]===(mul(value,2)&1)&&M[2*ri+1][2*ci+1]===(mul(value,2)>>1):M[ri][ci]===value;
    if(!ok)throw Error(JSON.stringify({p,ordinal,row,col,value}));
    groundEntries+=pair?4:1;
    if(opts.emit)expr.push({row,column:col,position:[ri,ci],sign:d.sign,phase:totalPhase,factors:ids,projected:value});
   }
   if(opts.emit)expressions.push({component:ordinal,character:c.character,pair,groundRowPermutation:rm.row_permutation,entries:expr});
   let local=[...cache.values()].reduce((s,n)=>s+n,0),canonLocal=[...ccache.values()].reduce((s,n)=>s+n,0);
   blockTotals+=local;blockCanonicalTotals+=canonLocal;largestBlock=Math.max(largestBlock,canonLocal);blockCount++;
  }
  result[p]={blockCount,fieldEntries,groundEntries,wholeDFTLiterals:whole,directLocalTerms:allRaw,perBlockCacheTerms:blockTotals,perBlockCanonicalCacheTerms:blockCanonicalTotals,globalRawUnique:all.size,globalRawTerms:[...all.values()].reduce((s,r)=>s+r.terms.length,0),globalCanonicalUnique:canonical.size,globalCanonicalTerms:tables.reduce((s,r)=>s+r.terms.length,0),largestCanonicalBlockTerms:largestBlock,largestLocal};
  if(opts.emit)certificate[p]={tables,expressions};
 }
 return {schema:"wst-hodge-tame-canonical-local-source/v1",report:result,allAgree:true,...(opts.emit?{certificate}:{})};
}
if(process.argv[1]?.endsWith("tame_canonical_local_source.mjs")){
 const args=process.argv.slice(2),opts={};
 for(let i=0;i<args.length;i++){
  const k=args[i];
  if(k==="--emit")opts.emit=true;
  else if(["--prime","--start","--stop"].includes(k)){
   const v=Number(args[++i]); if(!Number.isInteger(v))throw Error("invalid range argument");opts[k.slice(2)]=v;
  }else throw Error("unknown argument "+k);
 }
 if(opts.prime!==undefined&&![2,3].includes(opts.prime))throw Error("prime");
 if((opts.start!==undefined||opts.stop!==undefined)&&opts.prime===undefined)throw Error("range requires prime");
 const names=["tame-block-rank","tame-block-lean-manifest","cone-completion","translate-basis-certificate","orbit-enlargement","orbit-closure-3","new-family-search","contact-conic-search"];
 const data=Object.fromEntries(names.map(n=>[n,JSON.parse(readFileSync(new URL("../witnesses/"+n+".json",import.meta.url),"utf8"))]));
 console.log(JSON.stringify(runCanonical(data,replay(true).integerBlocks,opts),null,2));
}
export {runCanonical};
