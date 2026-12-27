// Dense modular elimination over F7 with byte residues and independent selected-row IDs.
// Input: m n (newline), then m*n bytes. Output rank, ordered minor determinant, row/column IDs.
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <algorithm>
int main(){
  size_t m,n; if(!(std::cin>>m>>n)||!m||!n||m>10000||n>10000||std::cin.get()!='\n')return 1;
  std::vector<std::vector<uint8_t>> a(m,std::vector<uint8_t>(n));
  for(auto& v:a){if(!std::cin.read((char*)v.data(),n))return 2;for(auto x:v)if(x>=7)return 3;}
  std::vector<size_t> ids(m),rr,cc;std::iota(ids.begin(),ids.end(),0);
  unsigned inv[]={0,1,4,5,2,3,6};unsigned d=1;size_t r=0;
  for(size_t j=0;j<n&&r<m;++j){
    size_t i=r;while(i<m&&!a[i][j])++i;if(i==m)continue;
    std::swap(a[r],a[i]);std::swap(ids[r],ids[i]);auto v=a[r][j];d=d*v%7;
    rr.push_back(ids[r]);cc.push_back(j);auto* pivot=a[r].data();
    for(size_t k=j;k<n;++k)pivot[k]=(pivot[k]*inv[v])%7;
    for(i=r+1;i<m;++i){unsigned c=a[i][j];if(!c)continue;auto* row=a[i].data();
      for(size_t k=j;k<n;++k)row[k]=(row[k]+(7-c)*pivot[k])%7;
    }++r;
  }
  std::cout<<r<<" "<<d<<"\n";for(auto i:rr)std::cout<<i<<" ";std::cout<<"\n";for(auto i:cc)std::cout<<i<<" ";std::cout<<"\n";
}
