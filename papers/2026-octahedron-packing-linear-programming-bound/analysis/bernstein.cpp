// T193. Exact lower Bernstein bounds on a single cube.
// Read the signed angular power expansion, convert to tensor Bernstein
// coefficients and verify strict positivity using lower integer controls.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <type_traits>
#include <vector>
using namespace std;
using Wide = __int128;
using Small = int64_t;
using Shape = array<int,3>;
constexpr Wide limit = Wide(1)<<123;
constexpr Small bound = Small(1)<<62;
[[noreturn]] void fail(){ cerr<<"invalid input or arithmetic range\n"; exit(2); }
void check(bool b){if(!b) fail();}
Small narrow(Wide v){
    check(v>=-bound && v<bound);
    return static_cast<Small>(v);
}
#include <gmpxx.h>
using Z=mpz_class;
using Row=vector<Z>;
Z choose(int a,int b){ Z v;mpz_bin_uiui(v.get_mpz_t(),a,b);return v; }
Z power(const Z& a,int n){ Z v;mpz_pow_ui(v.get_mpz_t(),a.get_mpz_t(),n);return v; }
Z den(int n){
    Z d=1;
    for(int i=0;i<=n;++i)d=lcm(d,choose(n,i));
    return d;
}
// Perform a triangular change of basis along each fiber. Split off
// the common powers first so the interior operations are additions
// or multiply-adds by the single unsigned integer r^2.
void transform(Row& c,int d,int stride,bool angular,int r=0,int s=1,bool ft=false){
    const int length=d+1,size=int(c.size());
    const Z D=den(d);
    const unsigned long a=ft?0:r*r;
    const Z b=ft?1:36*s*s;
    Row before(length),after(length),x(length);
    for(int i=0;i<=d;i++){
        const Z u=D/choose(d,i);
        before[i]=angular?u:power(b,d-i);
        after[i]=angular?Z(1):Z(u*power(ft?4:b,i));
    }
    for(int p=0;p<size;p+=length*stride)for(int j=0;j<stride;j++){
        for(int i=0;i<=d;i++){
            Z& v=c[p+j+i*stride];
            if(before[i]==1)x[i].swap(v);
            else x[i]=v*before[i];
        }
        if(angular){
            // x_j <- sum_i binom(j,i) x_i
            for(int k=1;k<=d;k++)for(int i=d;i>=k;i--)x[i]+=x[i-1];
        }else if(a){
            // Shift sum_i x_i t^i by t -> t+a.
            for(int k=0;k<d;k++)for(int i=d-1;i>=k;i--)
                mpz_addmul_ui(x[i].get_mpz_t(),x[i+1].get_mpz_t(),a);
        }
        for(int i=0;i<=d;i++){
            Z& v=c[p+j+i*stride];
            if(after[i]==1)v.swap(x[i]);
            else v=x[i]*after[i];
        }
    }
}
struct Controls{
    int n,nu,nw,size;
    bool ft;
    Row c;
    Controls(int m,bool f):n(m),nu(f?m:2*m),nw(nu/3),size((m+1)*(nu+1)*(nw+1)),ft(f),c(size){}
    int pos(int i,int j,int k)const{return (i*(nu+1)+j)*(nw+1)+k;}
    void read(){
        int count;check(bool(cin>>count));check(count>0&&count<=size);
        for(int l=0;l<count;++l){
            int i,j,k;Z v;check(bool(cin>>i>>j>>k>>v));
            check(i>=0&&i<=n && j>=0&&j<=nu && k>=0&&k<=nw && v!=0);
            Z& x=c[pos(i,j,k)]; check(x==0); x=ft?v:-v;
        }
    }
    void convert(int r,int s){
        transform(c,nw,1,true);
        transform(c,nu,nw+1,true);
        transform(c,n,(nu+1)*(nw+1),false,r,s,ft);
    }
    void stretch(int a,int b,int degree,int stride){
        check(a>0&&a<=100 && b>0&&b<=100);
        if(a==b)return;
        Row F(degree+1);
        for(int i=0;i<=degree;++i) F[i]=power(a,i)*power(b,degree-i);
        for(int i=0;i<size;++i)c[i]*=F[(i/stride)%(degree+1)];
    }
    void apply(){
        for(int i=0;i<3;++i){
            int a,b;check(bool(cin>>a>>b));
            stretch(a,b,i==0?n:i==1?nu:nw,i==0?(nw+1)*(nu+1):i==1?nw+1:1);
        }
    }
    void bisect(Row& right){
        const int stride=(nw+1)*(nu+1);
        Row data(n+1);
        right.resize(size);
        for(int i=0;i<stride;++i){
            for(int j=0;j<=n;++j)data[j].swap(c[i+j*stride]);
            for(int j=0;j<=n;++j){
                c[i+j*stride]=data[0]<<(n-j);
                right[i+(n-j)*stride]=data[n-j]<<(n-j);
                for(int k=0;k<n-j;++k)data[k]+=data[k+1];
            }
        }
    }
};
#include <cstring>
struct Stats{
    long long leaves=0,sub=0;
    int depth=0;

};
struct Test {
    Shape dim, stride;

