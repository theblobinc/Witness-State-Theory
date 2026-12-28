// Exact orientation check for dual blocks of oriented boundaries of simplices.
// This tests the signed-flag incidence identity, not singular/cellular comparison.
const bit=v=>1<<v;
const sign=k=>k%2?-1:1;
const vertices=(mask,n)=>Array.from({length:n},(_,v)=>v).filter(v=>mask&bit(v));
const permSign=a=>{let inv=0;for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)if(a[i]>a[j])inv++;return sign(inv)};
function* permutations(a){if(!a.length){yield [];return;} for(let i=0;i<a.length;i++)for(const b of permutations(a.filter((_,j)=>i!==j)))yield [a[i],...b];}
const add=(map,key,k)=>{const c=(map.get(key)||0)+k;if(c)map.set(key,c);else map.delete(key)};
const tests=[];
for(const [m,ps] of [[4,[0,1,2]],[6,[3,4]],[8,[4,5,6]]]){
  const n=m+2,full=(1<<n)-1,top=Array.from({length:n},(_,i)=>({mask:full^bit(i),orientation:sign(i)}));
  const cache=new Map();
  function dual(s){
    if(cache.has(s))return cache.get(s);
    const sv=vertices(s,n),chain=new Map();
    for(const {mask,orientation} of top){
      if((mask&s)!==s)continue;
      for(const added of permutations(vertices(mask^s,n))){
        let cur=s;const flag=[cur];
        for(const v of added){cur|=bit(v);flag.push(cur)}
        add(chain,flag.join(','),orientation*permSign([...sv,...added]));
      }
    }
    cache.set(s,chain);return chain;
  }
  for(const p of ps){
    let blocks=0,flags=0,deletions=0,rhsFlags=0,nonzeroTerms=0;
    for(let s=1;s<full;s++){
      if(vertices(s,n).length!==p+1)continue;
      const D=dual(s),lhs=new Map(),rhs=new Map();
      blocks++; flags+=D.size;
      for(const [key,c] of D){const a=key.split(',');for(let j=0;j<a.length;j++){
        add(lhs,a.filter((_,i)=>i!==j).join(','),c*sign(j));deletions++;
      }}
      for(let v=0;v<n;v++)if(!(s&bit(v))){
        const tau=s|bit(v);if(tau===full)continue;
        const i=vertices(tau,n).indexOf(v),k=sign(p+1)*sign(i),Dt=dual(tau);
        for(const [key,c] of Dt){add(rhs,key,k*c);rhsFlags++}
      }
      if(lhs.size!==rhs.size||[...lhs].some(([k,c])=>rhs.get(k)!==c))throw Error('dual incidence mismatch '+m+':'+p+':'+s);
      nonzeroTerms+=lhs.size;
    }
    tests.push({m,p,blocks,flags,deletions,rhsFlags,nonzeroTerms,passed:true})
  }
}
console.log(JSON.stringify({tests,totals:Object.fromEntries(['blocks','flags','deletions','rhsFlags','nonzeroTerms'].map(k=>[k,tests.reduce((s,t)=>s+t[k],0)]))},null,2));
