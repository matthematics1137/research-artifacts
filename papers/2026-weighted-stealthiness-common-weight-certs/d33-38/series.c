// Fixed-point Horner recurrence for O_m. Exact signed floors.
#include <gmp.h>
#include <stdint.h>
void series(char *buf, const char *num, unsigned r, int m, int n, int l, int q){
    mpz_t v,y,p;
    mpz_inits(v,y,p,NULL);
    mpz_set_str(y,num,10);
    mpz_setbit(p,l);
    mpz_set(v,p);
    for (int k=2*n;k>0;k-=2){
        mpz_mul(v,v,y);
        mpz_fdiv_q_2exp(v,v,r);
        mpz_fdiv_q_ui(v,v,k*(m+k-2));
        mpz_sub(v,p,v);
    }
    mpz_fdiv_q_2exp(v,v,l-q);
    mpz_get_str(buf,10,v);
    mpz_clears(y,p,v,NULL);
}

// Coefficients in descending order, reused at each rational argument.
#include <stdlib.h>
mpz_t *setup(int n,const char **c){
    mpz_t *a=malloc(n*sizeof(mpz_t));
    for(int i=0;i<n;i++) mpz_init_set_str(a[i],c[i],10);
    return a;
}
void horner(char *buf,mpz_t *a,int n,long i,unsigned long m){
    mpz_t v;
    mpz_init_set(v,a[0]);
    for(int j=1;j<n;j++){
        mpz_mul_si(v,v,i);
        mpz_fdiv_q_ui(v,v,m);
        mpz_add(v,v,a[j]);
    }
    mpz_get_str(buf,10,v);
    mpz_clear(v);
}
