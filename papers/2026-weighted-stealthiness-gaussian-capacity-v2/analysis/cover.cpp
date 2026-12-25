#include <algorithm>
#include <array>
#include <climits>
#include <type_traits>
#include <utility>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using I=int64_t;
using H=__int128;
// The C++20 signed right shift rounds toward negative infinity.
constexpr I S=I(1)<<34;
I G,mid,rad,endgrid,N,D;
int profiles;
struct Failure {const char *msg;};
[[noreturn]] void fail(const char *msg){throw Failure{msg};}
I read1(){
 I x=0;
 if(fread(&x,sizeof(x),1,stdin)!=1) fail("short header");
 return x;
}
vector<I> readn(I n){
 if(n<=0||n>600000)fail("bad array size");
 vector<I> v(n);
 if(fread(v.data(),sizeof(I),size_t(n),stdin)!=size_t(n))fail("short array");
 return v;
}
inline I narrow(H x){
 if(x<=INT64_MIN||x>INT64_MAX)fail("integer exceeds signed 64 bit range");
 return I(x);
}
// Keep both interval endpoints in the symmetric signed range.
inline I add64(I a,I b){return narrow(H(a)+b);}
inline I sub64(I a,I b){return narrow(H(a)-b);}
inline I neg64(I a){return narrow(-H(a));}
int as_int(H x){
 if(x<INT_MIN||x>INT_MAX)fail("integer exceeds index range");
 return int(x);
}
inline I fl(H a,I b=S){
 if(b<=0)fail("nonpositive divisor");
 if(b==S)return narrow(a>>34);
 return narrow(a/b-(a<0&&a%b!=0));
}
inline I ce(H a,I b=S){
 if(b<=0)fail("nonpositive divisor");
 if(b==S)return narrow((a>>34)+((a&(S-1))!=0));
 return narrow(a/b+(a>0&&a%b!=0));
}
struct B{
 I l,h;
 B(I v=0):l(v),h(v){}
 B(I a,I b):l(a),h(b){if(a>b)fail("reversed interval");}
 I mag()const{return max(neg64(l),h);}
};
B hull(B a,B b){return {min(a.l,b.l),max(a.h,b.h)};}
inline B operator+(B a,B b){return {add64(a.l,b.l),add64(a.h,b.h)};}
inline B operator-(B a,B b){return {sub64(a.l,b.h),sub64(a.h,b.l)};}
inline B operator*(B a,B b){
 if(b.l>=0){
  return {fl(H(a.l)*(a.l<0?b.h:b.l)),ce(H(a.h)*(a.h<0?b.l:b.h))};
 }
 if(b.h<=0){
  return {fl(H(a.h)*(a.h<0?b.h:b.l)),ce(H(a.l)*(a.l<0?b.l:b.h))};
 }
 H p=H(a.l)*b.l,q=H(a.h)*b.h,r=H(a.l)*b.h,s=H(a.h)*b.l;
 return {fl(min(min(p,q),min(r,s))),ce(max(max(p,q),max(r,s)))};
}
B operator/(B a,B b){
 if(b.l<=0)fail("nonpositive interval divisor");
 return {fl(H(a.l)*S,a.l<0?b.l:b.h),ce(H(a.h)*S,a.h<0?b.h:b.l)};
}
B sq(B a){B b=a*a;return {max(I(0),b.l),b.h};}
B rat(I a,I b){return {fl(H(a)*S,b),ce(H(a)*S,b)};}
struct Range{
 vector<vector<B>> v;
 void init(vector<B>&&a){
  v.push_back(move(a));
  while(v.back().size()>1){
   auto &u=v.back();vector<B> b;
   for(size_t i=0;i<u.size();i+=2)b.push_back(hull(u[i],u[min(i+1,u.size()-1)]));
   v.push_back(move(b));
  }
 }
 B get(int a,int b)const{
  if(a<0||a>b||size_t(b)>=v[0].size())fail("bad hull query");
  B res=v[0][a];
  for(int k=0;a<=b;k++,a/=2,b/=2){
   if(a%2)res=hull(res,v[k][a++]);
   if(!(b%2))res=hull(res,v[k][b--]);
   if(b<a)break;
  }
  return res;
 }
};
struct Function{
 int m,off,n;
 vector<I> v,pad;
 Range slopes,vals;
 void init(int den,int offset,int length){
  if(den<=0||length<=0)fail("invalid function dimensions");
  n=length;m=den;off=offset;v=readn(n+1);
  auto dd=off?readn(n):vector<I>(n,4*S/(m*I(m))+1);
  vector<B> sl,va;
  for(int i=0;i<n;i++){
   I a=v[i],b=v[i+1],w=add64(dd[i]/8,4);
   if(a< -10000000*S||a>10000000*S||b< -10000000*S||b>10000000*S||dd[i]<0||dd[i]>2048*S)
    fail("invalid function data");
   pad.push_back(w);
   va.emplace_back(sub64(min(a,b),w),add64(max(a,b),w));
   sl.emplace_back(narrow((H(b)-a-dd[i]-5)*m),narrow((H(b)-a+dd[i]+5)*m));
  }
  vals.init(move(va));slopes.init(move(sl));
 }
 int idx(I a)const{return as_int(H(fl(H(a)*m))+off);}
 B at(I a,int i)const{
  I w=narrow(H(a)*m+H(off-i)*S);
  if(w<0||w>S)fail("invalid interpolation weight");
  I v0=add64(v[i],fl(H(w)*(H(v[i+1])-v[i])));
  return {sub64(v0,pad[i]),add64(v0,pad[i])};
 }
 B get(B a,B *s=nullptr)const{
  bool neg=!off&&a.l<0;
  if(neg)a={0,max(I(0),a.h)};
  int i=idx(a.l),j=idx(a.h);
  if(i<0||i>j||j>=n)fail("argument outside table");
  if(s){*s=slopes.get(i,j);if(neg)*s=hull(*s,0);}
  B w=hull(at(a.l,i),at(a.h,j));
  if(i<j){I p=max(pad[i],pad[j]);w=hull(w,B(sub64(v[i+1],p),add64(v[i+1],p)));w=hull(w,B(sub64(v[j],p),add64(v[j],p)));if(i+1<j)w=hull(w,vals.get(i+1,j-1));}
  if(!off)w.l=max(I(0),w.l);
  return w;
 }
}J,P[78];
I fourth[78];
constexpr int hop=4;

