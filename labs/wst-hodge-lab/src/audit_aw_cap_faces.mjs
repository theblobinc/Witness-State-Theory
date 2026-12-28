// Exact finite Alexander-Whitney face and signed cap Leibniz audit.
// Run: node src/audit_aw_cap_faces.mjs
// This checks every vertex of the fixed simplex-category composites,
// and the formal coefficients of pairs of front/back restrictions.
// It is not a Lean compilation or actual cohomology/Thom theorem.
const results=[];
const range=(a,b)=>Array.from({length:b-a+1},(_,i)=>a+i);
const del=(a,i)=>a.slice(0,i).concat(a.slice(i+1));
const sgn=i=>i%2?-1:1;
for(let [p,n] of [[2,4],[2,6],[2,8],[4,8]]){
  let q=n-p,V=range(0,n),compChecks=0,pointChecks=0;
  let check=(x,y)=>{
    if(x.length!==y.length||x.some((v,i)=>v!==y[i]))throw Error("face identity");
    compChecks++;pointChecks+=x.length;
  };
  // Deleting vertex i up through p changes the front; the back starts at p+1.
  for(let i=0;i<=p;i++){
    let w=del(V,i);
    check(w.slice(0,p+1),del(V.slice(0,p+2),i));
    check(w.slice(p),V.slice(p+1));
  }
  // Later deletions leave front unchanged and delete from the original back.
  for(let i=p+1;i<=n;i++){
    let w=del(V,i);
    check(w.slice(0,p+1),V.slice(0,p+1));
    check(w.slice(p),del(V.slice(p),i-p));
  }
  // Shared overlap: final front deletion and initial back deletion.
  check(del(V.slice(0,p+2),p+1),V.slice(0,p+1));
  check(del(V.slice(p),0),V.slice(p+1));
  // Symbolic identity on the generator σ_n:
  // a cap ∂σ − δa cap σ = (-1)^p ∂(a cap σ).
  // A formally independent variable represents every a(front) × back.
  const accum=(M,f,b,c)=>{
    let key=JSON.stringify([f,b]),v=(M.get(key)||0)+c;
    if(v)M.set(key,v);else M.delete(key);
  };
  let lhs=new Map(),rhs=new Map();
  for(let j=0;j<=q;j++)accum(lhs,V.slice(0,p+1),del(V.slice(p),j),sgn(p)*sgn(j));
  for(let i=0;i<=n;i++){let w=del(V,i);accum(rhs,w.slice(0,p+1),w.slice(p),sgn(i))}
  for(let i=0;i<=p+1;i++)accum(rhs,del(V.slice(0,p+2),i),V.slice(p+1),-sgn(i));
  if(lhs.size!==rhs.size||[...lhs].some(([k,v])=>rhs.get(k)!==v))
    throw Error("symbolic cap differential");
  results.push({p,n,q,compChecks,pointChecks,uncancelledTerms:lhs.size,differentialIdentity:true});
}
console.log(JSON.stringify({results,
 totalCompositions:results.reduce((s,r)=>s+r.compChecks,0),
 totalPointChecks:results.reduce((s,r)=>s+r.pointChecks,0)},null,2));
