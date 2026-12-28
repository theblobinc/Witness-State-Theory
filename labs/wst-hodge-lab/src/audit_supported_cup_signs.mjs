// Exact ordered-front/back Alexander-Whitney cup signs and reassociation.
// Maps are symbolic coefficients keyed by ordered vertex restrictions.
const rng=(a,b)=>Array.from({length:b-a+1},(_,i)=>a+i),del=(a,i)=>a.slice(0,i).concat(a.slice(i+1)),sgn=i=>i%2?-1:1;
const add=(M,a,c)=>{let k=JSON.stringify(a),v=(M.get(k)||0)+c;if(v)M.set(k,v);else M.delete(k)};
const eq=(a,b)=>a.size===b.size&&[...a].every(([k,v])=>b.get(k)===v);
const checked=[];
for(const [p,q,r] of [[2,2,0],[2,2,2],[2,2,4],[2,4,2],[4,2,2],[4,4,0]]){
  let n=p+q+1,V=rng(0,n),lhs=new Map(),rhs=new Map();
  // δ(a cup b)(σ)
  for(let i=0;i<=n;i++){let w=del(V,i);add(lhs,[w.slice(0,p+1),w.slice(p)],sgn(i))}
  // δa cup b + (-1)^p a cup δb
  for(let i=0;i<=p+1;i++)add(rhs,[del(V.slice(0,p+2),i),V.slice(p+1)],sgn(i));
  for(let j=0;j<=q+1;j++)add(rhs,[V.slice(0,p+1),del(V.slice(p),j)],sgn(p+j));
  if(!eq(lhs,rhs))throw Error('cup differential');
  // b cap (a cap σ) = (a cup b) cap σ
  let W=rng(0,p+q+r),back=W.slice(p),front=W.slice(0,p+q+1);
  let sequential=[W.slice(0,p+1),back.slice(0,q+1),back.slice(q)];
  let combined=[front.slice(0,p+1),front.slice(p),W.slice(p+q)];
  if(JSON.stringify(sequential)!==JSON.stringify(combined))throw Error('cap associativity');
  checked.push({p,q,r,leibnizTerms:n+1,uncancelledCoefficients:lhs.size,capAssociativity:true,cupLeibniz:true});
}
console.log(JSON.stringify({checked,totalBoundaryTerms:checked.reduce((s,x)=>s+x.leibnizTerms,0),allPassed:true},null,2));
