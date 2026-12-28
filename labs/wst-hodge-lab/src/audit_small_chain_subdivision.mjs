// Exact affine simplex chain control: ordered barycenters encoded by nonempty
// original face masks. Repeated vertices are retained (unnormalized chains).
const sign=i=>i%2?-1:1;
const add=(M,k,c)=>{let v=(M.get(k)||0)+c;if(v)M.set(k,v);else M.delete(k)};
const plus=(M,N,c=1)=>{for(const[k,v]of N)add(M,k,c*v);return M};
const singleton=a=>new Map([[a.join(','),1]]);
const empty=()=>new Map();
const del=(a,i)=>a.slice(0,i).concat(a.slice(i+1));
const boundary=M=>{
  let out=empty();
  for(const[k,c]of M){const a=k.split(',').map(Number);if(a.length===1)continue;for(let i=0;i<a.length;i++)add(out,del(a,i).join(','),sign(i)*c)}
  return out;
};
const cone=(b,M)=>new Map([...M].map(([k,c])=>[b+','+k,c]));
const same=(M,N)=>M.size===N.size&&[...M].every(([k,c])=>N.get(k)===c);
const sc=new Map(),hc=new Map();
function subdiv(a){
  const key=a.join(',');if(sc.has(key))return sc.get(key);
  let M;
  if(a.length===1)M=singleton(a);
  else {let z=empty();for(let i=0;i<a.length;i++)plus(z,subdiv(del(a,i)),sign(i)); M=cone(a.reduce((s,v)=>s|v,0),z)}
  sc.set(key,M);return M;
}
function homBoundary(a){
  let z=empty();if(a.length>1)for(let i=0;i<a.length;i++)plus(z,hom(del(a,i)),sign(i));return z;
}
function hom(a){
  const key=a.join(',');if(hc.has(key))return hc.get(key);
  let M=empty();
  if(a.length>1){const z=plus(plus(new Map(subdiv(a)),singleton(a),-1),homBoundary(a),-1); M=cone(a.reduce((s,v)=>s|v,0),z)}
  hc.set(key,M);return M;
}
const checks=[];
for(let n=0;n<=6;n++){
  const a=Array.from({length:n+1},(_,i)=>1<<i);
  const S=subdiv(a),H=hom(a),Sbd=empty();
  if(n>0)for(let i=0;i<a.length;i++)plus(Sbd,subdiv(del(a,i)),sign(i));
  const lhs=plus(boundary(H),homBoundary(a)),rhs=plus(new Map(S),singleton(a),-1);
  if(!same(boundary(S),Sbd)||!same(lhs,rhs))throw Error('chain identity '+n);
  checks.push({n,subdivisionTerms:S.size,homotopyTerms:H.size,chainMap:true,chainHomotopy:true});
}
let nestedPairs=0;
const card=x=>{let c=0;while(x){c+=x&1;x>>=1}return c};
for(let n=1;n<=8;n++){
  const full=(1<<(n+1))-1;
  for(let g=1;g<=full;g++)for(let f=(g-1)&g;f;f=(f-1)&g){
    const a=card(f),b=card(g);
    // ||b_F-b_G||² = (b-a)/(a*b) for standard orthonormal vertices.
    // The original squared diameter is 2.
    if((b-a)*(n+1)**2>2*n*n*a*b)throw Error('mesh bound '+n);
    nestedPairs++;
  }
}
console.log(JSON.stringify({checks,subdivisionTerms:checks.reduce((s,x)=>s+x.subdivisionTerms,0),homotopyTerms:checks.reduce((s,x)=>s+x.homotopyTerms,0),nestedPairs,allPassed:true},null,2));
