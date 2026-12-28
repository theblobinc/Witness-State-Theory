// Enumerate homogeneous degree-eight numerators for every quadratic pole divisor.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using P=vector<int>; using U64=uint64_t;
int p,delta; vector<int> sq,ivals; P I(9),J(13);
int m(int x){x%=p;return x<0?x+p:x;}
int inv(int x){return ivals[m(x)];}
P mul(const P&a,const P&b){P c(a.size()+b.size()-1);for(size_t i=0;i<a.size();i++)for(size_t j=0;j<b.size();j++)c[i+j]=m(c[i+j]+a[i]*b[j]);return c;}
int ev(const P&a,int t){if(t==p)return a.back();int r=0;for(auto i=a.rbegin();i!=a.rend();++i)r=m(r*t+*i);return r;}
int powm(int a,int n){int r=1;while(n-- >0)r=m(r*a);return r;}
struct E{int a=0,b=0;};
E add(E x,E y){return {m(x.a+y.a),m(x.b+y.b)};}
E neg(E x){return {m(-x.a),m(-x.b)};}
E scale(E x,int a){return {m(x.a*a),m(x.b*a)};}
E em(E x,E y){return {m(x.a*y.a+delta*x.b*y.b),m(x.a*y.b+x.b*y.a)};}
E ep(E a,int n){E r{1,0};while(n-->0)r=em(r,a);return r;}
E ee(const P&a,E t){E r;for(auto i=a.rbegin();i!=a.rend();++i)r=add(em(r,t),{*i,0});return r;}
int code(E x){return x.a+p*x.b;}
bool esq(E x){return sq[m(x.a*x.a-delta*x.b*x.b)];}
P root(P a){
    int d=(int)a.size()-1;while(d>=0&&!a[d])--d;
    if(d<0)return P(13);
    if(d%2)return {};
    int n=d/2,l=0;for(int i=1;i<p;i++)if(m(i*i)==a[d]){l=i;break;}if(!l)return {};
    P b(13);b[n]=l;int f=inv(2*l);
    for(int k=n-1;k>=0;k--){int t=0;for(int i=k+1;i<n;i++){int j=n+k-i;if(j>k&&j<n)t+=b[i]*b[j];}b[k]=m((a[n+k]-t)*f);}
    if(mul(b,b)!=a)return {};return b;
}
struct Ext{E z;vector<unsigned char> ok;array<E,9> w{};};
using Tuple=array<int,9>;
struct Partial{Tuple v{};vector<int> re;vector<E> ex;};
void tuples(const vector<P>& choices,int pos,int end,Tuple& a,const function<void(const Tuple&)>& cb){
    if(pos==end){cb(a);return;}for(int v:choices[pos]){a[pos]=v;tuples(choices,pos+1,end,a,cb);}
}
void scan(const P&D,bool control=false){
    vector<P> allowed(p+1);vector<vector<unsigned char>> ok(p+1,vector<unsigned char>(p));
    for(int t=0;t<=p;t++){int d=ev(D,t),i=ev(I,t),j=ev(J,t);for(int a=0;a<p;a++){
        if(!d&&!a)continue;
        if(sq[m(a*a*a-27*i*a*powm(d,4)-27*j*powm(d,6))]){allowed[t].push_back(a);ok[t][a]=1;}
    }}
    vector<int> nodes(p+1);iota(nodes.begin(),nodes.end(),0);
    stable_sort(nodes.begin(),nodes.end(),[&](int a,int b){return allowed[a].size()<allowed[b].size();});
    int n=min(9,p+1);vector<int> other(nodes.begin()+n,nodes.end());nodes.resize(n);
    vector<P> basis,choices;P kernel{1};
    for(int t:nodes)if(t!=p)kernel=mul(kernel,{m(-t),1});
    for(int t:nodes){
        P b{1};int den=1;
        if(t==p){b=kernel;while(b.size()<9)b.insert(b.begin(),0);}
        else{for(int z:nodes)if(z!=p&&z!=t){b=mul(b,{m(-z),1});den=m(den*(t-z));}for(int& u:b)u=m(u*inv(den));}
        b.resize(9);basis.push_back(b);choices.push_back(allowed[t]);
    }
    if(n==8){kernel.resize(9);basis.push_back(kernel);P all(p);iota(all.begin(),all.end(),0);choices.push_back(all);}
    assert(basis.size()==9);
    for(int i=0;i<n;i++)for(int j=0;j<9;j++)assert(ev(basis[j],nodes[i])==(i==j));
    vector<array<int,9>> w;
    for(int t:other){array<int,9> a{};for(int i=0;i<9;i++)a[i]=ev(basis[i],t);w.push_back(a);}
    vector<Ext> ext;
    for(int b=1;b<=(p-1)/2&&ext.size()<18;b++)for(int a=0;a<p&&ext.size()<18;a++){
        E z{a,b},d=ee(D,z),f=scale(em(ee(I,z),ep(d,4)),27),g=scale(em(ee(J,z),ep(d,6)),27);
        Ext e;e.z=z;e.ok.resize(p*p);
        for(int y=0;y<p;y++)for(int x=0;x<p;x++){E u{x,y};if(!code(d)&&!code(u))continue;e.ok[code(u)]=esq(add(add(ep(u,3),neg(em(f,u))),neg(g)));}
        for(int i=0;i<9;i++)e.w[i]=ee(basis[i],z);ext.push_back(e);
    }
    P D2=mul(D,D),D4=mul(D2,D2),D6=mul(D4,D2),ID4=mul(I,D4),JD6=mul(J,D6);
    bool irreducible=D[2]!=0;for(int t=0;t<p;t++)if(!ev(D,t))irreducible=false;
    U64 total=1,rat=0,pass=0,coprime=0;for(auto& x:choices)total*=x.size();
    vector<pair<P,P>> hits;
    auto exact=[&](const Tuple& a,const Tuple& b){
        P A(9);for(int j=0;j<9;j++){int v=0;for(int i=0;i<9;i++)v+=(a[i]+b[i])*basis[i][j];A[j]=m(v);}
        if(irreducible){P r=A;for(int k=8;k>=2;k--){int c=m(r[k]*inv(D[2]));for(int j=0;j<3;j++)r[k-2+j]=m(r[k-2+j]-c*D[j]);}if(!r[0]&&!r[1])return;}
        ++coprime;P R=mul(mul(A,A),A),B=mul(ID4,A);for(int i=0;i<25;i++)R[i]=m(R[i]-27*B[i]-27*JD6[i]);
        P V=root(R);if(!V.empty())hits.emplace_back(A,V);
    };
    auto partial=[&](const Tuple& a,int start,int end){
        Partial q;q.v=a;
        for(auto& v:w){int x=0;for(int i=start;i<end;i++)x+=a[i]*v[i];q.re.push_back(m(x));}
        for(auto& e:ext){int x=0,y=0;for(int i=start;i<end;i++){x+=a[i]*e.w[i].a;y+=a[i]*e.w[i].b;}q.ex.push_back({m(x),m(y)});}
        return q;
    };
    if(control){
        Tuple z{},zero{};
        tuples(choices,0,9,z,[&](const Tuple& a){
            for(size_t j=0;j<other.size();j++){int x=0;for(int i=0;i<9;i++)x+=a[i]*w[j][i];if(!ok[other[j]][m(x)])return;}
            ++rat;++pass;exact(a,zero);
        });
    }else{
    // Meet-in-the-middle: exact finite-point constraints as bitsets on right tuples.
    Tuple z{};vector<Partial> rs;tuples(choices,4,9,z,[&](const Tuple& a){rs.push_back(partial(a,4,9));});
    z={};size_t words=(rs.size()+63)/64;
    vector<vector<vector<U64>>> masks(other.size(),vector<vector<U64>>(p,vector<U64>(words)));
    for(size_t j=0;j<other.size();j++){
        vector<vector<U64>> eq(p,vector<U64>(words));
        for(size_t k=0;k<rs.size();k++)eq[rs[k].re[j]][k/64]|=U64(1)<<(k%64);
        for(int l=0;l<p;l++)for(int r=0;r<p;r++)if(ok[other[j]][m(l+r)])for(size_t k=0;k<words;k++)masks[j][l][k]|=eq[r][k];
    }
    tuples(choices,0,4,z,[&](const Tuple& a){
        Partial l=partial(a,0,4);
        for(size_t k=0;k<words;k++){
            U64 mask=~U64(0);if(k+1==words&&rs.size()%64)mask=(U64(1)<<(rs.size()%64))-1;
            for(size_t j=0;j<other.size()&&mask;j++)mask &= masks[j][l.re[j]][k];
            rat+=__builtin_popcountll(mask);
            while(mask){int bit=__builtin_ctzll(mask);mask&=mask-1;auto& r=rs[64*k+bit];
                bool good=true;for(size_t j=0;j<ext.size();j++)if(!ext[j].ok[code(add(l.ex[j],r.ex[j]))]){good=false;break;}
                if(good){++pass;exact(l.v,r.v);}
            }
        }
    });
    }
    sort(hits.begin(),hits.end());
    cout<<D[0]<<" "<<D[1]<<" "<<D[2]<<" "<<total<<" "<<rat<<" "<<pass<<" "<<coprime<<" "<<hits.size()<<"\n";
    for(auto& h:hits){for(int v:h.first)cout<<v<<" ";for(int v:h.second)cout<<v<<" ";cout<<"\n";}cout.flush();
}
int main(int argc,char**argv){
    if(!(cin>>p)||!(p==7||p==11||p==13||p==17))return 2;
    sq.assign(p,0);ivals.assign(p,0);for(int i=0;i<p;i++)sq[m(i*i)]=1;
    for(int i=1;i<p;i++)for(int j=1;j<p;j++)if(m(i*j)==1)ivals[i]=j;
    delta=1;while(sq[delta])++delta;
    for(int& v:I)if(!(cin>>v)||v<0||v>=p)return 2;
    for(int& v:J)if(!(cin>>v)||v<0||v>=p)return 2;
    if(argc==4||argc==5){P d{stoi(argv[1]),stoi(argv[2]),stoi(argv[3])};scan(d,argc==5);return 0;}
    scan({1,0,0});for(int a=0;a<p;a++)scan({a,1,0});
    for(int b=0;b<p;b++)for(int a=0;a<p;a++)scan({a,b,1});
}