// Local powers reduce cancellation in the joint radial polynomial.
constexpr int shifts=8, stride=16, maxp=12;
constexpr I origin[]={-3*S/4,-S/2,-S/4,0,S/4,S/2,11*S/16,7*S/8};
int near_index(B x){
 H s=H(x.l)+x.h;
 int i=0;while(i+1<shifts&&s>origin[i]+origin[i+1])i++;
 return i;
}
struct Matrix {B a[maxp][maxp];};
void shift_matrix(Matrix &m,B x,B y){
 // Scale the quotient once per synthetic division.
 for(int k=0;k<profiles-1;k++)
  for(int i=profiles-1;i>k;i--)
   for(int j=0;j<profiles;j++){
    B &a=m.a[i][j];
    m.a[i-1][j]=m.a[i-1][j]+a*x;
    if(profiles>8)a=B(fl(a.l,4),ce(a.h,4));
   }
 for(int k=0;k<profiles-1;k++)
  for(int j=profiles-1;j>k;j--)
   for(int i=0;i<profiles;i++){
    B &a=m.a[i][j];
    m.a[i][j-1]=m.a[i][j-1]+a*y;
    if(profiles>8)a=B(fl(a.l,4),ce(a.h,4));
   }
}
void translate(Matrix &m,int p,int q){shift_matrix(m,origin[p],origin[q]);}
vector<Matrix> angularBasis;

