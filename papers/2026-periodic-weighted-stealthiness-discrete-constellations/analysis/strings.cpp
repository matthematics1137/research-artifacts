// Check all relative sign patterns and all triples in one oriented cell.
// Permuting coordinates and reversing signs move every cell to this one.
#include <bit>
#include <cstdint>
#include <cstdio>
#include <algorithm>
#include <array>

static int distance(unsigned a, unsigned b) {
    return std::popcount(a ^ b);
}

int main() {
    std::array<int, 4> signs{};
    constexpr unsigned size = 1U << 6;
    for (unsigned mask=1; mask<size; ++mask) {
        const int d = distance(mask,0);
        if (d>3) continue;
        for (unsigned x=0; x<size; ++x) {
            int sum=0;
            for (unsigned y=0; y<size; ++y) {
                const int l=std::popcount(x & y);
                const int r=std::popcount((x ^ mask) & y);
                const int target=std::popcount(mask & y);
                if ((l+r)%2!=target%2) return 1;
                sum+=target%2 ? -1:1;
                ++signs[d];
            }
            if (sum!=0) return 2;
        }
    }
    int near=0,far=0,outside=0;
    for (unsigned x=0; x<size; ++x)
    for (unsigned y=x+1; y<size; ++y)
    for (unsigned z=y+1; z<size; ++z) {
        const int d=std::min({distance(x,y),distance(y,z),distance(x,z)});
        if (d<=3) { ++near; continue; }
        ++far;
        // The remaining two triple signs are equal for the targets.
        for (unsigned t=0; t<4*size; ++t) {
            const int count=(distance(x,t)<=1)+(distance(y,t)<=1)+(distance(z,t)<=1);
            if (count>1) return 3;
            ++outside;
        }
    }
    if (near+far!=41664 || near==0 || far==0 || outside!=256*far) return 4;
    std::printf("%d %d %d %d %d %d\n",signs[1],signs[2],signs[3],near,far,outside);
}
