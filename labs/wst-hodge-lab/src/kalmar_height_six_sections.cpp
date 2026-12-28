// Exhaustive degree-six numerator search over prime fields, one pole chart.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Poly=vector<int>;
int p;
int mod(long long x){int z=x%p;return z<0?z+p:z;}
int inv(int a){for(int i=1;i<p;i++)if(mod(a*i)==1)return i;assert(false);return 0;}
int eval(const Poly& a,int t){int r=0;for(auto i=a.rbegin();i!=a.rend();++i)r=mod(r*t+*i);return r;}
Poly mul(const Poly&a,const Poly&b){Poly c(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)for(size_t j=0;j<b.size();j++)c[i+j]=mod(c[i+j]+a[i]*b[j]);return c;}
Poly I(9),J(13);
vector<int> sq;
vector<vector<int>> allowed;
vector<array<int,17>> ok; // supported primes <= 17
vector<pair<Poly,Poly>> hits;
uint64_t candidates=0,leading=0,evaluated=0;
bool exact(const Poly& u){
    auto a=mul(mul(u,u),u),b=mul(I,u);
    for(int i=0;i<19;i++)a[i]=mod(a[i]-27*(i<15?b[i]:0)-27*(i<13?J[i]:0));
    assert(a[18]!=0);
    int lead=-1;for(int i=1;i<p;i++)if(mod(i*i)==a[18]){lead=i;break;}
    if(lead<0)return false;
    Poly v(10);v[9]=lead;int inverse=inv(mod(2*lead));
    for(int k=8;k>=0;k--){
        int known=0;
        for(int i=k+1;i<9;i++){int j=9+k-i;if(j>k&&j<9)known+=v[i]*v[j];}
        v[k]=mod((a[9+k]-known)*inverse);
    }
    if(mul(v,v)!=a)return false;
    hits.emplace_back(u,v);return true;
}
vector<int> nodes,other;
vector<Poly> basis;
vector<array<int,7>> evalrows;
array<int,7> values{};
void enumerate(int k){
    if(k<7){for(int u:allowed[nodes[k]]){values[k]=u;enumerate(k+1);}return;}
    ++candidates;
    int l=0;for(int i=0;i<7;i++)l+=values[i]*basis[i][6];l=mod(l);
    if(!l||!sq[l])return;
    ++leading;
    for(size_t j=0;j<other.size();j++){int v=0;for(int i=0;i<7;i++)v+=values[i]*evalrows[j][i];if(!ok[other[j]][mod(v)])return;}
    ++evaluated;
    Poly u(7);for(int j=0;j<7;j++){int a=0;for(int i=0;i<7;i++)a+=values[i]*basis[i][j];u[j]=mod(a);}
    assert(u[6]==l);exact(u);
}
void direct(Poly& u,int k){
    if(k<7){for(int a=0;a<p;a++){u[k]=a;direct(u,k+1);}return;}
    ++candidates;
    if(!u[6]||!sq[u[6]])return;
    ++leading;
    for(int t=0;t<p;t++)if(!ok[t][eval(u,t)])return;
    ++evaluated;exact(u);
}
int main(int argc,char**argv){
    if(!(cin>>p)||!(p==7||p==11||p==13||p==17))return 2;
    for(auto& x:I)if(!(cin>>x)||x<0||x>=p)return 2;
    for(auto& x:J)if(!(cin>>x)||x<0||x>=p)return 2;
    sq.assign(p,0);for(int a=0;a<p;a++)sq[mod(a*a)]=1;
    allowed.resize(p);ok.resize(p);
    for(int t=0;t<p;t++){int i=eval(I,t),j=eval(J,t);for(int a=0;a<p;a++)if(sq[mod(a*a*a-27*i*a-27*j)]){allowed[t].push_back(a);ok[t][a]=1;}}
    if(argc>1){
        if(p!=7)return 2;
        Poly u(7);direct(u,0);
    }else{
        vector<int> order(p);iota(order.begin(),order.end(),0);
        stable_sort(order.begin(),order.end(),[](int a,int b){return allowed[a].size()<allowed[b].size();});
        nodes.assign(order.begin(),order.begin()+7);other.assign(order.begin()+7,order.end());
        for(int i=0;i<7;i++){Poly b{1};int d=1;for(int j=0;j<7;j++)if(i!=j){b=mul(b,{mod(-nodes[j]),1});d=mod(d*(nodes[i]-nodes[j]));}for(auto& c:b)c=mod(c*inv(d));basis.push_back(b);}
        for(int t:other){array<int,7> r{};for(int i=0;i<7;i++)r[i]=eval(basis[i],t);evalrows.push_back(r);}
        enumerate(0);
    }
    sort(hits.begin(),hits.end());
    cout<<candidates<<" "<<leading<<" "<<evaluated<<" "<<hits.size()<<"\n";
    for(auto& h:hits){for(int x:h.first)cout<<x<<" ";for(int x:h.second)cout<<x<<" ";cout<<"\n";}
}
