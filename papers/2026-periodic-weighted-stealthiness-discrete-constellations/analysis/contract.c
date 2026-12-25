/* Sequential integer contraction. The Python front end bounds each
   stored magnitude, every intermediate sum and the accumulated error.
   A zero entry at the end of each vector handles missing coefficients. */
#include <stdint.h>
#include <stddef.h>
#include <limits.h>
typedef __int128 wide;
typedef int64_t small;

struct row {
    int32_t a,b,c,d,e;
};
struct point {
    small u,v,w,x,y;
};
struct job {
    const struct point *points;
    int count;
    const int32_t *lengths;
    const struct row *rows[13];
    small *value[13];
    small threshold;
};

static inline wide apply(const struct row *r, const small *v,
                         const struct point *p) {
    return (wide)p->u*v[r->a] + (wide)p->v*v[r->b] +
           (wide)p->w*v[r->c] + (wide)p->x*v[r->d] + (wide)p->y*v[r->e];
}

static uint64_t visit(struct job *s, int n, int start) {
    const small *v=s->value[n];
    const struct row *rows=s->rows[n];
    if (n==1) {
        uint64_t checked=0;
        for (int j=start; j<s->count; ++j) {
            if (apply(rows,v,s->points+j) < s->threshold) return 0;
            ++checked;
        }
        return checked;
    }
    small *out=s->value[n-1];
    uint64_t total=0;
    for (int j=start; j<s->count; ++j) {
        const struct point *p=s->points+j;
        for (int i=0; i<s->lengths[n-1]; ++i) {
            wide t=apply(rows+i,v,p);
            out[i]=(small)(t>>14);
        }
        uint64_t got=visit(s,n-1,j);
        if (got==0) return 0;
        total+=got;
    }
    return total;
}

uint64_t contract(int count, const struct point *points, const int32_t *lengths,
                  const struct row *maps, small *buffer, small threshold) {
    _Static_assert(sizeof(wide)*CHAR_BIT==128 && sizeof(small)*CHAR_BIT==64,
                   "signed widths");
    _Static_assert(INT_MAX>=2147483647 && PTRDIFF_MAX>=2147483647,"dimensions");
    _Static_assert(UINT64_MAX>=UINT64_C(834451800),"leaf counter");
    _Static_assert(sizeof(struct point)==5*sizeof(small),"point layout");
    _Static_assert(sizeof(struct row)==5*sizeof(int32_t),"row layout");
    _Static_assert((((wide)-3)>>1)==-2,"arithmetic shift");
    _Static_assert((((wide)-16385)>>14)==-2 && (((wide)-1)>>14)==-1 &&
                   (((wide)16384)>>14)==1,"floor on shift by 14");
    struct job s;
    s.points=points;
    s.count=count;
    s.lengths=lengths;
    s.threshold=threshold;
    for (int i=0; i<=12; ++i) {
        s.value[i]=buffer;
        buffer+=lengths[i]+1;
        if (i) {
            s.rows[i]=maps;
            maps+=lengths[i-1];
        }
    }
    return visit(&s,12,0);
}

