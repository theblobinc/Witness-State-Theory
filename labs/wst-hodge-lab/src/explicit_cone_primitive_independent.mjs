// WST Hodge lab -- independent explicit cone primitive signed-period replay.
// Run from lab root: node src/explicit_cone_primitive_independent.mjs witnesses
// Only Node standard libraries are used. No writes or network.
//
// Classical comparison premises (not proved by this script): Villaflor Loyola
// arXiv:1812.03964 Thm 1.1; BFLV JHEP06(2024)046 Eq 2.27; Degtyarev-Shimada
// arXiv:1405.4683 Thm 2.2. Surface convention is -S_- (negative of the
// inverse-action Pham generator), whereas fourfold code uses S_-.
// The surface factor weight is -Gamma/root sum/(4*6^4*pi^2).
// Cone embedding x3 -> mu^10*x5 gives differential phase mu^(10*a3),
// equal to zeta^(a0+a1+a2) because surface character sum is 12.
// The extra pair (x3-mu*x4) and Gamma reflection give the first difference,
// with first-three-label shift +1. Hence lift(v)(g)=v(g0+1,g1+1,g2+1)
// * (delta_{g4-g3,0}-delta_{g4-g3,-1}).
//
// Replay independently constructs explicit E, actual equation factors for
// 37 shift terms (compared to their recorded 74 defining polynomials),
// full 4x4 and 6x6 determinants, all term lifts, the signed degree-zero
// base cone and each of the 45 orbit words. Base primitive row SHA matches
// the public explicit-spanning-replay manifest. It does not recheck the
// plane column, entire 2293x2606 source matrix, or exact minor chunks.
// The underlying nine nonlinear seed arithmetic check is also included.
// These are exact arithmetic comparisons, not a Lean qualification.
//
// Published JSON input blob provenance:
// divisor-equation-target.json 5da53d82616194939f93622666fd3528814414a7
// cone-completion.json 8188801a8db40171eb8c1aa766a6cf58730f22c8
// explicit-spanning-replay.json d147c5b06d963c24e43d1b93c1db91c462b31600
import {readFileSync} from "node:fs";
import {join} from "node:path";
import {createHash} from "node:crypto";

