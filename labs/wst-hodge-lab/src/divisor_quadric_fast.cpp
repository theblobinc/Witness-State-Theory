// Bounded modular screen of non-diagonal quadrics. Input: p and 20 pairs
// of restriction matrices (3x10 and 4x20). Output canonical candidates.
#include <array>
#include <algorithm>
#include <iostream>
#include <set>
#include <vector>
#include <functional>
using Q=std::array<int,10>;
int p, invs[256]; int qm[20][3][10],gm[20][4][20];
int md(int a){a%=p;return a<0?a+p:a;}
struct Echelon {
 int a[20][20]={};bool used[20]={};int r=0;
 void add(int *v){for(int j=0;j<20;j++){int z=md(v[j]);if(!z)continue;if(used[j]){for(int k=j;k<20;k++)v[k]=md(v[k]-z*a[j][k]);}else{int s=invs[z];for(int k=j;k<20;k++)a[j][k]=md(v[k]*s);used[j]=true;r++;return;}}}
};
int test(const Q&q){
 int v[20][3]={};
 for(int l=0;l<20;l++){
  for(int j=0;j<3;j++){for(int k=0;k<10;k++)v[l][j]+=qm[l][j][k]*q[k];v[l][j]=md(v[l][j]);}
  if(!(v[l][0]||v[l][1]||v[l][2]))return -1;
 }
 Echelon e;
 for(int l=0;l<20;l++){int a=v[l][0],b=v[l][1],c=v[l][2];int x[20],y[20];
  for(int j=0;j<20;j++){
   const int g0=gm[l][0][j],g1=gm[l][1][j],g2=gm[l][2][j],g3=gm[l][3][j];
   if(a){x[j]=md(a*a*g2-a*b*g1+(b*b-a*c)*g0);y[j]=md(a*a*g3-a*c*g1+b*c*g0);}
   else if(b){x[j]=g0;y[j]=md(b*b*g3-b*c*g2+c*c*g1);}
   else{x[j]=g0;y[j]=g1;}
  }
  e.add(x);e.add(y);
  if(e.r==16)return 16;
 }
 return e.r;
}
int main(){if(!(std::cin>>p)||p<3||p>=256)return 1;for(int i=1;i<p;i++){for(int j=1;j<p;j++)if(i*j%p==1){invs[i]=j;break;}}
 for(int l=0;l<20;l++){for(auto &row:qm[l])for(auto &x:row)std::cin>>x;for(auto &row:gm[l])for(auto &x:row)std::cin>>x;}
 std::set<Q> qs;Q q{};
 std::function<void(int,int)> sparse=[&](int start,int left){if(!left){qs.insert(q);return;}for(int j=start;j<=10-left;j++){for(int v=1;v<p;v++){q[j]=v;sparse(j+1,left-1);q[j]=0;if(start==0)break;}}};
 for(int n=1;n<=3;n++)sparse(0,n);
 // Include all projective quadrics with coefficients in {0,1,-1}.
 std::function<void(int,bool)> small=[&](int j,bool nonzero){if(j==10){if(nonzero)qs.insert(q);return;}q[j]=0;small(j+1,nonzero);q[j]=1;small(j+1,true);if(nonzero){q[j]=p-1;small(j+1,true);}q[j]=0;};
 small(0,false);
 // Include all projective diagonal quadrics, independent of sparsity.
 int diag[]={0,2,5,9}; // ordering product(range(3),repeat=4), total degree 2
 // Actual indices supplied by the Python wrapper below, not hard-coded.
 for(int i=0;i<4;i++)std::cin>>diag[i];
 std::function<void(int,bool)> diagonal=[&](int j,bool nonzero){if(j==4){if(nonzero)qs.insert(q);return;}q[diag[j]]=0;diagonal(j+1,nonzero);for(int v=1;v<p;v++){q[diag[j]]=v;diagonal(j+1,true);if(!nonzero)break;}q[diag[j]]=0;};diagonal(0,false);
 std::array<int,22> hist{};
 for(auto const &z:qs){int r=test(z);hist[r+1]++;if(r>=0&&r<=15){std::cout<<"Q "<<r;for(int v:z)std::cout<<" "<<v;std::cout<<"\n";}}
 std::cout<<"H "<<qs.size();for(int i=0;i<=21;i++)std::cout<<" "<<hist[i];std::cout<<"\n";
}
