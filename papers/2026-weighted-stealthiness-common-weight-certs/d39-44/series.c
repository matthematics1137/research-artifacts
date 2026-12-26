// Exact signed floors with GMP. Caller provides 512 and 1024 byte buffers.
#include <gmp.h>
#include <stdlib.h>
#include <limits.h>
_Static_assert(INT_MAX >= 2147483647 && LONG_MAX >= 9223372036854775807L,"LP64 required");

void series(char *buf,const char *num,unsigned r,int m,int n,int l,int q){
    if(m<2 || m>50 || n<1 || n>900 || q<1 || l<q || l>1200 || r>4096) abort();
    mpz_t v,y,p;
    mpz_inits(v,y,p,NULL);
    if(mpz_set_str(y,num,10)) abort();
    mpz_setbit(p,l);
    mpz_set(v,p);
    for(int k=2*n;k>0;k-=2){
        mpz_mul(v,v,y);
        mpz_fdiv_q_2exp(v,v,r);
        mpz_fdiv_q_ui(v,v,k*(m+k-2));
        mpz_sub(v,p,v);
    }
    mpz_fdiv_q_2exp(v,v,l-q);
    if(mpz_sizeinbase(v,10)>510) abort();
    mpz_get_str(buf,10,v);
    mpz_clears(y,p,v,NULL);
}
mpz_t *setup(int n,const char **c){
    if(n<1 || n>200) abort();
    mpz_t *a=malloc((size_t)n*sizeof(*a));
    if(!a) abort();
    for(int i=0;i<n;i++) if(mpz_init_set_str(a[i],c[i],10)) abort();
    return a;
}
void horner(char *buf,mpz_t *a,int n,long i,unsigned long m){
    if(!m || n<1 || n>200) abort();
    mpz_t v;
    mpz_init_set(v,a[0]);
    for(int j=1;j<n;j++){
        mpz_mul_si(v,v,i);
        mpz_fdiv_q_ui(v,v,m);
        mpz_add(v,v,a[j]);
    }
    if(mpz_sizeinbase(v,10)>1022) abort();
    mpz_get_str(buf,10,v);
    mpz_clear(v);
}
