import fs from 'node:fs';
// Adapted from the lab's nonlinear_block_period_independent.mjs (parallel session).
// Adds distinct explicit cone determinants and optional complete profile output.
// WST Hodge lab: independent exact nonlinear primitive signed-period replay.
// Run: node nonlinear_block_period_independent.mjs
// Scope: checks arithmetic equivalence of full six-variable determinant and
// closed three-variable block formulas for nine actual nonlinear seed equations.
// It does NOT prove the geometric residue/Betti comparison or Lean qualification.
// The published source equations used for the independent reconstruction:
// cycle_certificates.py f19d2eec6288d8c1364510845f060598f26250b1
// contact_conic_cycles.py 4d1f6174edb2cc244dc14f099377fccb32de7cde
// cubic_pair_cycles.py 9cb3612f18dc71929fdf8f9dad049109f92cee11
// vanishing_periods.py 0087ce8c836060535f9af5fe291d8fe9ea8c7a42
// fourfold_cold_replay.py c1531076457dffc2f29837c62a0f8760f3d37d37
// Source blob IDs are provenance, not a geometric proof. No imports or files.
//
// For a split factorization F=qg+ph+(s+it)(s-it), the determinant
// of interleaved (q,g,p,h,s+it,s-it) is -2i J(q,g,s)J(p,h,t).
// The full normalized period weight contributes i/(48*6^5). Each
// block Gamma factor is scaled by 3, yielding block denominator
// 9*24*6^5, with the factor 3 in cubic-triple-pair absorbed by sqrt3
// in both block Jacobians. The code compares every label including sign.
//
function replay(target=null){
  // Exact arithmetic in Z[mu,k], mu^4-mu^2+1=0, k^3=2.
  const zero=()=>Array(12).fill(0);
  const K=(i=0,n=1)=>{let a=zero();a[i]=n;return a};
  const plus=(a,b)=>a.map((x,i)=>x+b[i]),scale=(a,k)=>a.map(x=>x*k);
  const eq=(a,b)=>a.every((x,i)=>x===b[i]);
  function mul(a,b){
    let x=Array.from({length:5},()=>Array(7).fill(0));
    for(let i=0;i<12;i++)if(a[i])for(let j=0;j<12;j++)if(b[j])
      x[(i>>2)+(j>>2)][(i%4)+(j%4)]+=a[i]*b[j];
    if(x.flat().some(v=>!Number.isSafeInteger(v)))throw Error("unsafe field multiplication");
    for(let i=4;i>=3;i--)for(let j=0;j<7;j++)x[i-3][j]+=2*x[i][j];
    for(let i=0;i<3;i++)for(let j=6;j>=4;j--){x[i][j-2]+=x[i][j];x[i][j-4]-=x[i][j]}
    if(x.flat().some(v=>!Number.isSafeInteger(v)))throw Error("unsafe field reduction");
    return x.slice(0,3).flatMap(a=>a.slice(0,4));
  }
  function power(a,n){let p=K();for(let i=0;i<n;i++)p=mul(p,a);return p}
  const mu=K(1),k=K(4),u=power(k,2),I=power(mu,3),R=plus(scale(mu,2),scale(I,-1)),zeta=power(mu,2),roots=Array.from({length:6},(_,i)=>power(zeta,i));
  if(!eq(mul(R,R),K(0,3)))throw Error("sqrt3");
  // Six-variable polynomial exponents are packed in base 16, no carry
  // because the degrees used by the factor identities and Jacobians are small.
  const pvar=i=>new Map([[1<<(4*i),K()]]),pc=a=>new Map([[0,a]]);
  const pscale=(A,b)=>new Map([...A].map(([e,a])=>[e,mul(a,b)]).filter(([e,a])=>a.some(Boolean)));
  const pn=A=>pscale(A,K(0,-1));
  function padd(...ps){
    let out=new Map();
    for(let p of ps)for(let [e,a] of p){
      let b=plus(out.get(e)||zero(),a);
      if(b.some(Boolean))out.set(e,b);else out.delete(e);
    }
    return out;
  }
  function pm(A,B,cap=16){
    let out=new Map();
    for(let [e,a] of A)for(let [f,b] of B){
      const exps=Array.from({length:6},(_,i)=>((e>>(4*i))&15)+((f>>(4*i))&15));
      if(exps.some(n=>n>=16))throw Error("polynomial exponent overflow");
      if(cap!==16&&exps.some(n=>n>cap))continue;
      let key=e+f,v=plus(out.get(key)||zero(),mul(a,b));
      if(v.some(Boolean))out.set(key,v);else out.delete(key);
    }
    return out;
  }
  function pp(A,n){let p=pc(K());for(let i=0;i<n;i++)p=pm(p,A);return p}
  function derivative(P,i){let out=new Map();for(let[e,v]of P){let n=(e>>(4*i))&15;if(n)out.set(e-(1<<(4*i)),scale(v,n))}return out}
  const xyz=Array.from({length:6},(_,i)=>pvar(i));
  // Actual equation factors, independent from the closed block Jacobians below.
  function qA(a,b,d){let A=pp(a,2),B=pscale(pm(b,d),k);return [padd(A,pn(B)),padd(pp(A,2),pm(A,B),pp(B,2)),padd(pp(b,3),pp(d,3))]}
  function qD(a,b,d){let [A,B,C]=[a,b,d].map(x=>pp(x,2));return [padd(A,B,C),padd(pp(A,2),pp(B,2),pp(C,2),pn(pm(A,B)),pn(pm(A,C)),pn(pm(B,C))),pscale(pm(pm(a,b),d),R)]}
  function qW(a,b,d){let A=pp(a,2),V=padd(pscale(pp(b,2),u),pp(d,2));return [padd(A,V),padd(pp(A,2),pn(pm(A,V)),pp(V,2)),pscale(pm(b,padd(pp(b,2),pscale(pp(d,2),k))),mul(I,R))]}
  function linear(a,b){let v=pscale(b,mu);return[padd(a,pn(v)),padd(...Array.from({length:6},(_,j)=>pm(pp(a,5-j),pp(v,j))))]}
  function pair(s,t,factor=K()){let it=pscale(t,I);return [padd(s,it),pscale(padd(s,pn(it)),factor)]}
  function* permutations(a){if(!a.length){yield [];return}for(let i=0;i<a.length;i++)for(let p of permutations(a.filter((_,j)=>j!==i)))yield[a[i],...p]}
  const P6=[...permutations([0,1,2,3,4,5])];
  function sign(p){let n=0;for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++)if(p[i]>p[j])n++;return n%2?-1:1}
  // Full independent determinant expansion (720 permutations), reduced in
  // the Jacobian quotient x_i^5=0. It does not call the block formulas.
  function det(rows){
    let M=rows.map(p=>xyz.map((_,i)=>derivative(p,i))),out=new Map();
    for(let p of P6){
      let t=pc(K(0,sign(p)));
      for(let i=0;i<6&&t.size;i++)t=pm(t,M[i][p[i]],4);
      out=padd(out,t);
    }
    return out;
  }
  function equalPoly(A,B){return A.size===B.size&&[...A].every(([e,v])=>B.has(e)&&eq(v,B.get(e)))}
  const [a,b,d,e,f,h]=xyz, [qa,ga,sa]=qA(a,b,d),[qd,gd,sd]=qD(a,b,d),[qw,gw,sw]=qW(a,b,d), [ra,ha,ta]=qA(e,f,h),[rd,hd,td]=qD(e,f,h),[rw,hw,tw]=qW(e,f,h),[rl,hl]=linear(f,h),[cl,chl]=linear(e,f);
  const cases=[
    ["aoki-shioda",[[qa,ga],pair(sa,pp(e,3)),[rl,hl]],"A","L",false],
    ["type3",[[qa,ga],[ra,ha],pair(sa,ta)],"A","A",false],
    ["cubic-triple-linear",[[qd,gd],[cl,chl],pair(sd,pp(h,3))],"D","L",true],
    ["cubic-triple-pair",[[qd,gd],[rd,hd],pair(pm(pm(a,b),d),pm(pm(e,f),h),K(0,3))],"D","D",false],
    ["aoki-diagonal",[[qa,ga],[rd,hd],pair(sa,td)],"A","D",false],
    ["weighted-linear",[[qw,gw],[rl,hl],pair(sw,pp(e,3))],"W","L",false],
    ["aoki-weighted",[[qa,ga],[rw,hw],pair(sa,tw)],"A","W",false],
    ["diagonal-weighted",[[qd,gd],[rw,hw],pair(sd,tw)],"D","W",false],
    ["weighted-weighted",[[qw,gw],[rw,hw],pair(sw,tw)],"W","W",false]
  ];
  // Separate three-variable Gamma factors multiplied by 3. Since the
  // block character sums to 9, the only sorted triples are those here.
  const gamma3tab={"135":K(0,6),"144":mul(power(k,5),R),"225":mul(power(k,4),R),"234":scale(R,2),"333":K(0,3)};
  const WW=scale(mul(I,R),12);
  // Explicit closed block Jacobians, all coefficients in the same field.
  // A: 18*a*k*(a^2+k*b*c)*(c^3-b^3).
  // D: 12*sqrt3*(B-A)*(C-A)*(C-B), A=a^2 etc.
  // W: 12*i*sqrt3*a*c*(V-A)*(b^2-k*c^2), V=k^2*b^2+c^2.
  // L: linear pair in (b,c), cubic a^3 in singleton a.
  // For cubic-triple-pair, sqrt3 on both D blocks absorbs complement 3.
  const block={
    "A":[[[3,0,3],scale(k,18)],[[3,3,0],scale(k,-18)],[[1,1,4],scale(u,18)],[[1,4,1],scale(u,-18)]],
    "D":[[[2,4,0],scale(R,12)],[[4,2,0],scale(R,-12)],[[4,0,2],scale(R,12)],[[2,0,4],scale(R,-12)],[[0,2,4],scale(R,12)],[[0,4,2],scale(R,-12)]],
    "L":Array.from({length:5},(_,j)=>[[2,4-j,j],scale(power(mu,j+1),18)]),
    "W":[[[1,4,1],mul(WW,u)],[[1,2,3],scale(WW,-1)],[[3,2,1],scale(WW,-1)],[[3,0,3],mul(WW,k)]]
  };
  function profile(P){
    let table=P.map(([e,v])=>{
      let a=e.map(n=>n+1),w=mul(v,gamma3tab[[...a].sort().join("")]);
      for(let i of a)w=mul(w,plus(roots[i],K(0,-1)));
      return[a,roots.map(q=>mul(w,q))];
    });
    return Array.from({length:216},(_,n)=>{
      let g=[Math.floor(n/36),Math.floor(n/6)%6,n%6];
      return table.reduce((v,[a,t])=>plus(v,t[a.reduce((s,x,i)=>s+x*g[i],0)%6]),zero());
    });
  }
  const profiles=Object.fromEntries(Object.entries(block).map(([k,v])=>[k,profile(v)]));
  const fullDEN=27*48*6**5,blockDEN=9*24*6**5;
  // Six-variable Gamma factors independently use the full six-count
  // formula, rather than multiplying the two three-variable tables.
  function fullWeight(a){
    let n=Array(6).fill(0);a.forEach(x=>n[x]++);
    let e=-n[1]+4*n[5]+3*n[4],f=n[1]-n[4]-n[5];
    if(a.reduce((s,x)=>s+x,0)!==18||e<0||f<-3||f>3||2*n[1]+n[2]-n[4]-2*n[5])throw Error("Gamma");
    let v=mul(I,scale(mul(power(k,e),power(R,Math.abs(f))),3**(3+Math.min(f,0))));
    for(let x of a)v=mul(v,plus(roots[x],K(0,-1)));
    return v;
  }
  let output={},signedProfiles={};const F=padd(...xyz.map(x=>pp(x,6)));
  for(let [name,pairs,left,right,cycle]of cases){
    if(!equalPoly(padd(...pairs.map(([f,g])=>pm(f,g))),F))throw Error(name+" factor identity");
    let P=det(pairs.flat()),table=[...P].map(([key,v])=>{
      let a=xyz.map((_,i)=>((key>>(4*i))&15)+1);
      return[a,roots.map(r=>mul(mul(v,fullWeight(a)),r))];
    });
    let hist={},profile=[];
    for(let n=0;n<7776;n++){
      let g=[Math.floor(n/1296),Math.floor(n/216)%6,Math.floor(n/36)%6,Math.floor(n/6)%6,n%6,0],v=zero();
      for(let[a,t]of table){
        let phase=a.reduce((s,x,i)=>s+x*g[i],0)%6,w=t[phase];
        for(let i=0;i<12;i++)v[i]+=w[i];
      }
      if(v.some(x=>!Number.isSafeInteger(x)))throw Error("unsafe period sum");
      // cubic-triple-linear right block is (x5,x3,x4), a cyclic
      // permutation of (x3,x4,x5), not a transposition.
      let l=36*g[0]+6*g[1]+g[2],r=cycle?6*g[3]+g[4]:36*g[3]+6*g[4],w=mul(profiles[left][l],profiles[right][r]);
      if(v.slice(1).some(Boolean)||w.slice(1).some(Boolean)||v[0]%fullDEN||w[0]%blockDEN||v[0]/fullDEN!==w[0]/blockDEN)
        throw Error(JSON.stringify({name,g,v,w}));
      let x=v[0]/fullDEN;hist[x]=(hist[x]||0)+1;profile.push(x);
    }
    output[name]={det_terms:P.size,compared:7776,hist};signedProfiles[name]=profile;
  }
  const report={total:Object.values(output).reduce((s,r)=>s+r.compared,0),allAgree:true,output};
  if(!target)return report;
  // Reconstruct the explicit E and four surface families, then embed the
  // surface coordinate x3 into mu^10*x5, leaving the vertex x3,x4.
  // Independent full six-variable determinant and Gamma evaluator for every
  // distinct cone descriptor. No saved D, division, or surface lift input.
  const [x,y,t,z]=xyz;
  const c0=mul(k,power(mu,8)),u0=mul(c0,c0),p0=mul(I,R),k0=scale(R,-1),b0=mul(p0,c0);
  const R0=padd(pscale(pp(z,2),u0),pscale(pm(x,z),b0),pscale(pp(x,2),K(0,-2)));
  const P0=padd(pscale(pp(z,3),p0),pscale(pm(x,pp(z,2)),scale(u0,-3)),pscale(pm(pp(x,2),z),scale(b0,-2)),pscale(pp(x,3),K(0,3)));
  const B0=padd(R0,pscale(pp(t,2),u0)),Q0=padd(pp(y,2),B0);
  const A0=padd(pp(y,4),pn(pm(B0,pp(y,2))),pp(B0,2));
  const odd=pscale(pm(t,padd(pscale(R0,c0),pp(t,2))),k0);
  const surfaces={E:[[Q0,A0],[padd(P0,odd),padd(P0,pn(odd))]],
                  line:[linear(x,y),linear(t,z)]};
  for(let [name,[q,g,s]] of [["aoki",qA(x,y,t)],["diagonal",qD(x,y,t)],["weighted",qW(x,y,t)]])
    surfaces[name]=[[q,g],pair(s,pp(z,3))];
  const embed=(poly,p)=>new Map([...poly].map(([key,v])=>{
    let ex=p.map(i=>(key>>(4*i))&15);
    return [ex[0]+16*ex[1]+256*ex[2]+(1<<20)*ex[3],mul(v,power(mu,(10*ex[3])%12))];
  }));
  const cache={};
  function cone(kind,p){
    const key=kind+":"+p.join("");
    if(cache[key])return cache[key];
    const pairs=surfaces[kind].map(pair=>pair.map(f=>embed(f,p))).concat([linear(xyz[3],xyz[4])]);
    if(!equalPoly(padd(...pairs.map(([f,g])=>pm(f,g))),F))throw Error("cone equation "+key);
    const D=det(pairs.flat());
    const table=[...D].map(([key,v])=>{
      let a=xyz.map((_,i)=>((key>>(4*i))&15)+1);
      return[a,roots.map(r=>mul(mul(v,fullWeight(a)),r))];
    });
    let profile=[];
    for(let n=0;n<7776;n++){
      let g=[Math.floor(n/1296),Math.floor(n/216)%6,Math.floor(n/36)%6,Math.floor(n/6)%6,n%6,0],v=zero();
      for(let[a,t]of table){
        let phase=a.reduce((s,x,i)=>s+x*g[i],0)%6,w=t[phase];
        for(let i=0;i<12;i++){v[i]+=w[i];if(!Number.isSafeInteger(v[i]))throw Error("unsafe cone sum");}
      }
      if(v.slice(1).some(Boolean)||v[0]%fullDEN)throw Error("nonintegral cone "+key);
      profile.push(v[0]/fullDEN);
    }
    return cache[key]={det_terms:D.size,profile};
  }
  cone("E",[0,1,2,3]);
  for(let t of target.shift_terms)cone(t.kind,t.permutation);
  return {...report,signedProfiles,coneProfiles:cache};

}

const target=process.argv[2]?JSON.parse(fs.readFileSync(process.argv[2],'utf8')):null;
console.log(JSON.stringify(replay(target)));

