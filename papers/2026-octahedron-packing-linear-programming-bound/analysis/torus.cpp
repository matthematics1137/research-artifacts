// Fixed point Taylor enclosures for all simplices of one torus.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Z=mpz_class;
using I=int64_t;
using W=__int128;
using Poly=vector<W>;
using V=array<int,3>;
using Exp=array<int,4>;
void check(bool ok){if(!ok)exit(2);}
// Terms and bounds for the delivered inputs are derived in proof.md §6.
// A Taylor power is below 128*2^53. Absolute phase weights sum to
// less than 512*2^56, so every direct sum is below 2^125 in magnitude.
// Each argument is below (105/16)*2^58. The recurrence widens before
// multiplying, truncates toward zero, then checks the new power.
constexpr I unit=I(1)<<53;
constexpr I phaseUnit=I(1)<<56;
constexpr I argUnit=I(1)<<58;
constexpr int side=27;
I fixed(const Z& a,const Z& div,I limit){
    Z v=a/div;
    check(abs(v)<limit && v.fits_slong_p());
    return v.get_si();
}
int dot(V a,V b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
V readV(int limit){
    V v;
    for(int& i:v)check(bool(cin>>i)&&-limit<=i&&i<=limit);
    return v;
}
W up(W x,W y){return x/y+(x%y>0);}
int binom[side][side],index3[side][side][side];
int id(Exp e){return index3[e[1]][e[2]][e[3]];}
struct Rule{int src,mul;};
struct Test{
    int d;
    vector<Exp> E;
    vector<vector<Rule>> rules[3];
    long long splits=0,leaves=0;
    int depth=0;
    explicit Test(int d_):d(d_){
        for(int i=0;i<=d;i++){
            binom[i][0]=binom[i][i]=1;
            for(int j=1;j<i;j++)binom[i][j]=binom[i-1][j]+binom[i-1][j-1];
        }
        for(int i=0;i<=d;i++)for(int j=0;j<=d-i;j++)for(int k=0;k<=d-i-j;k++){
            index3[i][j][k]=int(E.size());
            E.push_back({d-i-j-k,i,j,k});
        }
        for(int r=0;r<3;r++)for(auto e:E){
            vector<Rule> v;
            int a=e[r+1];
            for(int b=0;b<=a;b++){e[r+1]=b;v.push_back({id(e),binom[a][b]});}
            rules[r].push_back(v);
        }
    }
    // At fixed total order k the binomial row weights are at most
    // binom(d,k) in sum, cancelled by the divisor in the input.
    // Each partial transform is below 27*65538*2^69 < 2^90.
    // Before division a midpoint sum is below 2^(90+26).
    void convert(Poly& f) const {
        Poly g(f.size());
        for(const auto& round:rules){
            for(size_t i=0;i<E.size();i++){
                W s=0;
                for(auto t:round[i])s+=f[t.src]*t.mul;
                g[i]=s;
            }
            f.swap(g);
        }
    }
    Poly half(const Poly& h,int i,int j) const {
        Poly f(h.size());
        for(size_t k=0;k<E.size();k++){
            Exp a=E[k];
            int b=a[i];
            W s=0;
            for(int r=0;r<=b;r++){
                s+=h[id(a)]*binom[b][r];
                --a[i];++a[j];
            }
            f[k]=up(s,W(1)<<b);
        }
        return f;
    }
    using Simplex=array<array<I,4>,4>;
    bool verify(const Poly& h,bool zero,bool triangle,int level,Simplex x={}){
        // Original barycentric coordinates in units 2^-60 are exact
        // through depth 60. Squared distances are at most 4*2^120.
        // Neither distances nor curvature scores decide acceptance.
        if(!level)for(int i=0;i<4;i++)x[i][i]=I(1)<<60;
        int pos=-1;
        for(size_t i=0;i<E.size();i++){
            Exp e=E[i];
            if(triangle&&e[1])continue;
            if(h[i]<0)continue;
            if(*max_element(e.begin(),e.end())==d){
                if(!zero||e[0]!=d||h[i]!=0)return false;
            }
            if(h[i]>0&&(pos<0||h[i]>h[pos]))pos=int(i);
        }
        bool mixed=false;
        if(zero)for(int r=1;r<4;r++)for(int t=r+1;t<4;t++){
            if(triangle&&r==1)continue;
            Exp u{d-2,0,0,0};
            ++u[r];++u[t];
            Exp b=u,c=u;
            ++b[0];--b[r];++c[0];--c[t];
            if(h[id(u)]>0&&h[id(b)]==0&&h[id(c)]==0)mixed=true;
        }
        if(pos<0){depth=max(depth,level);++leaves;return true;}
        if(level>=60)return false;
        auto a=E[pos];
        int i=-1,j=-1;
        W best=-1;
        if(mixed)a={0,int(!triangle),1,1};

        for(int r=0;r<4;r++)if(a[r])for(int t=r+1;t<4;t++)if(a[t]){
            Exp u=a,v=a;
            W rank=0;
            if(!mixed){
                --u[r];++u[t];--v[t];++v[r];
                rank=(2*h[pos]-h[id(u)]-h[id(v)])*a[r]*a[t];
            }
            if(level>=3||mixed){
                rank=0;
                for(int j0=0;j0<4;j0++){
                    W v=x[r][j0]-x[t][j0];
                    rank+=v*v;
                }
            }
            if(rank>best){i=r;j=t;best=rank;}
        }
        check(i>=0&&j>=0);
        ++splits;
        Simplex y=x;
        for(int r=0;r<4;r++)x[i][r]=y[j][r]=(x[i][r]+x[j][r])/2;
        return verify(half(h,i,j),zero&&i!=0,triangle,level+1,x)&&
               verify(half(h,j,i),zero&&j!=0,triangle,level+1,y);
    }
};
struct Point{V x;int anchor;V flat;};
// Inputs to the dot products are bounded independently before this loop.
W inner(const I *a,const I *b,int n){
    W s=0;
    for(int j=0;j<n;j++)s+=W(a[j])*b[j];
    return s;
}
// For n >= 5 evaluate all vertex phases by three length-n transforms.
// The vectors (0,0,2r), 0 <= r < 19, represent D3 / L.  At
// x=(0,0,2r)+zB the phase in turns is 2r*t3/M + z.k/n.
// Products use signed 128 bits, with a 46-bit fractional part
// between passes. The trigonometric factors have 59 fractional bits.
// Any intermediate normalized sum has magnitude below 65537.
// The raw sum, before its shift by 59, is below 65537*2^105.
// The signed right shift in C++20 rounds down, including at negatives.
struct Pair {I a=0,b=0;};
struct Sum {
    W a=0,b=0;
    void add(Pair x,Pair y){
        a+=W(x.a)*y.a-W(x.b)*y.b;
        b+=W(x.b)*y.a+W(x.a)*y.b;
    }
    Pair rounded()const{
        W v=a>>59,w=b>>59;
        check(min(v,w)>-(W(1)<<63)&&max(v,w)<(W(1)<<63));
        return {I(v),I(w)};
    }
};
int modp(int a,int p){return (a%p+p)%p;}
constexpr V base[3]={{-2,3,1},{1,-2,3},{3,1,-2}};
constexpr V dual[3]={{1,11,7},{7,1,11},{11,7,1}};
int indexV(V v,int n){
    return (modp(v[0],n)*n+modp(v[1],n))*n+modp(v[2],n);
}
void fourier(const vector<V>& t,const vector<I>& w,int M,const vector<Z>& tr,const Z& S,
             const vector<Point>& pts,const vector<I>& power,const Test& test,
             const vector<W>& rem,W pad, vector<Poly>& out){
    const int N=int(t.size()),n=M/38,Q=n*n*n,len=int(test.E.size());
    constexpr I phase=I(1)<<59;
    vector<Pair> tw(M);
    for(int j=0;j<M;j++)
        tw[j]={fixed(tr[j]*phase,S,phase+2),fixed(-tr[M+j]*phase,S,phase+2)};
    vector<int> idx(N);
    vector<Pair> roots(19*N);
    for(int j=0;j<N;j++){
        V k;
        for(int a=0;a<3;a++){
            int u=dot(t[j],base[a]);check(u%38==0);
            k[a]=u/38;
        }
        idx[j]=indexV(k,n);
        for(int r=0;r<19;r++)roots[r*N+j]=tw[modp(2*r*t[j][2],M)];
    }
    vector<vector<array<int,2>>> ids(19);
    for(int i=0;i<int(pts.size());i++){
        V v=pts[i].x;
        int r=0;
        while(r<19&&modp(dot(v,dual[0])-14*r,38))++r;
        check(r<19);
        v[2]-=2*r;
        V z;
        for(int a=0;a<3;a++){
            int u=dot(v,dual[a]);check(u%38==0);z[a]=u/38;
        }
        ids[r].push_back({i,indexV(z,n)});
    }
    Pair root[8][8];
    for(int x=0;x<n;x++)for(int j=0;j<n;j++)root[x][j]=tw[x*j%n*38];
    vector<Pair> a(Q),b(Q);
    vector<I> values(N);
    vector<Sum> acc(Q);
    for(int l=0;l<len;l++){
        auto e=test.E[l];int k=test.d-e[0];
        W div=(W(1)<<40)*binom[test.d][k];
        if(k==test.d){
            W upper=up(rem[l]+pad,div);
            for(auto& h:out)h[l]=upper;
            continue;
        }
        for(int j=0;j<N;j++){
            W val=(W(power[l*N+j])*w[j])>>63;  // 53+56-46
            check(val>-(W(1)<<63)&&val<(W(1)<<63));
            values[j]=I(val);
        }
        for(int r=0;r<19;r++){
            if(ids[r].empty())continue;
            fill(acc.begin(),acc.end(),Sum{});
            for(int j=0;j<N;j++){
                Sum& p=acc[idx[j]];
                Pair rt=roots[r*N+j];
                p.a+=W(values[j])*rt.a;
                p.b+=W(values[j])*rt.b;
            }
            for(int i=0;i<Q;i++)a[i]=acc[i].rounded();
            for(int stride=1;stride<Q;stride*=n){
                for(int off=0;off<Q;off+=n*stride)for(int i=off;i<off+stride;i++)
                    for(int x=0;x<n;x++){
                        Sum t0;
                        for(int j=0;j<n;j++)t0.add(a[i+j*stride],root[x][j]);
                        b[i+x*stride]=t0.rounded();
                    }
                a.swap(b);
            }
            for(auto [i,z]:ids[r]){
                Pair p=a[z];
                W v=k%2?-W(p.b):W(p.a);
                if(k%4>=2)v=-v;
                if(!k)v+=W(1)<<46;
                const auto& pt=pts[i];
                if(pt.anchor&&(!k||(k==1&&pt.flat[e[1]?0:e[2]?1:2])))out[i][l]=0;
                else out[i][l]=up(v*(W(1)<<63)+pad,div);
            }
        }
    }
}

int main(){
    ios::sync_with_stdio(false);cin.tie(nullptr);
    int M,d,N,G;
    Z omega,S;
    mpz_ui_pow_ui(S.get_mpz_t(),10,80);
    check(bool(cin>>M>>d>>N>>G>>omega));
    check(76<=M&&M<=304&&M%38==0&&d>=6&&d<side&&d%2==0);
    check(N>0&&N<=17000&&G>0&&G<=24&&omega>0&&omega<S);
    vector<Z> tr(2*M);
    for(Z& x:tr)check(bool(cin>>x)&&abs(x)<=S+1);
    vector<V> t(N);
    vector<I> weights(N),tab(M<190?N*2*M:0);
    Z sum=0;
    for(int r=0;r<N;r++){
        t[r]=readV(300);
        Z z;check(bool(cin>>z)&&z>0&&z<2*S);
        sum+=z;
        weights[r]=fixed(z*phaseUnit,S,2*phaseUnit);
        if(M<190)for(int j=0;j<2*M;j++)tab[r*2*M+j]=fixed(z*tr[j]*phaseUnit,S*S,3*phaseUnit);
    }
    check(sum<512*S);
    Test test(d);
    int all=0,anchors=0;
    const int len=int(test.E.size());
    // In units 2^109 the error allowed is 2^-29, including the
    // four Fourier passes at 46 fractional bits. See section 6.
    const W pad=W(1)<<80;
    for(int u=0;u<G;u++){
        // A point is bounded by 400 per coordinate and a frequency by
        // 300. Even before reduction their dot product fits a signed int.
        int count;check(bool(cin>>count)&&count>=1&&count<=5000);
        V edges[3];for(V& e:edges)e=readV(1);
        const bool triangle=edges[0]==V{};
        vector<Point> vertices(count);
        for(Point& pt:vertices){
            pt.x=readV(400);
            check(bool(cin>>pt.anchor)&&(pt.anchor==0||pt.anchor==1));
            pt.flat=readV(1);
            anchors+=pt.anchor;
        }
        vector<I> power(len*N);
        vector<array<I,3>> coord(N);
        for(int j=0;j<N;j++)for(int i=0;i<3;i++){
            int q=dot(t[j],edges[i]);
            check(abs(q)<=320);
            coord[j][i]=fixed(omega*q*argUnit,S,105*(argUnit/16));
        }
        fill_n(power.data(),N,unit);
        vector<W> rem(len);
        for(int l=1;l<len;l++){
            Exp e=test.E[l];
            int k=d-e[0];
            int i=e[3]?2:e[2]?1:0;
            --e[i+1];
            const I *a=&power[id(e)*N];
            I *b=&power[l*N];
            for(int j=0;j<N;j++){
                W v=(W(a[j])*coord[j][i])/(W(argUnit)*k);
                check(-128*W(unit)<v&&v<128*W(unit));
                b[j]=I(v);
                if(k==d)b[j]=abs(b[j]);
            }
            if(k==d)rem[l]=inner(b,weights.data(),N);
        }
        if(M>=190){
            vector<Poly> h(count,Poly(len));
            fourier(t,weights,M,tr,S,vertices,power,test,rem,pad,h);
            for(int a=0;a<count;a++){
                auto& pt=vertices[a];
                test.convert(h[a]);
                if(!test.verify(h[a],pt.anchor,triangle,0)){
                    cout<<"unresolved "<<u<<" "<<a<<" at";
                    for(int i:pt.x)cout<<" "<<i;
                    cout<<" after "<<all<<"\n";return 1;
                }
                ++all;
            }
            continue;
        }
        constexpr int block=12;
        vector<I> phases(block*2*N);
        vector<Poly> h(block,Poly(len));
        for(int start=0;start<count;start+=block){
            int size=min(block,count-start);
            for(int a=0;a<size;a++){
                auto& pt=vertices[start+a];
                for(int j=0;j<N;j++){
                    int z=(dot(t[j],pt.x)%M+M)%M;
                    for(int b=0;b<2;b++)phases[(2*a+b)*N+j]=tab[(2*j+b)*M+z];
                }
            }
            for(int l=0;l<len;l++){
                auto e=test.E[l];
                int k=d-e[0];
                for(int a=0;a<size;a++){
                    W val;
                    if(k==d)val=rem[l];
                    else{
                        val=inner(&power[l*N],&phases[(2*a+k%2)*N],N);
                        if(k%4>=2)val=-val;
                    }
                    if(!k)val+=W(unit)*phaseUnit;
                    const Point& pt=vertices[start+a];
                    if(pt.anchor&&(!k||(k==1&&pt.flat[e[1]?0:e[2]?1:2])))h[a][l]=0;
                    else h[a][l]=up(val+pad,(W(1)<<40)*binom[d][k]);
                }
            }
            for(int a=0;a<size;a++){
                auto& pt=vertices[start+a];
                test.convert(h[a]);
                if(!test.verify(h[a],pt.anchor,triangle,0)){
                    cout<<"unresolved "<<u<<" "<<start+a<<" at";
                    for(int i:pt.x)cout<<" "<<i;
                    cout<<" after "<<all<<"\n";return 1;
                }
                ++all;
            }
        }
    }
    string extra;check(!(cin>>extra));
    check(test.leaves==test.splits+all);
    cout<<"Taylor "<<d<<", terms "<<N<<" shapes "<<G<<" simplices "<<all
        <<" anchored "<<anchors<<" leaves "<<test.leaves<<" depth "<<test.depth<<"\n";
}
