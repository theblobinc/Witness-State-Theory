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
int main(){
 if(!(cin>>p>>n))return 1;
 assert(p>=3&&p<100&&n>=1&&n<=10);q=ipow(p,n);assert(q<=150000);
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
 int64_t sum=0,zeros=0,pos=0,neg=0;
 auto record=[&](int a,int w){int c=chi[a];sum+=w*c;zeros+=w*(c==0);pos+=w*(c==1);neg+=w*(c==-1);};
 vector<bool> visited(q);int64_t base_orbit_total=0;
 for(int x=0;x<=q;++x){
   int weight=1;
   if(x<q){
     if(visited[x])continue;
     weight=0;int u=x;
     do{assert(!visited[u]);visited[u]=true;++weight;u=(u?ex[(int64_t(lg[u])*p)%(q-1)]:0);}while(u!=x);
     assert(n%weight==0);
   }
   base_orbit_total+=weight;
   int a[5];for(int j=0;j<5;++j){int t[5];for(int i=0;i<5;++i)t[i]=T[i][j];a[j]=(x==q?t[4]:eval(t,x));}
   for(int y=0;y<q;++y)record(eval(a,y),weight);
   record(a[4],weight);
 }
 assert(base_orbit_total==q+1);assert(zeros+pos+neg==int64_t(q+1)*(q+1));assert(sum==pos-neg);
 cout<<q<<" "<<g<<" "<<zeros<<" "<<pos<<" "<<neg<<" "<<sum<<" "<<int64_t(q+1)*(q+1)+sum<<"\n";
}