void read_angular(){
 int m=as_int(read1());
 if(m<4||m>30)fail("bad angular degree");
 for(int l=0;l<=m;l++){
  I u=read1();
  if(u<0||u>S)fail("angular loss");

  Matrix a;
  for(int i=0;i<profiles;i++)for(int j=i;j<profiles;j++){
   I w=read1();
   a.a[i][j]=a.a[j][i]=B(narrow(w),add64(w,1));
  }
  angularBasis.push_back(a);
 }
}
struct Coeff {
 Matrix value,der;
 void join(const Coeff &u){
  for(int i=0;i<profiles;i++)for(int j=0;j<profiles;j++){
   value.a[i][j]=hull(value.a[i][j],u.value.a[i][j]);
   der.a[i][j]=hull(der.a[i][j],u.der.a[i][j]);
  }
 }
};
struct PolyRange {
 vector<vector<Coeff>> levels;
 void build(int h,int k){
  const int n=P[0].n;
  vector<Coeff> data;
  if(n%hop||stride%hop)fail("angular mesh");
  int cells=n/hop;
  vector<Matrix> samples(cells+1);
  Matrix fourths;
  int pos=0;
  for(int i=0;i<profiles;i++)for(int j=i;j<profiles;j++){
   I c=fourth[pos++];
   if(c<=0||c>S)fail("angular fourth derivative");
   fourths.a[i][j]=fourths.a[j][i]=B(neg64(c),c);
  }
  translate(fourths,h,k);
  for(int a=0;a<=cells;a++){
   auto &w=samples[a];
   int index=0;
   for(int i=0;i<profiles;i++)for(int j=i;j<profiles;j++){
    I v=P[index++].v[a*hop];
    w.a[i][j]=w.a[j][i]=B(v,add64(v,1));
   }
   translate(w,h,k);
  }
  for(int a=0;a<cells;a++){
   Coeff w;
   // No queries in the outer two cells. Bound there by the adjacent in-domain cell.
   int t=clamp(a,1,cells-2);
   for(int i=0;i<profiles;i++)for(int j=0;j<profiles;j++){
    B x=samples[t].a[i][j],y=samples[t+1].a[i][j],diff=y-x;
    B dl=x-samples[t-1].a[i][j],dr=samples[t+2].a[i][j]-y;
    I dd=add64(max((diff-dl).mag(),(dr-diff).mag()),fourths.a[i][j].mag());
    B r=hull(x,y);
    I pad=add64(dd/8,1);
    w.value.a[i][j]=B(sub64(r.l,pad),add64(r.h,pad));
    w.der.a[i][j]=B(narrow((H(diff.l)-dd)*(D/hop)),narrow((H(diff.h)+dd)*(D/hop)));
   }
   if((a*hop)%stride==0)data.push_back(w);else data.back().join(w);
  }
  levels.push_back(move(data));
  while(levels.back().size()>1){
   auto &u=levels.back();vector<Coeff> l;
   for(size_t a=0;a<u.size();a+=2){
    l.push_back(u[a]);
    if(a+1<u.size())l.back().join(u[a+1]);
   }
   levels.push_back(move(l));
  }
 }
 Coeff get(B z)const{
  int a=P[0].idx(z.l),b=P[0].idx(z.h);
  if(a<hop||a>b||b>=P[0].n-hop)fail("angular range");
  a/=stride;b/=stride;
  Coeff w=levels[0][a];
  for(int k=0;;k++,a/=2,b/=2){
   if(a%2)w.join(levels[k][a++]);
   if(!(b%2))w.join(levels[k][b--]);
   if(b<a)break;
  }
  return w;
 }
} pre[shifts][shifts];
Range M,Ms;
vector<I> code,ml,mr,group,regime;
struct Jet{
 B v;
 array<B,3> g;
 Jet(B a=B()):v(a){}
 Jet(B a,array<B,3> b):v(a),g(b){}
};
Jet operator+(Jet a,Jet b){return {a.v+b.v,{a.g[0]+b.g[0],a.g[1]+b.g[1],a.g[2]+b.g[2]}};}
Jet operator-(Jet a,Jet b){return {a.v-b.v,{a.g[0]-b.g[0],a.g[1]-b.g[1],a.g[2]-b.g[2]}};}
Jet operator*(Jet a,Jet b){
 Jet y(a.v*b.v);
 for(int i=0;i<3;i++)y.g[i]=a.v*b.g[i]+b.v*a.g[i];
 return y;
}
Jet operator/(Jet a,Jet b){
 Jet y(a.v/b.v);
 for(int i=0;i<3;i++)y.g[i]=(a.g[i]-y.v*b.g[i])/b.v;
 return y;
}
Jet sq(Jet a){Jet y=a*a;y.v=sq(a.v);return y;}
Jet eval(const Function &f,Jet a){
 B s;Jet y(f.get(a.v,&s));
 for(int i=0;i<3;i++)y.g[i]=s*a.g[i];
 return y;
}
B eval(const Function &f,B a){return f.get(a);}
B val(B a){return a;}
B val(Jet a){return a.v;}
void positive(B &a){a={max(I(0),a.l),max(I(0),a.h)};}
void positive(Jet &a){
 if(a.v.h<=0)a=Jet();
 else if(a.v.l<0){positive(a.v);for(B &u:a.g)u=hull(u,0);}
}
// Nested Horner, including both coordinate derivatives and the cosine derivative.
template<class X> X angular(X u,X v,X z,bool center){
 B a=val(u),b=val(v),c=val(z);
 Coeff data;
 auto &zp=data.value.a;auto &dz=data.der.a;
 if(center){
  if constexpr(is_same_v<X,Jet>)fail("unexpected point gradient query");
  int pos=0;
  int k=P[0].idx(c.l);
  // Every component has the same angular mesh. Share the position when
  // the entire point interval fits in a single cell.
  if(k>=0&&k<P[0].n&&P[0].idx(c.h)==k){
   I l=narrow(H(c.l)*D+H(P[0].off-k)*S);
   I r=narrow(H(c.h)*D+H(P[0].off-k)*S);
   for(int i=0;i<profiles;i++)for(int j=i;j<profiles;j++){
    auto &f=P[pos++];I start=f.v[k],pad=f.pad[k];
    H delta=H(f.v[k+1])-start;
    I u0=add64(start,fl(delta*(delta<0?r:l)));
    I u1=add64(start,fl(delta*(delta<0?l:r)));
    zp[i][j]=zp[j][i]=B(sub64(u0,pad),add64(u1,pad));
   }
  }else{
   for(int i=0;i<profiles;i++)for(int j=i;j<profiles;j++)
    zp[i][j]=zp[j][i]=P[pos++].get(c);
  }
 }else{
  int i=near_index(a),j=near_index(b);
  if(i>j){swap(i,j);swap(a,b);swap(u,v);}
  data=pre[i][j].get(c);
  a=a-origin[i];b=b-origin[j];
 }
 B sum,du,dv,dw;
 for(int i=profiles-1;i>=0;i--){
  B row=zp[i][profiles-1],dr,ds;
  if constexpr(is_same_v<X,Jet>)ds=dz[i][profiles-1];
  for(int j=profiles-2;j>=0;j--){
   if constexpr(is_same_v<X,Jet>){dr=dr*b+row;ds=ds*b+dz[i][j];}
   row=row*b+zp[i][j];
  }
  if constexpr(is_same_v<X,Jet>){du=du*a+sum;dv=dv*a+dr;dw=dw*a+ds;}
  sum=sum*a+row;
 }
 if constexpr(is_same_v<X,Jet>){
  Jet result(sum);
  for(int i=0;i<3;i++)result.g[i]=du*u.g[i]+dv*v.g[i]+dw*z.g[i];
  return result;
 }else return sum;
}
// Joint local powers for the large profile family. Evaluated in units of S.
namespace local {
constexpr int R=33;
constexpr I U=I(1)<<46;
vector<I> grid,edge;
template<int ord> struct Polynomial {
 static constexpr int num=(ord+1)*(ord+2)*(ord+3)/6,cut=ord+1;
 struct Pair { I m,e; } coef[num];
 I tail[cut+1],dt[cut+1];
 void add(int i,int j,int k,B w){
    int n=i+j+k;
    if(n<=ord){
     int r1=ord-i+1;
     int pos=num-r1*(r1+1)*(r1+2)/6+j*r1-j*(j-1)/2+k;
     if(w.mag()>(I(1)<<59))fail("Taylor input magnitude");
     I mid=narrow((H(w.l)+w.h)>>1);
     coef[pos]={mid,sub64(w.h,mid)};
    }else{
     // group by min(k,cut), scaling all three input variables by two
     I v=narrow((H(w.mag())+((H(1)<<n)-1))>>n);
     int z=min(k,cut);
     tail[z]=add64(tail[z],v);
     dt[z]=add64(dt[z],narrow(H(v)*n*2));
    }
 }
};
struct Tile {
 Polynomial<5> fast;
 Polynomial<8> full;
};
struct Patch {
 vector<Tile> t;
 vector<vector<Matrix>> tree;
 void build(int o,int p,const vector<vector<I>>&basis);
 void coarse(Matrix &v,int a,int b)const{
  v=tree[0][a];
  for(int k=0;a<=b;k++,a/=2,b/=2){
   auto join=[&](int j){
    const auto &r=tree[k][j];
    for(int i=0;i<profiles;i++)for(int q=0;q<profiles;q++)v.a[i][q]=hull(v.a[i][q],r.a[i][q]);
   };
   if(a%2)join(a++);
   if(!(b%2))join(b--);
   if(a>b)break;
  }
 }
};
Patch patch[R][R];
I org(int i){return (i-16)*(S/16);}
int index(B v){return clamp(as_int(fl(H(v.l)+v.h+S/16,S/8)), -16,16)+16;}
int ang(I v){return int(lower_bound(edge.begin(),edge.end(),v)-edge.begin());}
void Patch::build(int o,int p,const vector<vector<I>>&basis){
 Matrix a[31];
 for(int l=0;l<=30;l++){
  a[l]=angularBasis[l];
  shift_matrix(a[l],org(o),org(p));
 }
 t.resize(grid.size());
 tree.resize(1);tree[0].resize(grid.size());
 for(int i=0;i<profiles;i++)for(int j=0;j<profiles;j++){
  I left[31],width[31];
  for(int l=0;l<=30;l++){
   B x=a[l].a[i][j];
   if(x.mag()>I(1)<<60)fail("shifted input");
   left[l]=x.l;width[l]=x.h-x.l;
  }
  for(size_t r=0;r<grid.size();r++){
   auto &tile=t[r];
   auto &cell=tree[0][r].a[i][j];
   const I *row=basis[r].data();
   H mag=0;
   for(int k=0;k<=30;k++){
    H z=0,loss=0;
    for(int l=k;l<=30;l++){
     I b=*row++;
     z+=H(b)*left[l];
     loss+=H(b<0?-b:b)*width[l]+(left[l]<0?-left[l]:left[l])+width[l];
    }
    B w(narrow((z-loss)>>46),narrow(((z+loss+U-1)>>46)));
    if(k==0)cell=w;
    else mag+=(H(w.mag())+((H(1)<<(3*k))-1))>>(3*k);
    tile.fast.add(i,j,k,w);
    tile.full.add(i,j,k,w);
   }
   cell=B(narrow(H(cell.l)-mag),narrow(H(cell.h)+mag));
  }
 }
 while(tree.back().size()>1){
  auto &v=tree.back();vector<Matrix> lev;
  for(size_t i=0;i<v.size();i+=2){
   Matrix w=v[i];
   if(i+1<v.size())for(int j=0;j<profiles;j++)for(int k=0;k<profiles;k++)
    w.a[j][k]=hull(w.a[j][k],v[i+1].a[j][k]);
   lev.push_back(w);
  }
  tree.push_back(move(lev));
 }
}
void init(){
 if(angularBasis.size()!=31||profiles!=12)fail("large polynomial size");
 int n=as_int(read1());
 if(n<2||n>512)fail("angle knot count");
 grid=readn(n);
 for(int i=0;i<n;i++){
  if(grid[i]<-1032||grid[i]>1032)fail("angle knot");
  grid[i]*=S/1024;
  if(i){
   if(grid[i]<=grid[i-1]||grid[i]-grid[i-1]>S/64)fail("angle mesh");
   edge.push_back((grid[i]+grid[i-1])/2);
  }
 }
 if(grid[0]!=-1032*S/1024||grid.back()!=1032*S/1024)fail("angle endpoints");
 vector<vector<I>> basis;
 for(int i=0;i<n;i++){
  auto v=readn(496);
  for(I x:v)if(x<-(I(1)<<58)||x>(I(1)<<58))fail("basis coefficient");
  basis.push_back(move(v));
 }
 for(int i=0;i<R;i++)for(int j=i;j<R;j++)patch[i][j].build(i,j,basis);
}
inline B times(B x,int k){return B(narrow(H(x.l)*k),narrow(H(x.h)*k));}
inline B grow(B x,I v){return {sub64(x.l,v),add64(x.h,v)};}
struct Ball{
 I m=0,e=0;
 Ball()=default;
 Ball(I x,I y):m(x),e(y){}
 template<class Pair> explicit Ball(Pair w):m(w.m),e(w.e){}
 explicit Ball(B w){
  m=narrow((H(w.l)+w.h)>>1);
  e=sub64(w.h,m);
 }
 B interval()const{return grow(B(m),e);}
};
struct Arg{
 I m,e,a;
 explicit Arg(B x){Ball y(x);m=y.m;e=y.e;a=x.mag();}
};
inline Ball madd(Ball f,Arg x,Ball g){
 // Arguments have magnitude and radius at most S/2.
 H product=H(f.m)*x.m;
 I m=I(product>>34);
 // Include the exact fractional part discarded in the center floor.
 I e=I((H(f.e)*x.a+H(f.m<0?-f.m:f.m)*x.e+(product&(S-1)))>>34);
 if(__builtin_add_overflow(g.m,m,&g.m)||g.m==INT64_MIN||
    __builtin_add_overflow(g.e,e,&g.e)||g.e==INT64_MAX)fail("ball range");
 ++g.e;
 return g;
}
template<int ord,class X>
bool horner(const Polynomial<ord> &t,X u,X v,X z,B a,B b,B c,I x,I y,X &out){
 constexpr int cut=ord+1,num=Polynomial<ord>::num;
 I xp[cut+1]={S},yp[cut+1]={S};
 for(int i=1;i<=cut;i++){xp[i]=ce(H(xp[i-1])*x);yp[i]=ce(H(yp[i-1])*y);}
 H err=0,ex=0,ez=0;
 for(int k=0;k<=cut;k++){
  auto cost=[&](I m,int u,int v){return H(m)*ce(H(xp[u])*yp[v]);};
  err+=cost(t.tail[k],cut-k,k);
  if constexpr(is_same_v<X,Jet>){
   ex+=cost(t.dt[k],max(0,cut-k-1),k);
   ez+=cost(t.dt[k],cut-k,max(0,k-1));
  }
 }
 Ball f,du,dv,dz;
 Arg ar(a),br(b),cr(c);
 int idx=num;

 for(int i=ord;i>=0;i--){
  Ball r,rb,rc;

  for(int j=ord-i;j>=0;j--){
   Ball g(t.coef[--idx]),gz;

   for(int k=ord-i-j;k>0;k--){
    if constexpr(is_same_v<X,Jet>)gz=k==ord-i-j?Ball(g.m,add64(g.e,1)):madd(gz,cr,g);
    g=madd(g,cr,Ball(t.coef[--idx]));
   }
   if constexpr(is_same_v<X,Jet>){rb=madd(rb,br,Ball(r));rc=madd(rc,br,Ball(gz));}
   r=madd(r,br,Ball(g));
  }
  if constexpr(is_same_v<X,Jet>){du=madd(du,ar,Ball(f));dv=madd(dv,ar,Ball(rb));dz=madd(dz,ar,Ball(rc));}
  f=madd(f,ar,Ball(r));
 }
 out=X(grow(f.interval(),ce(err)));
 if constexpr(is_same_v<X,Jet>){
  B fu=times(grow(du.interval(),ce(ex)),4);B fv=times(grow(dv.interval(),ce(ex)),4);B fz=times(grow(dz.interval(),ce(ez)),16);
  for(int i=0;i<3;i++)out.g[i]=fu*u.g[i]+fv*v.g[i]+fz*z.g[i];
 }
 return true;
}
template<class X> bool eval(X u,X v,X z,bool center,int k,X &out){
 int h=index(val(u)),l=index(val(v));
 if(h>l){swap(h,l);swap(u,v);}
 const Patch &data=patch[h][l];
 B a=times(val(u)-org(h),4),b=times(val(v)-org(l),4),c=val(z);
 if(!center&&is_same_v<X,B>){
  Matrix M;data.coarse(M,ang(c.l),ang(c.h));
  B res;
  for(int i=profiles-1;i>=0;i--){
   B row=M.a[i][profiles-1];
   for(int j=profiles-2;j>=0;j--)row=row*b+M.a[i][j];
   res=res*a+row;
  }
  out=X(res);return true;
 }
 int pos=ang(fl(H(c.l)+c.h,2));
 c=times(c-grid[pos],16);
 I x=2*max(a.mag(),b.mag()),y=2*c.mag();
 if(x>S||y>S)return false;
 const Tile &t=data.t[pos];
 if(k>=4)return horner(t.fast,u,v,z,a,b,c,x,y,out);
 return horner(t.full,u,v,z,a,b,c,x,y,out);
}

}

