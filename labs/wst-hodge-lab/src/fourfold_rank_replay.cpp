// Independent ordinary byte-valued row elimination over F_2 or F_3.
// Input: rows cols p, newline, row-major binary residues (one byte each).
// Output: rank, ordered minor determinant, pivot row and column indices.
// No packed bit-plane arithmetic from the original rank engine.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
int main() {
    size_t m,n; unsigned p;
    if (!(std::cin>>m>>n>>p) || (p!=2 && p!=3) || !m || !n || m>10000 || n>10000) return 1;
    if (std::cin.get()!='\n') return 2;
    std::vector<std::vector<uint8_t>> a(m,std::vector<uint8_t>(n));
    for(auto& row:a) {
        if (!std::cin.read(reinterpret_cast<char*>(row.data()),n)) return 3;
        for(auto x:row) if(x>=p) return 4;
    }
    std::vector<size_t> ids(m),ri,ci; std::iota(ids.begin(),ids.end(),0);
    size_t r=0; unsigned det=1;
    for(size_t j=0;j<n && r<m;++j) {
        size_t i=r; while(i<m && a[i][j]==0) ++i;
        if(i==m) continue;
        std::swap(a[i],a[r]); std::swap(ids[i],ids[r]);
        unsigned z=a[r][j]; det=(det*z)%p; ri.push_back(ids[r]); ci.push_back(j);
        uint8_t* pivot=a[r].data();
        if(z==2) for(size_t k=j;k<n;++k) pivot[k]=pivot[k]==0?0:3-pivot[k];
        for(i=r+1;i<m;++i) {
            uint8_t* row=a[i].data(); unsigned c=row[j]; if(!c) continue;
            if(p==2) for(size_t k=j;k<n;++k) row[k]^=pivot[k];
            else if(c==1) for(size_t k=j;k<n;++k) {
                unsigned v=unsigned(row[k])+3-pivot[k]; row[k]=v>=3?v-3:v;
            } else for(size_t k=j;k<n;++k) {
                unsigned v=unsigned(row[k])+pivot[k]; row[k]=v>=3?v-3:v;
            }
        }
        ++r;
    }
    std::cout<<r<<" "<<det<<"\n";
    for(auto i:ri) std::cout<<i<<" "; std::cout<<"\n";
    for(auto j:ci) std::cout<<j<<" "; std::cout<<"\n";
}
