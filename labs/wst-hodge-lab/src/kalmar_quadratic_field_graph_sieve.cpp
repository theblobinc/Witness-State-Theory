// Exact finite-field certificate for degree-one splitting graphs over F_(p^2).
// Codes a+p*b represent a+b*s, s^2=delta (a fixed nonsquare).
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;
using Poly = array<int,9>;
struct Field {
  int p,q,delta; vector<int> plus,times,inv,chi;
  Field(int p_):p(p_),q(p*p),delta(2),plus(q*q),times(q*q),inv(q),chi(q,-1){
    vector<int> squares(p,0);
    for(int a=0;a<p;a++) squares[a*a%p]=1;
    while(delta<p && squares[delta]) ++delta;
    if(delta==p) throw runtime_error("not an odd prime");
    for(int a=0;a<q;a++) for(int b=0;b<q;b++){
      int x=a%p,y=a/p,u=b%p,v=b/p;
      plus[a*q+b]=(x+u)%p+p*((y+v)%p);
      times[a*q+b]=(x*u+delta*y*v)%p+p*((x*v+y*u)%p);
    }
    chi[0]=0;
    for(int a=1;a<q;a++){
      chi[mul(a,a)]=1;
      for(int b=1;b<q;b++) if(mul(a,b)==1){inv[a]=b;break;}
      if(!inv[a]) throw runtime_error("field inverse missing");
    }
  }
  int add(int a,int b) const{return plus[a*q+b];}
  int mul(int a,int b) const{return times[a*q+b];}
  int neg(int a) const{return (p-a%p)%p+p*((p-a/p)%p);}
  int sub(int a,int b) const{return add(a,neg(b));}
  int pow(int a,int n) const{int r=1;while(n--){r=mul(r,a);}return r;}
  int div(int a,int b) const{return mul(a,inv[b]);}
};
Poly pmul(const Field &f,const Poly &a,const Poly &b){
  Poly r{};for(int i=0;i<9;i++) if(a[i]) for(int j=0;j+i<9;j++) if(b[j]) r[i+j]=f.add(r[i+j],f.mul(a[i],b[j]));return r;
}
bool is_square_up_to_scalar(const Field &f,Poly h){
  int d=8;while(d>=0&&!h[d]) --d;
  if(d<0) return true;
  if(d%2) return false;
  int lead=h[d];for(int i=0;i<=d;i++)h[i]=f.div(h[i],lead);
  int n=d/2;Poly r{};r[n]=1;
  for(int k=1;k<=n;k++){
    int cross=0;
    for(int j=1;j<k;j++)cross=f.add(cross,f.mul(r[n-j],r[n-(k-j)]));
    r[n-k]=f.div(f.sub(h[d-k],cross),2);
  }
  return pmul(f,r,r)==h;
}
Poly restriction(const Field &f,const array<array<int,5>,5>&T,const array<int,4>&v){
  Poly a{},b{},one{};a[0]=v[0];a[1]=v[1];b[0]=v[2];b[1]=v[3];one[0]=1;
  array<Poly,5>A{},B{};A[0]=B[0]=one;
  for(int j=1;j<=4;j++){A[j]=pmul(f,A[j-1],a);B[j]=pmul(f,B[j-1],b);}
  Poly h{};
  for(int j=0;j<=4;j++){
    auto ab=pmul(f,A[j],B[4-j]);
    for(int i=0;i<=4;i++) for(int l=0;l<=4;l++) h[i+l]=f.add(h[i+l],f.mul(T[i][j],ab[l]));
  }
  return h;
}
int main(){
  int p;if(!(cin>>p)||p<3||p>31||p%2==0)return 2;
  Field f(p);int q=f.q;array<array<int,5>,5>T{};
  for(auto& row:T)for(auto& x:row){if(!(cin>>x)||x<0||x>=p)return 2;}
  // Precompute character for every pair of projective points.
  // Index q denotes infinity; if A=B=0 the restriction is zero.
  vector<int> chars((q+1)*(q+1));
  for(int x=0;x<=q;x++)for(int y=0;y<=q;y++){
    int sum=0;
    for(int i=0;i<=4;i++)for(int j=0;j<=4;j++){
      int xx=x==q?(i==4):f.pow(x,i), yy=y==q?(j==4):f.pow(y,j);
      sum=f.add(sum,f.mul(T[i][j],f.mul(xx,yy)));
    }
    chars[x*(q+1)+y]=f.chi[sum];
  }
  uint64_t total=0,filter=0,zero=0;vector<array<int,4>> out;
  auto test=[&](array<int,4> v){
    total++;int sign=0;
    for(int x=0;x<=q;x++){
      int a=x==q?v[1]:f.add(v[0],f.mul(v[1],x));
      int b=x==q?v[3]:f.add(v[2],f.mul(v[3],x));
      if(!a&&!b)continue;
      int y=b?f.div(a,b):q;
      int s=chars[x*(q+1)+y];if(!s)continue;
      if(sign&&s!=sign)return;
      sign=s;
    }
    filter++;auto h=restriction(f,T,v);
    if(is_square_up_to_scalar(f,h)){out.push_back(v);if(h==Poly{})zero++;}
  };
  for(int lead=0;lead<4;lead++){
    uint64_t limit=1;for(int i=lead+1;i<4;i++)limit*=q;
    for(uint64_t k=0;k<limit;k++){
      array<int,4> v{};v[lead]=1;auto n=k;
      for(int i=lead+1;i<4;i++){v[i]=n%q;n/=q;}
      test(v);
    }
  }
  cout<<p<<" "<<q<<" "<<f.delta<<" "<<total<<" "<<filter<<" "<<out.size()<<" "<<zero<<"\n";
  for(auto v:out)cout<<v[0]<<" "<<v[1]<<" "<<v[2]<<" "<<v[3]<<"\n";
}