using Box=array<int,3>;
template<class X> bool test(Box v,int k,bool center,X &out,int sub=0,int den=1,const int *face=nullptr){
 X a[3],x[3],w[3],m[3];
 for(int i=0;i<3;i++){
  int l=v[i],r=l+k;
  B t=center?rat(l+r,2*G):B(rat(l,G).l,rat(r,G).h);
  a[i]=X(t);
  int j=(l+r)/2;
  m[i]=X(center?(k==1?rat(add64(ml[l],mr[l]),2*S):B(ml[j])):M.get(l,r-1));
  if(face&&face[i]){
   if(!center)fail("invalid face");
   bool upper=face[i]>0;
   a[i]=X(rat(upper?r:l,G));
   m[i]=X(B(upper?mr[r-1]:ml[l]));
  }
  if(den<=0)fail("invalid subdivision denominator");
  if(den>1){
   if(!center||k!=1||den>16)fail("invalid subdivision");
   int pos=2*(sub%den)+1;sub/=den;
   a[i]=X(rat(l*2*den+pos,2*G*den));
   m[i]=X(B(fl(H(2*den-pos)*ml[l]+H(pos)*mr[l],2*den),ce(H(2*den-pos)*ml[l]+H(pos)*mr[l],2*den)));
  }
  if constexpr(is_same_v<X,Jet>){
   a[i].g[i]=S;m[i].g[i]=Ms.get(l,r-1);
  }
  if(profiles>8&&group[l]!=group[r-1])m[i]=X(B(M.get(l,r-1).l));
  x[i]=(a[i]-X(rat(mid,G)))/X(rat(rad,G));
  w[i]=X(B(S))-sq(x[i]);positive(w[i]);w[i]=sq(w[i]);
 }
 const I limit=profiles>8?1005*S/1000:103*S/100;
 X total;
 for(int i=0;i<3;i++){
  int j=(i+1)%3,l=(i+2)%3;
  X t=a[i],r=a[j],s=a[l],r2=sq(r),s2=sq(s),t2=sq(t);
  I b=code[v[i]]/1000,c=code[v[i]]%1000;
  X y=(r2+s2)*X(B(S/2))-t2*X(B(S/4));
  y=y*X(rat(b*b,10000));
  if(b!=c)y=y+X(rat(c*c-b*b,10000))*sq((r2-s2)/(t+t));
  total=total+m[i]*eval(J,y);
  if(val(w[j]).h==0||val(w[l]).h==0)continue;
  if(!val(r).l||!val(s).l)return false;
  X z;
  if constexpr(is_same_v<X,Jet>){
   if(profiles>8){
    // Bound the cosine on the whole rectangle by its partials at all points.
    B rr=r.v,ss=s.v,tt=t.v,den=(rr+rr)*ss;
    B sr=r2.v,st=t2.v,sw=s2.v;
    z.g[j]=(sr+st-sw)/(den*rr);
    z.g[l]=(sw+st-sr)/(den*ss);
    z.g[i]=(B(0)-tt-tt)/den;
    auto center=[](B x){return B(fl(H(x.l)+x.h,2));};
    B a=center(rr),b=center(ss),c=center(tt);
    B cen=(sq(a)+sq(b)-sq(c))/((a+a)*b);
    H err=0;
    for(int q=0;q<3;q++)err+=z.g[q].mag();
    z.v=local::grow(cen,ce(err*(H(k)*S+2*G),2*G*S));
   }else z=(r2+s2-t2)/((r+r)*s);
  }else z=(r2+s2-t2)/((r+r)*s);
  if constexpr(is_same_v<X,Jet>){
   if(z.v.l<-limit||z.v.h>limit)return false;
  }else if(!center){
   if(z.l>S||z.h<-S)return false;
   z=B(max(z.l,-S),min(z.h,S));
  }else if(z.l<-limit||z.h>limit)return false;
  X p;
  if(profiles>8){
   if(!local::eval(x[j],x[l],z,center,k,p))return false;
  }else p=angular(x[j],x[l],z,center);
  total=total-w[j]*w[l]*p;
 }
 out=total;return true;
}
H face_loss(const array<B,3>& g,I rho){
 if(rho<0)fail("negative face shift");
 const B shift(rho);
 return H((g[0]-shift).mag())+(g[1]-shift).mag()+(g[2]+shift).mag();
}
I counts[16],openbox[16],unresolved=0;
void cover(Box v,int level){
 const int k=1<<level;
 auto [x,y,z]=v;
 if(x>y||y>z||z>x+y+2*k||y>=mid+rad||y+k<=mid-rad||(x+k<=mid-rad&&z>=mid+rad))return;
 counts[level]++;
 bool ok=true;
 for(int i:v){
  if(i<0||i+k>endgrid)fail("radial index out of range");
  if(group[i]!=group[i+k-1])ok=false;
 }
 B b;
 bool single_code=regime[x]==regime[x+k-1]&&regime[y]==regime[y+k-1]&&regime[z]==regime[z+k-1];
 if((!ok||k>128||(profiles>8&&k>=64))&&single_code&&test(v,k,false,b)&&b.l>=0)return;
 if((ok||(profiles>8&&single_code))&&k<=128){
  Jet h;
  if(test(v,k,false,h)&&(h.v.l>=0||test(v,k,true,b))){
   if(h.v.l>=0)return;
   H loss=0;
   for(B u:h.g)loss+=u.mag();
   if(H(b.l)*(2*G)>=loss*k)return;
   // Monotone partials permit a face anchor in the same continuous extension.
   if(k<=32){
    int face[3]={};
    H rest=0;
    for(int i=0;i<3;i++){
     B d=h.g[i];
     if(d.l>=0)face[i]=-1;
     else if(d.h<=0)face[i]=1;
     else rest+=d.mag();
    }
    B e;
    if(rest<loss&&test(v,k,true,e,0,1,face)&&H(e.l)*(2*G)>=rest*k)return;
   }
   if(k==1&&b.l>0){
    for(int n:{2,4,8}){
     bool done=true;
     for(int j=0;j<n*n*n;j++){
      B e;
      if(!test(v,k,true,e,j,n)||H(e.l)*(2*G*n)<loss){done=false;break;}
     }
     if(done)return;
    }
   }
   I rho=max(I(0),narrow(-(H(h.g[2].l)+h.g[2].h)/2));
   if(rho>0){
    loss=face_loss(h.g,rho);
    if(H(b.l)*(2*G)+H(rho)*(2*(z-x-y)-k)>=loss*k)return;
    if(k==1){
     for(int n:{2,4,8,16}){
      bool done=true;
      for(int j=0;j<n*n*n;j++){
       int l=j%n, r=(j/n)%n, t=j/n/n;
       int v0=(z-x-y)*n+t-l-r;
       if(v0>=2)continue;
       B e;
       if(!test(v,k,true,e,j,n)||H(e.l)*(2*G*n)+H(rho)*(2*v0-1)<loss){done=false;break;}
      }
      if(done)return;
     }
    }
   }
  }
 }
 openbox[level]++;
 if(level==0){
  if(unresolved++<30000)printf("open %d %d %d %ld\n",x,y,z,long(b.l));
  return;
 }
 for(int mask=0;mask<8;mask++){
  Box c=v;
  for(int i=0;i<3;i++)if(mask>>i&1)c[i]+=k/2;
  cover(c,level-1);
 }
}
// One radial window in dimensions 43 through 54. The input uses its own scales.
namespace scalar {
constexpr I unit=100000000, fine=10000000000;
I ini,fin,curv,cap;
vector<I> window,rate;
Range negJ,zonal;
B range_at(const Range&tab,I a,I b){
 return tab.get(as_int(a),as_int(b));
}
I interpolate(const Range&tab,I a,I b){
 if(b<=0||a<0)fail("invalid scalar argument");
 I i=a/b,r=a%b;
 auto &v=tab.v[0];
 if(i+1>=I(v.size()))fail("scalar interpolation index");
 return ce(H(b-r)*v[i].h+H(r)*v[i+1].h,b);
}
I pair_term(I m,I y,I z,I u,I v,I p,I q){
 if(m<0||y<0||y>fine||z<=-100000000000000LL||z>=100000000000000LL)
  fail("invalid scalar ordinate");
 I w=z>0?ce(H(v)*q,unit):fl(H(u)*p,unit);
 return add64(fl(H(m)*y,fine),fl(-H(z)*w,unit));
}
I sqr(I a){return a*a;}
bool direct(Box v,int k){
 I w[3],W[3],m[3];
 for(int i=0;i<3;i++){
  I a=v[i],b=a+k;
  w[i]=min(window[a],window[b]);
  W[i]=(b<=mid-rad||a>=mid+rad)?0:window[clamp(mid,a,b)]+1;
  m[i]=range_at(M,a,b-1).l;
 }
 I value=0;
 for(int i=0;i<3;i++){
  int j=(i+1)%3,l=(i+2)%3;
  I t=v[i],T=t+k,a=v[j],c=v[l],A=a+k,C=c+k;
  I r=rate[t],R=rate[T-1];
  I e=max(I(0),fl(H(2*(a*a+c*c)-T*T)*N,4*G*G));
  I f=ce(H(2*(A*A+C*C)-t*t)*N,4*G*G);
  e=fl(H(e)*r*r,10000);
  f=ce(H(f)*R*R,10000);
  // On a triangle at least two sides are at most (mid+rad)/G.
  f=min(f,ce(H(9)*sqr(mid+rad)*N,4*G*G));
  I y=max(I(0),-range_at(negJ,e,f).h);
  I z=0;
  if(W[j]&&W[l]){
   I low=a*a+c*c-T*T,hi=A*A+C*C-t*t;
   I ac=2*a*c,AC=2*A*C;
   if(ac<=0)fail("scalar cosine denominator");
   e=max(fl(H(low)*D,low<0?ac:AC),-D+fl(H(max(I(0),sqr(a+c)-T*T))*D,AC));
   f=min(ce(H(hi)*D,hi<0?AC:ac),D-fl(H(max(I(0),t*t-max(sqr(a-C),sqr(A-c))))*D,AC));
   if(e>f||e< -D||f>D)fail("scalar cosine range");
   z=min(cap,range_at(zonal,e+D,f+D).h);
  }
  value=add64(value,pair_term(m[i],y,z,w[j],W[j],w[l],W[l]));
 }
 return value>=0;
}
I vertex(Box v){
 I value=0;
 for(int i=0;i<3;i++){
  I t=v[i],a=v[(i+1)%3],c=v[(i+2)%3];
  I y=max(I(0),-interpolate(negJ,(2*(a*a+c*c)-t*t)*N,4*G*G));
  I z=interpolate(zonal,(sqr(a+c)-t*t)*D,2*a*c);
  value=add64(value,pair_term(ml[t],y,z,window[a],window[a]+1,window[c],window[c]+1));
 }
 return value;
}
Box child(Box v,int k,int mask){
 for(int j=0;j<3;j++)if((mask>>j)&1)v[j]+=k;
 return v;
}
void visit(Box v,int lev){
 int k=1<<lev;
 auto [a,b,c]=v;
 if(a>b||b>c||c>a+b+2*k||b>=mid+rad||b+k<=mid-rad||(a+k<=mid-rad&&c>=mid+rad))return;
 for(int j:v)if(j<0||j+k>endgrid)fail("scalar grid index");
 counts[lev]++;
 if(direct(v,k))return;
 if(k<=32&&a>=ini&&c+k<fin){
  bool done=true;
  for(int mask=0;mask<8;mask++){
   if(H(vertex(child(v,k,mask)))*8*G*G<=H(curv)*k*k*unit){done=false;break;}
  }
  if(done)return;
 }
 openbox[lev]++;
 if(lev==0){unresolved++;return;}
 for(int mask=0;mask<8;mask++)visit(child(v,k/2,mask),lev-1);
}
void run(){
 G=read1();mid=read1();rad=read1();endgrid=read1();N=read1();D=read1();
 ini=read1();fin=read1();curv=read1();cap=read1();
 if(G!=12800||mid<=6*G||mid>750*G/100||rad!=35*G/100||endgrid!=2*(mid+rad)+G/10||
    endgrid>204000||N!=4000||D!=32000||ini!=mid-G*9/100||fin!=mid+G*17/100||
    curv<=0||cap<=0||cap>=100000000000000LL)fail("scalar header");
 const I max_y_tri=ce(H(9)*sqr(mid+rad)*N,4*G*G);
 if(max_y_tri>144*N||((2*(mid+rad)+1023)/1024)*1024>endgrid)
  fail("insufficient scalar grid");
 printf("scalar endgrid %ld max_y_tri_index %ld\n",long(endgrid),long(max_y_tri));
 ml=readn(endgrid);mr=readn(endgrid);window=readn(endgrid+1);rate=readn(endgrid);
 vector<B> vals;
 for(int i=0;i<endgrid;i++){
  if(ml[i]<0||mr[i]<0||max(ml[i],mr[i])>300000000000000000LL)fail("scalar multiplier");
  if(rate[i]!=(i<G?80:100))fail("scalar scale");
  if(i>ini&&i<fin&&ml[i]!=mr[i-1])fail("scalar jump");
  vals.emplace_back(min(ml[i],mr[i]),max(ml[i],mr[i]));
 }
 for(I x:window)if(x<0||x>unit)fail("bad window");
 M.init(move(vals));
 auto load=[](Range&tab,I n,I lo,I hi){
  vector<B> x;
  for(I a:readn(n)){
   if(a<lo||a>hi)fail("scalar table range");
   x.emplace_back(a);
  }
  tab.init(move(x));
 };
 load(negJ,144*N+1,-fine,1000);
 load(zonal,2*D+1,-99999999999999LL,99999999999999LL);
 if(getchar()!=EOF||ferror(stdin))fail("scalar table end");
 int k=1024;
 for(int x=0;x<mid+rad;x+=k)
 for(int y=x;y<mid+rad;y+=k)
 for(int z=y;z<2*(mid+rad)&&z<=x+y+2*k;z+=k)visit({x,y,z},10);
}
}
int report(int level){
 I sum=0;
 for(int i=level;i>=0;i--){
  printf("width %d tested %ld split_or_open %ld\n",1<<i,long(counts[i]),long(openbox[i]));
  sum+=counts[i];
 }
 printf("unresolved %ld total %ld\n",long(unresolved),long(sum));
 return unresolved!=0;
}

