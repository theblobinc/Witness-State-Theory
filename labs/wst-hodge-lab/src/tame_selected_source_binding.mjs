// Independent factorized source binding of the published tame block literals.
// Run from lab: node src/tame_selected_source_binding.mjs
// Classical source profiles: linear intersection signs; independently
// checked nonlinear integer blocks; explicit signed-cone surface lift.
// This is not the Lean source-binding proof or a new compiler receipt.
import { readFileSync } from "node:fs";
import { replay } from "./nonlinear_block_period_independent.mjs";
const read=n=>JSON.parse(readFileSync(new URL("../witnesses/"+n+".json",import.meta.url),"utf8"));
const blocks=replay(true).integerBlocks;
const manifest=read("tame-block-rank"), cone=read("cone-completion"), basis=read("translate-basis-certificate");
const rows=basis.groups.flatMap(g=>g.translate_indices.map(t=>[g.family,g.permutation,t]));
rows.push(["h2",null,null]);
for(const n of ["orbit-enlargement","orbit-closure-3","new-family-search","contact-conic-search"]){
 const a=read(n);rows.push(...(a.added_cycles??a.additional_rows??[]).map(d=>[d.family,d.permutation,d.translate_index]));
}
const familyBlocks={"aoki-shioda":["A","L",false],type3:["A","A",false],"cubic-triple-linear":["D","L",true],"cubic-triple-pair":["D","D",false],"aoki-diagonal":["A","D",false],"weighted-linear":["W","L",false],"aoki-weighted":["A","W",false],"diagonal-weighted":["D","W",false],"weighted-weighted":["W","W",false]};
const mod=(x,m)=>(x%m+m)%m, idx=(a,b)=>a.reduce((x,y)=>x*b+y,0);
const grid=(base,n)=>Array.from({length:base**n},(_,i)=>Array.from({length:n},(_,j)=>Math.floor(i/base**(n-1-j))%base));
const parity=a=>a.reduce((s,x,i)=>s+a.slice(i+1).filter(y=>y<x).length,0)%2?-1:1;
const side=e=>mod(e,12)===1?1:mod(e,12)===11?-1:0;
const mu4=[[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]];
if(rows.length+cone.independent_orbit_words.length!==manifest.source_matrix_shape[0])throw Error("descriptor count");
function descriptor(row){
 if(row>=rows.length){
   // Reverse recorded word action on the full six homogeneous labels.
   let order=[0,1,2,3,4,5], shift=[0,0,0,0,0,0], sign=1;
   for(let j of [...cone.independent_orbit_words[row-rows.length]].reverse()){
     if(j<5)shift[j]++;
     else{let k=j-5;[order[k],order[k+1]]=[order[k+1],order[k]];[shift[k],shift[k+1]]=[shift[k+1],shift[k]];sign=-sign;}
   }
   return {kind:"cone",sign,order,shift,parts:[
    [[0,1,2,5],x=>cone.surface_periods[idx(x.slice(0,3).map(v=>mod(v-x[3]+1,6)),6)]],
    [[3,4],x=>[1,-1,0,0,0,0][mod(x[0]-x[1],6)]]]};
 }
 const [kind,p,t]=rows[row];
 if(kind==="h2")return {kind,sign:0,order:[0,1,2,3,4,5],shift:[0,0,0,0,0,0],parts:[]};
 let z=(137*t+19)%7776,s=Array.from({length:5},(_,i)=>Math.floor(z/6**i)%6).concat(0);
 const order=[0,1,2,3,4,5].sort((i,j)=>p[i]-p[j]),shift=order.map(i=>s[i]);
 if(kind==="linear")return {kind,sign:parity(p),order,shift,parts:[
  [[0,1],x=>side(-1+2*(x[0]-x[1]))],[[2,3],x=>side(-1+2*(x[0]-x[1]))],[[5,4],x=>side(1+2*(x[0]-x[1]))]]};
 const [l,r,cycle]=familyBlocks[kind];
 return {kind,sign:-parity(p),order,shift,parts:[[[0,1,2],x=>blocks[l][idx(x,6)]],[cycle?[5,3,4]:[3,4,5],x=>blocks[r][idx(x,6)]]]};
}
const desc=Array.from({length:manifest.source_matrix_shape[0]},(_,i)=>descriptor(i));
let report={blocks:0,groundEntries:0,projectedEntries:0,byKind:{},byPrime:{}};
for(let p of [2,3]){
 const q=6/p, ws=grid(p,5),root=p===2?[1,2,3]:[1,2];
 const mul=p===2?(a,b)=>mu4[a][b]:(a,b)=>a*b%3, add=p===2?(a,b)=>a^b:(a,b)=>(a+b)%3;
 const localT=Object.fromEntries([0,1,2,3,4].map(n=>[n,grid(q,n)]));
 const before=report.groundEntries, beforeP=report.projectedEntries;
 function projectPart(d,part,a,w){
   const [positions,value]=part, free=positions.filter(j=>d.order[j]!==5);
   let out=0;
   for(const t of localT[free.length]){
    let phase=0,x=positions.map(j=>mod(d.shift[j],6));
    for(let k=0;k<free.length;k++){
      const j=free[k],i=d.order[j];
      phase+=a[i]*t[k];x[positions.indexOf(j)]=mod(q*w[i]+p*t[k]+d.shift[j],6);
    }
    out=add(out,mul(root[mod(-phase,q)],mod(value(x),p)));
   }
   return out;
 }
 for(const block of manifest.primes[p].components){
  const a=block.character,pair=p===2&&block.orbit.length===2, M=block.ground_matrix;
  for(let i=0;i<block.rows.length;i++){
   const d=desc[block.rows[i]], caches=d.parts.map(()=>new Map());
   for(let j=0;j<block.columns.length;j++){
    const w=ws[block.columns[j]];
    let v=mod(d.sign,p);
    for(let k=0;k<d.parts.length;k++){
      const part=d.parts[k], key=part[0].map(z=>d.order[z]===5?0:w[d.order[z]]).join("");
      if(!caches[k].has(key))caches[k].set(key,projectPart(d,part,a,w));
      v=mul(v,caches[k].get(key));
    }
    const ok=pair?M[2*i][2*j]===(v&1)&&M[2*i+1][2*j]===(v>>1)&&M[2*i][2*j+1]===(mul(v,2)&1)&&M[2*i+1][2*j+1]===(mul(v,2)>>1):M[i][j]===v;
    if(!ok)throw Error(JSON.stringify({p,a,row:block.rows[i],column:block.columns[j],kind:d.kind,v}));
    report.projectedEntries++;report.groundEntries+=pair?4:1;
    report.byKind[d.kind]=(report.byKind[d.kind]||0)+(pair?4:1);
   }
  }
  report.blocks++;
 }
 report.byPrime[p]={groundEntries:report.groundEntries-before,projectedEntries:report.projectedEntries-beforeP};
}
console.log(JSON.stringify({...report,allAgree:true},null,2));
