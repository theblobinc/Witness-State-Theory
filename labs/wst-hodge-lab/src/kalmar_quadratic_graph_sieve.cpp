// Exact projective degree-one graph sieve over prime and quadratic finite fields.
// Exact point counts over finite fields for smooth (4,4) double covers.
// Field elements use base-p polynomial coefficient encodings. Irreducible
// moduli are supplied by the Python driver and verified independently there.
#include <iostream>
#include <vector>
#include <cstdint>
#include <cassert>
#include <algorithm>
using namespace std;
int p,n,q,low,high;
vector<int> f,lg,ex,loadd,hiadd;
int ipow(int a,int b){int c=1;while(b--)c*=a;return c;}
int addraw(int a,int b,int digits){int c=0,m=1;while(digits--){c+=((a%p+b%p)%p)*m;a/=p;b/=p;m*=p;}return c;}
int mulraw(int a,int b){
  vector<int> w(2*n-1);int aa=a;
  for(int i=0;i<n;i++,aa/=p){int bb=b;for(int j=0;j<n;j++,bb/=p)w[i+j]=(w[i+j]+(aa%p)*(bb%p))%p;}
  for(int i=2*n-2;i>=n;--i)for(int j=0;j<n;++j)w[i-n+j]=(w[i-n+j]+p*p-w[i]*f[j])%p;
  int c=0;for(int i=n-1;i>=0;--i)c=c*p+w[i];return c;
}
int powraw(int a,int k){int b=1;for(;k;k/=2,a=mulraw(a,a))if(k%2)b=mulraw(b,a);return b;}
inline int add(int a,int b){return loadd[(a%low)*low+b%low]+hiadd[(a/low)*high+b/low];}
inline int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
inline int eval(const int *a,int x){int v=a[4];for(int i=3;i>=0;--i)v=add(mul(v,x),a[i]);return v;}

using Poly=vector<int>;
int neg(int a){return mul(p-1,a);}
int sub(int a,int b){return add(a,neg(b));}
int inv(int a){assert(a);return ex[q-1-lg[a]];}
Poly pmul(const Poly&a,const Poly&b){Poly c(a.size()+b.size()-1);for(size_t i=0;i<a.size();++i)for(size_t j=0;j<b.size();++j)c[i+j]=add(c[i+j],mul(a[i],b[j]));return c;}
bool square_up_to_scalar(Poly f){
 while(!f.empty()&&!f.back())f.pop_back();
 if(f.empty())return true;
 int d=int(f.size())-1;if(d%2)return false;
 int z=inv(f.back());for(auto& a:f)a=mul(a,z);
 int k=d/2;Poly h(k+1);h[k]=1;
 for(int i=k-1;i>=0;--i){
  int a=f[k+i];for(int j=i+1;j<k;++j)a=sub(a,mul(h[j],h[k+i-j]));
  h[i]=mul(a,(p+1)/2);
 }
 return pmul(h,h)==f;
}
int main(){
 if(!(cin>>p>>n))return 1;
 assert(p>=3&&p<100&&n>=1&&n<=2);q=ipow(p,n);assert(q<=400);
 f.resize(n);for(auto&v:f)if(!(cin>>v)||v<0||v>=p)return 2;
 int T[5][5];for(auto &r:T)for(int &v:r)if(!(cin>>v)||v<0||v>=p)return 2;
 int m=q-1;vector<int> factors;for(int l=2;l*l<=m;++l)if(m%l==0){factors.push_back(l);while(m%l==0)m/=l;}if(m>1)factors.push_back(m);
 int g=0;for(int a=2;a<q;++a){bool good=powraw(a,q-1)==1;for(int l:factors)good&=powraw(a,(q-1)/l)!=1;if(good){g=a;break;}}
 assert(g);lg.assign(q,-1);ex.resize(2*(q-1));int v=1;for(int i=0;i<q-1;++i){assert(lg[v]==-1);lg[v]=i;ex[i]=ex[i+q-1]=v;v=mulraw(v,g);}assert(v==1);
 int len=(n+1)/2;low=ipow(p,len);high=q/low;
 loadd.resize(low*low);hiadd.resize(high*high);
 for(int a=0;a<low;++a)for(int b=0;b<low;++b)loadd[a*low+b]=addraw(a,b,len);
 for(int a=0;a<high;++a)for(int b=0;b<high;++b)hiadd[a*high+b]=low*addraw(a,b,n-len);
 // Full arithmetic cross-check at small q and uniform deterministic samples at large q.
 for(int a=0;a<min(q,100);++a)for(int b=0;b<min(q,100);++b){assert(add(a,b)==addraw(a,b,n));assert(mul(a,b)==mulraw(a,b));}
 uint32_t state=1;for(int i=0;i<10000;++i){state=1664525*state+1013904223;int a=state%q;state=1664525*state+1013904223;int b=state%q;assert(add(a,b)==addraw(a,b,n));assert(mul(a,b)==mulraw(a,b));}
 vector<int> chi(q);for(int a=1;a<q;++a)chi[a]=(lg[a]%2?-1:1);

 // P^1 x P^1 quadratic signs. Homogeneous fourth powers have sign +1.
 vector<int8_t> sign((q+1)*(q+1));
 for(int x=0;x<=q;++x){int a[5];for(int j=0;j<5;++j){int t[5];for(int i=0;i<5;++i)t[i]=T[i][j];a[j]=(x==q?t[4]:eval(t,x));}for(int y=0;y<=q;++y)sign[x*(q+1)+y]=chi[y==q?a[4]:eval(a,y)];}
 vector<int> iv(q);for(int a=1;a<q;++a)iv[a]=inv(a);
 uint64_t total=0,filter=0,zero=0,survivors=0;
 int c[4]={};
 auto visit=[&](){
  ++total;int seen=0;
  for(int x=0;x<=q;++x){
   int a=x==q?c[1]:add(c[0],mul(c[1],x)),b=x==q?c[3]:add(c[2],mul(c[3],x));
   if(!a&&!b)continue;
   int v=sign[x*(q+1)+(b?mul(a,iv[b]):q)];
   if(v&&seen&&v!=seen)return;
   if(v)seen=v;
  }
  ++filter;Poly A[5],B[5];A[0]={1};B[0]={1};
  for(int j=1;j<5;++j){A[j]=pmul(A[j-1],{c[0],c[1]});B[j]=pmul(B[j-1],{c[2],c[3]});}
  Poly F(9);
  for(int j=0;j<5;++j){auto g=pmul(A[j],B[4-j]);for(int i=0;i<5;++i)for(size_t k=0;k<g.size();++k)F[i+k]=add(F[i+k],mul(T[i][j],g[k]));}
  if(square_up_to_scalar(F)){++survivors;zero+=all_of(F.begin(),F.end(),[](int a){return a==0;});cerr<<c[0]<<" "<<c[1]<<" "<<c[2]<<" "<<c[3]<<"\n";}
 };
 for(int pivot=0;pivot<4;++pivot){
  for(int i=0;i<4;++i)c[i]=0;c[pivot]=1;
  uint64_t count=1;for(int i=pivot+1;i<4;++i)count*=q;
  for(uint64_t z=0;z<count;++z){auto w=z;for(int i=pivot+1;i<4;++i){c[i]=w%q;w/=q;}visit();}
 }
 assert(total==uint64_t(q)*q*q+uint64_t(q)*q+q+1);
 cout<<q<<" "<<total<<" "<<filter<<" "<<survivors<<" "<<zero<<"\n";
}
