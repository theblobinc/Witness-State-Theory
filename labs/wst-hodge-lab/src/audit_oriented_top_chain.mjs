// Finite oriented top-chain incidence audit on sphere controls.
// Run: node src/audit_oriented_top_chain.mjs
// Controls are boundaries of standard simplices, NOT triangulations of
// the Fermat fourfold or complex projective spaces. No geometry claim.
const range=n=>Array.from({length:n},(_,i)=>i);
const del=(a,j)=>a.slice(0,j).concat(a.slice(j+1));
const sign=i=>i%2?-1:1;
function makeSphere(n,flip=false){
  const vertices=range(n+2);
  const tops=vertices.map((_,i)=>({vertices:del(vertices,i),orient:sign(i)*(flip&&i===0?-1:1)}));
  let occurrences=[],groups=new Map();
  for(let [i,t] of tops.entries()){
    if(![1,-1].includes(t.orient))throw Error("orientation unit");
    for(let j=0;j<t.vertices.length;j++){
      const f=del(t.vertices,j).join(",");
      const o={id:occurrences.length,top:i,localFace:j,face:f,weight:t.orient*sign(j)};
      occurrences.push(o);
      if(!groups.has(f))groups.set(f,[]);
      groups.get(f).push(o);
    }
  }
  const pairing=new Map();
  for(let [f,os] of groups){
    if(os.length!==2)throw Error("not a two-sided codimension-one face");
    pairing.set(os[0].id,os[1].id);pairing.set(os[1].id,os[0].id);
  }
  let reversals=0;
  for(let o of occurrences){
    const mate=occurrences[pairing.get(o.id)];
    if(pairing.get(mate.id)!==o.id||mate.id===o.id||mate.face!==o.face)
      throw Error("not a face-preserving fixed-point-free involution");
    if(o.weight===-mate.weight)reversals++;
  }
  const nonzero=[...groups.values()].filter(os=>os.reduce((s,o)=>s+o.weight,0)!==0).length;
  return {dimension:n,topSimplices:tops.length,codimensionOneFaces:groups.size,
    signedIncidences:occurrences.length,signReversals:reversals,nonzeroBoundaryFaces:nonzero};
}
const checks=[2,4,6,8].map(n=>{
  const good=makeSphere(n),bad=makeSphere(n,true);
  if(good.signReversals!==good.signedIncidences||good.nonzeroBoundaryFaces!==0)
    throw Error("sphere orientation cancellation");
  if(bad.nonzeroBoundaryFaces!==n+1||bad.signReversals===bad.signedIncidences)
    throw Error("flipped orientation negative control");
  return {...good,flippedNegativeControlNonzero:bad.nonzeroBoundaryFaces};
});
console.log(JSON.stringify({checks,
 totalTopSimplices:checks.reduce((s,r)=>s+r.topSimplices,0),
 totalFaces:checks.reduce((s,r)=>s+r.codimensionOneFaces,0),
 totalIncidences:checks.reduce((s,r)=>s+r.signedIncidences,0),
 allAgree:true},null,2));