int main() try {
 I tag=read1();
 if(tag==scalar::unit){scalar::run();return report(10);}
 if(tag!=S)fail("wrong interval scale");
 G=read1();mid=read1();rad=read1();endgrid=read1();N=read1();D=read1();
 profiles=as_int(read1());
 if(G!=12800||mid<=0||mid>=G*3||rad<=0||rad>=mid||mid+rad>3*G||
    endgrid!=2*(mid+rad)+G/10||N!=16000||D!=40000||profiles<2||profiles>maxp)
  fail("invalid table dimensions");
 ml=readn(endgrid);mr=readn(endgrid);code=readn(endgrid);
 vector<B> vals,slopes;
 for(int i=0;i<endgrid;i++){
  if(ml[i]<0||mr[i]<0)fail("negative multiplier");
  if(ml[i]>300000000000000000LL||mr[i]>300000000000000000LL)fail("multiplier too large");
  I b=code[i]/1000,c=code[i]%1000;
  if(b<=0||b>100||c<=0||c>100||(i==0&&b!=c))fail("invalid ellipsoid");
  vals.push_back(hull(ml[i],mr[i]));slopes.emplace_back(narrow((H(mr[i])-ml[i])*G));
  regime.push_back(i&&code[i]==code[i-1]?regime.back():i);
  group.push_back(i&&code[i]==code[i-1]&&ml[i]==mr[i-1]?group.back():i);
 }
 M.init(move(vals));Ms.init(move(slopes));
 J.init(as_int(N),0,as_int(32*N));
 if(profiles<=8)for(int i=0;i<profiles*(profiles+1)/2;i++){
  P[i].init(as_int(D),as_int(104*D/100),as_int(208*D/100));
  fourth[i]=read1();
 }
 if(profiles>8){read_angular();local::init();}
 if(getchar()!=EOF||ferror(stdin))fail("bad table end");
 if(profiles<=8)for(int i=0;i<shifts;i++)for(int j=i;j<shifts;j++)pre[i][j].build(i,j);
 int k=512;
 for(int x=0;x<mid+rad;x+=k)
 for(int y=x;y<mid+rad;y+=k)
 for(int z=y;z<2*(mid+rad)&&z<=x+y+2*k;z+=k)cover({x,y,z},9);
 return report(9);
} catch(Failure f) {
 fprintf(stderr,"cover: %s\n",f.msg);
 return 1;
}
