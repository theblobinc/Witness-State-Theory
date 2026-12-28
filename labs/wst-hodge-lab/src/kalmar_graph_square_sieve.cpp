// Exact finite-field sieve for rational graph pairs of binary forms.
// Enumerates all projective coefficient vectors, including degenerate pairs.
// No nonsquare rejection based on a chosen scalar: both Legendre signs allowed.
#include <array>
#include <iostream>
#include <vector>
#include <cstdint>
#include <cassert>
using namespace std;
int p,d,n;
using Poly=vector<int>;
int mod(int a){int b=a%p;return b<0?b+p:b;}
int powr(int a,int k){int b=1;while(k--)b=mod(b*a);return b;}
Poly mul(const Poly&a,const Poly&b){Poly c(a.size()+b.size()-1);for(size_t i=0;i<a.size();++i)for(size_t j=0;j<b.size();++j)c[i+j]=mod(c[i+j]+a[i]*b[j]);return c;}
bool square_up_to_scalar(Poly f){
  while(!f.empty() && f.back()==0)f.pop_back();
  if(f.empty())return true; // identically zero is retained, not ruled out
  int deg=int(f.size())-1;if(deg%2)return false;
  int inv=powr(f.back(),p-2);for(int& a:f)a=mod(a*inv);
  int k=deg/2;Poly s(k+1);s[k]=1;int half=(p+1)/2;
  for(int i=k-1;i>=0;--i){
    int a=f[k+i];for(int j=i+1;j<k;++j)a=mod(a-s[j]*s[k+i-j]);
    s[i]=mod(a*half);
  }
  return mul(s,s)==f;
}
int main(){
  if(!(cin>>p>>d))return 1;
  assert(p>=3&&p<100&&p%2&&d>=0&&d<=3);
  int T[5][5];for(auto &r:T)for(int &v:r){if(!(cin>>v)||v<0||v>=p)return 2;}
  n=d+1;
  int N=powr(1,0);for(int i=0;i<n;++i)N*=p;
  vector<Poly> coeff(N,Poly(n));
  vector<vector<int>> ev(N,vector<int>(p+1));
  for(int j=0;j<N;++j){
    int m=j;for(int k=0;k<n;++k){coeff[j][k]=m%p;m/=p;}
    for(int x=0;x<p;++x)for(int k=n-1;k>=0;--k)ev[j][x]=mod(ev[j][x]*x+coeff[j][k]);
    ev[j][p]=coeff[j][d];
  }
  // sign[x][P(x)][Q(x)], with x=p encoding infinity.
  vector<int> signs((p+1)*p*p);
  auto index=[&](int x,int a,int b){return (x*p+a)*p+b;};
  for(int x=0;x<=p;++x)for(int a=0;a<p;++a)for(int b=0;b<p;++b){
    int val=0;for(int i=0;i<5;++i)for(int j=0;j<5;++j){
      int xi=(x==p?(i==4?1:0):powr(x,i));
      val=mod(val+T[i][j]*xi*powr(a,j)*powr(b,4-j));
    }
    int e=powr(val,(p-1)/2);signs[index(x,a,b)]=(e==p-1?-1:e);
  }
  vector<int> normalized(N);
  for(int i=1;i<N;++i){int m=i;while(m%p==0)m/=p;normalized[i]=(m%p==1);}
  uint64_t total=0,filter=0,zero=0;vector<pair<int,int>> survivors;
  for(int a=0;a<N;++a)for(int b=0;b<N;++b){
    if(a? !normalized[a] : !normalized[b])continue;
    ++total;int seen=0;bool ok=true;
    for(int x=0;x<=p;++x){
      int sign=signs[index(x,ev[a][x],ev[b][x])];
      if(sign&&seen&&seen!=sign){ok=false;break;}if(sign)seen=sign;
    }
    if(!ok)continue;
    ++filter;
    Poly A[5],B[5];A[0]={1};B[0]={1};
    for(int i=1;i<5;++i){A[i]=mul(A[i-1],coeff[a]);B[i]=mul(B[i-1],coeff[b]);}
    Poly F(5+4*d);
    for(int j=0;j<5;++j){Poly g=mul(A[j],B[4-j]);for(int i=0;i<5;++i)for(size_t k=0;k<g.size();++k)F[i+k]=mod(F[i+k]+T[i][j]*g[k]);}
    if(square_up_to_scalar(F)){
      survivors.push_back({a,b});bool iszero=true;for(int v:F)iszero&=v==0;zero+=iszero;
    }
  }
  uint64_t expected=0,pp=1;for(int i=0;i<2*n;++i){expected+=pp;pp*=p;}assert(total==expected);
  cout<<total<<" "<<filter<<" "<<survivors.size()<<" "<<zero<<"\n";
  for(auto [a,b]:survivors){for(int v:coeff[a])cout<<v<<" ";for(int v:coeff[b])cout<<v<<" ";cout<<"\n";}
}