    vector<vector<Wide>> W{140};
    vector<vector<Small>> S{140};
    int size;
    Stats st;
    string path=string(64,'0');
    explicit Test(Shape d):dim(d){
        for(int u:d)check(2<=u&&u<=240);
        stride={d[1]*d[2],d[2],1};
        size=stride[0]*d[0];
        check(size<=2300000);
    }
    // Each lane contains a different fiber. Treat AVX512 as an optional
    // acceleration. The full input of a line is copied before any write.
    template<class T> __attribute__((target_clones("avx512f","avx2","default")))
    void split(const vector<T>& in,int axis,vector<T>& left,vector<T>& right)const{
        const int width=dim[axis],s=stride[axis],rows=size/width;
        using U=uint64_t __attribute__((vector_size(64)));
        using I=int64_t __attribute__((vector_size(64)));
        constexpr bool wide=is_same_v<T,Wide>;
        constexpr int lanes=wide?8:16;
        struct Tile{U x,y;};
        Tile work[240];
        for(int k=0;k<rows;k+=lanes){
            int pos[lanes]={};
            int m=min(rows-k,lanes);
            for(int j=0;j<m;++j)pos[j]=((k+j)/s)*s*width+(k+j)%s;
            for(int i=0;i<width;++i){
                int off=i*s;
                Tile z{};
                if constexpr(wide){
                    for(int j=0;j<m;++j){
                        Wide a=in[pos[j]+off];
                        z.x[j]=uint64_t(a);
                        z.y[j]=uint64_t(a>>64);
                    }
                }else{
                    if(m==lanes&&s>1&&pos[0]+15==pos[15])
                        memcpy(&z,&in[pos[0]+off],sizeof(z));
                    else{
                        T temp[lanes]={};
                        for(int j=0;j<m;++j)temp[j]=in[pos[j]+off];
                        memcpy(&z,temp,sizeof(z));
                    }
                }
                work[i]=z;
            }
            // Fuse eight consecutive rows of the small-integer triangle.
            // A running pair holds the previous entry in each row.
            Tile ends[2][8];
            int r=0;
            auto put=[&](int r,const Tile& l,const Tile& v){
                int a=r*s,b=(width-1-r)*s;
                if constexpr(wide){
                    for(int j=0;j<m;++j){
                        left[pos[j]+a]=Wide((__uint128_t(l.y[j])<<64)|l.x[j]);
                        right[pos[j]+b]=Wide((__uint128_t(v.y[j])<<64)|v.x[j]);
                    }
                }else if(m==lanes&&s>1&&pos[0]+15==pos[15]){
                    memcpy(&left[pos[0]+a],&l,sizeof(l));
                    memcpy(&right[pos[0]+b],&v,sizeof(v));
                }else{
                    T lb[lanes],rb[lanes];
                    memcpy(lb,&l,sizeof(l));
                    memcpy(rb,&v,sizeof(v));
                    for(int j=0;j<m;++j){
                        left[pos[j]+a]=lb[j];
                        right[pos[j]+b]=rb[j];
                    }
                }
            };
            if constexpr(!wide){
                for(;r+8<width;r+=8){
                    const int n=width-r;
                    Tile a0{},a1{},a2{},a3{},a4{},a5{},a6{},a7{};
                    // At the first eight positions the leftmost valid
                    // element is retained, including the original one.
                    for(int i=0;i<n;i++){
                        Tile x=work[i];
                        #define AVGROW(A) { Tile t=x; x.x=U(I(A.x+x.x)>>1); x.y=U(I(A.y+x.y)>>1); A=t; }
                        AVGROW(a0);AVGROW(a1);AVGROW(a2);AVGROW(a3);
                        AVGROW(a4);AVGROW(a5);AVGROW(a6);AVGROW(a7);
                        #undef AVGROW
                        if(i>=8)work[i-8]=x;
                        else {
                            switch(i){
                              case 0:ends[0][0]=a0;break;
                              case 1:ends[0][1]=a1;break;
                              case 2:ends[0][2]=a2;break;
                              case 3:ends[0][3]=a3;break;
                              case 4:ends[0][4]=a4;break;
                              case 5:ends[0][5]=a5;break;
                              case 6:ends[0][6]=a6;break;
                              case 7:ends[0][7]=a7;break;
                            }
                        }
                    }
                    ends[1][0]=a0;ends[1][1]=a1;ends[1][2]=a2;ends[1][3]=a3;
                    ends[1][4]=a4;ends[1][5]=a5;ends[1][6]=a6;ends[1][7]=a7;
                    for(int j=0;j<8;j++)put(r+j,ends[0][j],ends[1][j]);
                }
            }
            for(;r<width;r++){
                auto l=work[0],v=work[width-1-r];
                put(r,l,v);
                U x=l.x,y=l.y;
                for(int i=0;i<width-1-r;++i){
                    Tile t=work[i+1];
                    U p=x+t.x,q=y+t.y;
                    if constexpr(wide){
                        q-=U(p<x);
                        work[i].x=(p>>1)|(q<<63);
                    }else work[i].x=U(I(p)>>1);
                    work[i].y=U(I(q)>>1);
                    x=t.x;y=t.y;
                }
            }
        }
    }
    template<class T> __attribute__((target_clones("avx512f","avx2","default")))
    int minimum(const vector<T>& a)const{
        if constexpr(is_same_v<T,Small>){
            using I=int64_t __attribute__((vector_size(64)));
            I w;
            const int m=int(a.size());
            int i=0;
            if(m>=8){
                memcpy(&w,&a[0],64);i=8;
                for(;i+8<=m;i+=8){
                    I v;
                    memcpy(&v,&a[i],64);
                    w=w<v?w:v;
                }
                Small v=w[0];for(int j=1;j<8;j++)v=min(v,w[j]);
                for(;i<m;i++)v=min(v,a[i]);
                if(v>0)return -1;
                for(i=0;i+8<=m;i+=8){
                    I z;
                    memcpy(&z,&a[i],64);
                    I k=z==v;
                    if(k[0]|k[1]|k[2]|k[3]|k[4]|k[5]|k[6]|k[7])break;
                }
                for(;i<m;i++)if(a[i]==v)return i;
                fail();
            }
        }
        auto it=min_element(a.begin(),a.end());
        return *it>0?-1:int(it-a.begin());
    }
    template<class T> bool verify(const vector<T>& a,int h){
        int p=minimum(a);
        if(p<0){
            ++st.leaves;
            st.depth=max(st.depth,h);

            return true;
        }
        // The second differences only select a coordinate to subdivide.
        int axis=-1; Wide v=a[p];
        Wide best=-1;
        for(int i=0;i<3;++i){
            int d=dim[i]-1,s=stride[i],j=(p/s)%(d+1);
            if(j==0 || j==d) continue;
            Wide z=Wide(a[p-s])+a[p+s]-2*v;
            Wide rank=(z>=(Wide(1)<<111)) ? (Wide(1)<<111)+(z>>13)*j*(d-j)/d :
                      min(Wide(1)<<111,z*j*(d-j)/d);
            if(rank>best){axis=i;best=rank;}
        }
        bool blocked=axis<0||h>=64;
        for(int i:{0,dim[0]-1}) for(int j:{0,dim[1]-1}) for(int k:{0,dim[2]-1})
            if(a[i*stride[0]+j*stride[1]+k]<=0){blocked=true;}
        if(blocked){
            if constexpr(is_same_v<T,Wide>){
                cout<<"unresolved "<<path.substr(0,h)<<" minimum index "<<p<<endl;
            }
            return false;
        }
        // Try a faster, downward-rounded copy of this entire subtree.
        // Discard failed attempts and split the original wide block.
        if constexpr(is_same_v<T,Wide>){
            if(h>=3){
                Wide largest=max(-v,*max_element(a.begin(),a.end()));
                int shift=0;
                while((largest>>shift)>=bound)++shift;
                auto& data=S[h];data.resize(size);
                for(int i=0;i<size;++i)data[i]=narrow(a[i]>>shift);
                Stats before=st;
                if(verify(data,h))return true;
                st=before;
            }
        }
        auto& buf=[&]() -> auto& {if constexpr(is_same_v<T,Wide>)return W;else return S;}();
        vector<T>& left=buf[2*h+2];vector<T>& right=buf[2*h+3];
        left.resize(size);right.resize(size);
        split(a,axis,left,right);
        ++st.sub;
        if constexpr(is_same_v<T,Wide>)path[h]=char('a'+axis);
        if(!verify(left,h+1))return false;
        if constexpr(is_same_v<T,Wide>)path[h]=char('A'+axis);
        return verify(right,h+1);
    }
    bool run(const Row& c){
        check(size_t(size)==c.size());
        Z m=0;
        for(const auto& x:c)if(abs(x)>m)m=abs(x);
        check(m>0);
        size_t bits=mpz_sizeinbase(m.get_mpz_t(),2);
        size_t shift=bits>123?bits-123:0;
        vector<Wide> a(size);
        Z t;
        for(int i=0;i<size;++i){
            mpz_fdiv_q_2exp(t.get_mpz_t(),c[i].get_mpz_t(),shift);
            bool negative=t<0;
            if(negative)t=-t;
            check(mpz_sizeinbase(t.get_mpz_t(),2)<=124);
            Wide v=0;
            size_t count=0;
            mpz_export(&v,&count,-1,sizeof(v),0,0,t.get_mpz_t());
            check(count<=1 && v>=0 && v<=limit);
            a[i]=negative?-v:v;
        }
        if(!verify(a,0))return false;
        check(st.sub+1==st.leaves);
        cout<<"shift "<<shift<<" leaves "<<st.leaves<<" depth "<<st.depth<<endl;
        return true;
    }
};
// Compare the vector halves against an independent scalar triangle,
// including carries, negative odd values and partially filled tiles.
template<class T> void crosscheck(){
    const Shape d{9,17,11};
    Test test(d);
    const T cap=is_same_v<T,Wide>?T(limit):T(bound);
    vector<T> a(test.size),l(test.size),r(test.size);
    for(int i=0;i<test.size;i++){
        T u=cap-1-i*507;
        if(i%3==0)u=i*259+1;
        if(i%7==0)u=cap/3+i;
        a[i]=i%5<2?u:-u;
    }
    a[133]=-cap;
    check(test.minimum(a)==133);
    for(int k=0;k<3;k++){
        test.split(a,k,l,r);
        int step=test.stride[k];
        for(int i=0;i<test.size;++i)if(!(i/step%d[k])){
            Wide b[17];
            for(int j=0;j<d[k];j++)b[j]=a[i+j*step];
            for(int j=0;j<d[k];j++){
                int last=d[k]-1-j;
                check(l[i+j*step]==b[0]&&r[i+last*step]==b[last]);
                for(int t=0;t<last;t++){
                    Wide z=b[t]+b[t+1];
                    b[t]=z/2-(z<0&&z%2!=0);
                }
            }
        }
    }
}
// Test the in-place transforms against the defining binomial formulas.
void cross_transform(){
    constexpr int n=13;
    Row x(2*(n+1));
    Z D=den(n);
    for(int i=0;i<int(x.size());i++)x[i]=(i*73+5)%37-17;
    for(int mode:{0,1,2}){
        Row y=x;
        transform(y,n,2,mode==0,163,20,mode==1);
        for(int j=0;j<=n;j++)for(int k=0;k<2;k++){
            Z z=0;
            if(mode==0){
                for(int i=0;i<=j;i++)
                    z+=x[2*i+k]*choose(j,i)*(D/choose(n,i));
            }else{
                Z a=mode==1?0:163*163,b=mode==1?1:36*20*20;
                for(int i=j;i<=n;i++)
                    z+=x[2*i+k]*choose(i,j)*power(a,i-j)*power(b,n-i+j)
                       *power(mode==1?4:1,j)*(D/choose(n,j));
            }
            check(z==y[2*j+k]);
        }
    }
}
int main(){
    cross_transform();
    crosscheck<Wide>();crosscheck<Small>();
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
    int n,ft,r,s,split;
    check(bool(cin>>n>>ft>>r>>s>>split));
    check(3<=n && n<=117 && (ft==0||ft==1));
    check(r>0 && r<=6000 && s>0 && s<=6000 && (split==0||split==1));
    Controls b(n,ft);
    b.read();b.convert(r,s);b.apply();
    string extra;
    check(!(cin>>extra));
    Row right;
    if(split){
        b.bisect(right);
        b.stretch(ft?5:3,ft?3:2,n,(b.nu+1)*(b.nw+1));
    }
    Shape d{n+1,b.nu+1,b.nw+1};
    cout<<"shape "<<d[0]<<" "<<d[1]<<" "<<d[2]<<" ";
    if(!Test(d).run(b.c))return 1;
    if(split){
        b.c.swap(right);
        b.bisect(right);
        b.stretch(ft?5:4,ft?4:3,n,(b.nu+1)*(b.nw+1));
        cout<<"middle ";
        if(!Test(d).run(b.c))return 1;
        // Cover the last quarter with a further positive radial change.
        b.c.swap(right);
        b.stretch(ft?2:1,ft?5:2,n,(b.nu+1)*(b.nw+1));
        cout<<"right ";
        if(!Test(d).run(b.c))return 1;
    }
}