function hashInt64(row) {
  const bytes=Buffer.alloc(row.length*8);
  row.forEach((x,i)=>bytes.writeBigInt64LE(BigInt(x),i*8));
  return createHash("sha256").update(bytes).digest("hex");
}
function replay(target,cert,explicit,hashInt64){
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
  let output={};const F=padd(...xyz.map(x=>pp(x,6)));
  for(let [name,pairs,left,right,cycle]of cases){
    if(!equalPoly(padd(...pairs.map(([f,g])=>pm(f,g))),F))throw Error(name+" factor identity");
    let P=det(pairs.flat()),table=[...P].map(([key,v])=>{
      let a=xyz.map((_,i)=>((key>>(4*i))&15)+1);
      return[a,roots.map(r=>mul(mul(v,fullWeight(a)),r))];
    });
    let hist={};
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
      let x=v[0]/fullDEN;hist[x]=(hist[x]||0)+1;
    }
    output[name]={det_terms:P.size,compared:7776,hist};
  }
  
  function keyOf(e){return e.reduce((s,x,i)=>s+(x<<(4*i)),0)}
  function exps(key,n=6){return Array.from({length:n},(_,i)=>(key>>(4*i))&15)}
  const [sx,sy,st,sz]=xyz;
  const c0=mul(k,power(mu,8)),uu=mul(c0,c0),p0=mul(I,R),b0=mul(p0,c0),ks=scale(R,-1);
  const Rq=padd(pscale(pp(sz,2),uu),pscale(pm(sx,sz),b0),pscale(pp(sx,2),K(0,-2)));
  const Pq=padd(pscale(pp(sz,3),p0),pscale(pm(sx,pp(sz,2)),scale(uu,-3)),pscale(pm(pp(sx,2),sz),scale(b0,-2)),pscale(pp(sx,3),K(0,3)));
  const Bq=padd(Rq,pscale(pp(st,2),uu)),q=padd(pp(sy,2),Bq),Aq=padd(pp(sy,4),pn(pm(Bq,pp(sy,2))),pp(Bq,2));
  const odd=pscale(pm(st,padd(pscale(Rq,c0),pp(st,2))),ks),cq=padd(Pq,odd),cg=padd(Pq,pn(odd));
  const E=[[q,Aq],[cq,cg]],F4=padd(...xyz.slice(0,4).map(x=>pp(x,6)));
  function assertFactor(pairs,Fm){if(!equalPoly(padd(...pairs.map(([f,g])=>pm(f,g))),Fm))throw Error("factor identity")}
  const P4=[...permutations([0,1,2,3])];
  function det4(rows){let M=rows.map(p=>xyz.slice(0,4).map((_,i)=>derivative(p,i))),out=new Map();for(let p of P4){let t=pc(K(0,sign(p)));for(let i=0;i<4&&t.size;i++)t=pm(t,M[i][p[i]],4);out=padd(out,t)}return out}
  function gamma27(a){let n=Array(6).fill(0);a.forEach(x=>n[x]++);let e=-n[1]+4*n[5]+3*n[4],f=n[1]-n[4]-n[5];if(e<0||f<-3||f>3||2*n[1]+n[2]-n[4]-2*n[5])throw Error("gamma4");let w=scale(mul(power(k,e),power(R,Math.abs(f))),3**(3+Math.min(f,0)));for(let x of a)w=mul(w,plus(roots[x],K(0,-1)));return w}
  const den4=27*4*6**4;
  function eval4(poly){const table=[...poly].map(([key,v])=>{let a=exps(key,4).map(x=>x+1);if(a.reduce((s,x)=>s+x,0)!==12)throw Error("degree4");let w=mul(v,gamma27(a));return [a,roots.map(z=>mul(w,z))]});return Array.from({length:216},(_,n)=>{let g=[Math.floor(n/36),Math.floor(n/6)%6,n%6,0],v=zero();for(let[a,t]of table){let w=t[a.reduce((s,x,i)=>s+x*g[i],0)%6];for(let i=0;i<12;i++)v[i]+=w[i]}if(v.slice(1).some(Boolean)||v[0]%den4)throw Error("surface integrality");return -v[0]/den4})}
  function eval6(poly){const table=[...poly].map(([key,v])=>{let a=exps(key).map(x=>x+1);return [a,roots.map(z=>mul(mul(v,fullWeight(a)),z))]});return Array.from({length:7776},(_,n)=>{let g=labels(n),v=zero();for(let[a,t]of table){let w=t[a.reduce((s,x,i)=>s+x*g[i],0)%6];for(let i=0;i<12;i++)v[i]+=w[i]}if(v.some(x=>!Number.isSafeInteger(x))||v.slice(1).some(Boolean)||v[0]%fullDEN)throw Error("cone integrality");return v[0]/fullDEN})}
  const mod6=x=>((x%6)+6)%6, d6=x=>x===0?1:x===5?-1:0;
  const labels=n=>[Math.floor(n/1296),Math.floor(n/216)%6,Math.floor(n/36)%6,Math.floor(n/6)%6,n%6,0];
  const idx5=g=>g.slice(0,5).reduce((s,x)=>s*6+mod6(x-g[5]),0);
  function lift(v){return Array.from({length:7776},(_,j)=>{let g=labels(j);let i=g.slice(0,3).reduce((s,x)=>s*6+mod6(x+1),0);return v[i]*d6(mod6(g[4]-g[3]))})}
  function embed(P){return new Map([...P].map(([key,v])=>{let a=exps(key,4);return [keyOf([...a.slice(0,3),0,0,a[3]]),mul(v,power(mu,10*a[3]))]}))}
  function cone(pairs){assertFactor(pairs,F4);let full=pairs.map(pair=>pair.map(embed));full.push(linear(xyz[3],xyz[4]));assertFactor(full,F);return det(full.flat())}
  function transformed(P,p,s,differential=false){return new Map([...P].map(([key,v])=>{let a=exps(key,p.length),aa=p.map(j=>a[j]),phase=aa.slice(0,-1).reduce((sum,x,i)=>sum+(x+(differential?1:0))*s[i],0);return[keyOf(aa),scale(mul(v,roots[mod6(phase)]),differential?sign(p):1)]}))}
  function surfSeed(kind){
    if(kind==="line")return [linear(sx,sy),linear(st,sz)];
    let [q,g,s]=({aoki:qA,diagonal:qD,weighted:qW}[kind])(sx,sy,st);
    return[[q,g],pair(s,pp(sz,3))];
  }
  let line=eval4(det4(surfSeed("line").flat()));
  for(let n=0;n<216;n++){let x=Math.floor(n/36),y=Math.floor(n/6)%6,z=n%6,expected=d6(mod6(y-x))*d6(mod6(-z));if(line[n]!==expected)throw Error("surface orientation")}
  assertFactor(E,F4);
  const sE=eval4(det4(E.flat()));
  if(!eq(sE,target.periods))throw Error("explicit E surface periods");
  let sum4=det4(E.flat()),sum6=cone(E),controls=0,termChecks=0,degree=6-6*target.hyperplane_shift;
  const e6=eval6(sum6);if(!eq(e6,lift(sE)))throw Error("explicit E cone lift");termChecks+=7776;
  for(let [n,t] of target.shift_terms.entries()){
    let pairs=surfSeed(t.kind).map(pair=>pair.map(P=>transformed(P,t.permutation,t.shift.map(x=>-x))));
    let expected=t.equations.map(P=>new Map(P.map(x=>[keyOf(x.exponents),x.coefficient])));
    if(!pairs.every(([f],i)=>equalPoly(f,expected[i])))throw Error("descriptor defining equations "+n);
    controls+=pairs.length;
    let s=det4(pairs.flat()),c=cone(pairs),v=eval4(s);
    if(!eq(eval6(c),lift(v)))throw Error("term cone lift "+n);
    termChecks+=7776;let coeff=-t.coefficient*t.sign;degree-=t.coefficient*t.degree;
    sum4=padd(sum4,pscale(s,K(0,coeff)));sum6=padd(sum6,pscale(c,K(0,coeff)));
  }
  if(degree!==0)throw Error("signed degree");
  const v4=eval4(sum4),v6=eval6(sum6);
  if(!eq(v4,cert.surface_periods)||!eq(v6,lift(v4)))throw Error("signed cone base row");
  let orbitChecks=0,orbitHist=[];
  for(let [n,word] of cert.independent_orbit_words.entries()){
    let z=sum6;
    for(let j of word){
      let p=[0,1,2,3,4,5],s=[0,0,0,0,0];
      if(j<5)s[j]=1;else if(j<10){let a=j-5;[p[a],p[a+1]]=[p[a+1],p[a]]}else throw Error("word generator");
      z=transformed(z,p,s,true);
    }
    const direct=eval6(z);let hist={};
    for(let m=0;m<7776;m++){let g=labels(m),sgn=1;for(let j of [...word].reverse()){if(j<5)g[j]++;else{let a=j-5;[g[a],g[a+1]]=[g[a+1],g[a]];sgn=-sgn}}
      if(direct[m]!==sgn*v6[idx5(g)])throw Error("orbit sign/phase "+n+" "+m);
      hist[direct[m]]=(hist[direct[m]]||0)+1;orbitChecks++;
    }
    orbitHist.push(hist);
  }
  const hashes={E_surface:hashInt64(sE),signed_surface:hashInt64(v4),signed_cone:hashInt64(v6)};
  if(hashes.E_surface!==target.period_sha256||hashes.signed_surface!==cert.surface_period_sha256||hashes.signed_cone!==explicit.explicit_cone_full_period_sha256)throw Error("published row hash");
  return {controls,termChecks,baseSurfaceChecks:216,baseConeChecks:7776,degree,orbitChecks,orbitCount:orbitHist.length,Eterms:det4(E.flat()).size,signedSurfaceTerms:sum4.size,signedConeTerms:sum6.size,hashes,orbitHist};

}


const witnessDir=process.argv[2]||"witnesses";
const get=name=>JSON.parse(readFileSync(join(witnessDir,name+".json"),"utf8"));
console.log(JSON.stringify(replay(get("divisor-equation-target"),get("cone-completion"),get("explicit-spanning-replay"),hashInt64),null,2));
