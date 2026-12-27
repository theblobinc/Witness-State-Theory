// Factorized tame source projection from signed integer nonlinear profiles.
// Run: node src/tame_factorized_seed_projection.mjs
// This compares direct finite sums with products of two block sums; it is
// arithmetic evidence, not kernel qualification or the full minor binding.
import { replay } from "./nonlinear_block_period_independent.mjs";
const blocks=replay(true).integerBlocks;
const families=[
 ["aoki-shioda","A","L",false],["type3","A","A",false],
 ["cubic-triple-linear","D","L",true],["cubic-triple-pair","D","D",false],
 ["aoki-diagonal","A","D",false],["weighted-linear","W","L",false],
 ["aoki-weighted","A","W",false],["diagonal-weighted","D","W",false],
 ["weighted-weighted","W","W",false]
];
const descriptors=[
 {order:[0,1,2,3,4,5],shift:[0,0,0,0,0,0]},
 {order:[2,5,1,4,0,3],shift:[1,3,5,2,4,0]},
 {order:[5,4,3,2,1,0],shift:[5,2,1,4,3,0]}
];
const grid=(base,n)=>Array.from({length:base**n},(_,i)=>Array.from({length:n},(_,j)=>Math.floor(i/base**(n-1-j))%base));
const mod=(x,m)=>(x%m+m)%m;
const idx=(a,b)=>a.reduce((x,y)=>x*b+y,0);
const parity=a=>a.reduce((s,x,i)=>s+a.slice(i+1).filter(y=>y<x).length,0)%2?-1:1;
const mul4=[[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]];
let result={pairs:0,entries:0,normSlices:0};
for(const p of [2,3]){
 const q=6/p,ws=grid(p,5),ts=grid(q,5),as=ts;
 const add=p===2?(a,b)=>a^b:(a,b)=>(a+b)%3;
 const mul=p===2?(a,b)=>mul4[a][b]:(a,b)=>a*b%3;
 const rt=p===2?[1,2,3]:[1,2];
 const weights=as.map(a=>ts.map(t=>rt[mod(-a.reduce((s,x,i)=>s+x*t[i],0),q)]));
 const all=grid(6,5);
 for(const [name,left,right,cyclic] of families)for(const d of descriptors){
  const A=d.order.slice(0,3), B=cyclic?[d.order[5],d.order[3],d.order[4]]:d.order.slice(3);
  const sign=-parity(d.order), shifted=(g,i)=>mod(g[i]+d.shift[i],6);
  const value=g=>sign*blocks[left][idx(A.map(i=>shifted(g,i)),6)]*blocks[right][idx(B.map(i=>shifted(g,i)),6)];
  // Signed geometric profile (the earlier replay proves the seed value).
  // Verify each norm relation on the full row before comparison.
  for(let i=0;i<5;i++)for(const h of grid(6,4)){
    let s=0;for(let g=0;g<6;g++){let k=h.slice();k.splice(i,0,g);s+=value([...k,0])}
    if(s!==0)throw Error("norm "+name);result.normSlices++;
  }
  const source=all.map(g=>mod(value([...g,0]),p));
  const V=ws.map(w=>ts.map(t=>source[idx(w.map((x,i)=>mod(q*x+p*t[i],6)),6)]));
  function factor(coords,kind){
    const free=coords.filter(i=>i!==5), localT=grid(q,free.length), cache=new Map();
    return (a,w)=>{
      const key=free.map(i=>a[i]).join("")+":"+free.map(i=>w[i]).join("");
      if(cache.has(key))return cache.get(key);
      let out=0;
      for(const t of localT){
        let g=Array(6).fill(0), phase=0;
        for(let j=0;j<free.length;j++){let i=free[j];g[i]=mod(q*w[i]+p*t[j],6);phase+=a[i]*t[j]}
        const z=mod(blocks[kind][idx(coords.map(i=>shifted(g,i)),6)],p);
        out=add(out,mul(rt[mod(-phase,q)],z));
      }
      cache.set(key,out);return out;
    };
  }
  const FA=factor(A,left),FB=factor(B,right);
  for(let ai=0;ai<as.length;ai++)for(let wi=0;wi<ws.length;wi++){
    let direct=0;for(let j=0;j<ts.length;j++)direct=add(direct,mul(weights[ai][j],V[wi][j]));
    let separate=mul(mod(sign,p),mul(FA(as[ai],ws[wi]),FB(as[ai],ws[wi])));
    if(direct!==separate)throw Error(JSON.stringify({p,name,d,ai,wi,direct,separate}));
    result.entries++;
  }
  result.pairs++;
 }
}
console.log(JSON.stringify({...result,allAgree:true},null,2));
