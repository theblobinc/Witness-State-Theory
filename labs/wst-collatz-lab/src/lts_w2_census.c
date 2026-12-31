// W2 death-depth census over the 367 surviving residue classes mod 8192.
// For each surviving class r and each lift level K=13..20, for every lift
// x = r + j*8192 (j < 2^(K-13)) compute:
//   tc(x,K) = least t (unaccelerated Collatz steps from x) with
//             3^o(t) < 2^e(t) AND e(t) <= K -- the desk's Terras cylinder
//             criterion (H2: a seed stays in the cylinder mod 2^K iff every
//             prefix t with e(r,t) <= K has 2^e <= 3^o). -1 if no such t:
//             the search ends when e exceeds K (odd steps are isolated in
//             the unaccelerated map, so o <= e+1 and t <= 2K+1 suffices).
//             A lift x mod 2^K is non-contracting iff tc(x,K) = -1.
//   dacc(x) = least k in [1,1000] of accelerated (Syracuse) steps from odd x
//             with x_k < x; -1 if none within bound, -2 on overflow guard.
// Comparison 3^o < 2^e is exact in __int128 while o<=80 and e<=120, and by
// long-double logarithms beyond that (no equality case exists for o,e>0).
// Death depth K*(r) = largest K<=20 with at least one non-contracting lift
// (survivor counts need NOT be monotone in K: each lift is a distinct
// representative, so all levels are always computed). K*=12 means the class
// representative itself has a contracting prefix with e <= 13. K*=20 with
// censored=1 means a lift survives at the probe bound 2^20. The survw
// columns repeat the count under the same cylinder criterion (identical to
// surv by construction in this version; kept for format stability).
// Death-level data is reported at Kd = K*+1 (13 when K*=12; 20 when
// censored): contraction statistics over all lifts at Kd, and accelerated
// first-descent statistics over the same lifts.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

typedef unsigned __int128 u128;
static const u128 GUARD = (u128)1 << 120;
static const long double LG3 = 1.58496250072115618145373894394781L; // log2(3)

static int pow3_lt_pow2(long o, long e) {
    if (o <= 80 && e <= 120) {
        u128 a = 1, b = 1; long i;
        for (i = 0; i < o; i++) a *= 3;
        for (i = 0; i < e; i++) b *= 2;
        return a < b;
    }
    return (long double)o * LG3 < (long double)e;
}

static long tc_of(unsigned long long x, long K, long *te, long *to) {
    u128 v = x; long e = 0, o = 0, t;
    for (t = 1; t <= 4 * K + 100; t++) {
        if ((v & 1) == 0) { v >>= 1; e++; }
        else { v = 3 * v + 1; o++; }
        if (e > K) return -1;
        if (o > 0 && pow3_lt_pow2(o, e)) { *te = e; *to = o; return t; }
    }
    return -1;
}

static long dacc_of(unsigned long long x) {
    u128 v = x; long k;
    for (k = 1; k <= 1000; k++) {
        v = 3 * v + 1;
        while ((v & 1) == 0) v >>= 1;
        if (v > GUARD) return -2;
        if (v < (u128)x) return k;
    }
    return -1;
}

static int cmp_long(const void *a, const void *b) {
    long x = *(const long *)a, y = *(const long *)b;
    return (x > y) - (x < y);
}

struct Level {
    long surv;      // cylinder survivors: tc<0 or tc>K
    long survw;     // widened survivors: tc<0 (no contraction within t<=1000)
    long lmin, lmax, lt, le, lo; unsigned long long lx;
    long ld[128]; int ln, lfail; unsigned long long lfailx[128]; int lfailn;
    unsigned long long lsurv[128]; int lsurvn;
};

int main(int argc, char **argv) {
    // argv: classes_file shard_id nshards out_file
    FILE *f = fopen(argv[1], "r");
    if (!f) { perror("open classes"); return 1; }
    long shard = atol(argv[2]), nsh = atol(argv[3]);
    unsigned long long classes[8192]; int n = 0; unsigned long long v;
    while (fscanf(f, "%llu", &v) == 1) classes[n++] = v;
    fclose(f);
    FILE *out = fopen(argv[4], "w");
    if (!out) { perror("open out"); return 1; }
    int idx;
    for (idx = 0; idx < n; idx++) {
        if (idx % nsh != shard) continue;
        unsigned long long r = classes[idx];
        struct Level L[8]; int Kstar = 12, censored = 0, K;
        for (K = 13; K <= 20; K++) {
            struct Level *lv = &L[K - 13];
            int nlift = 1 << (K - 13), j, s = 0;
            lv->lmin = -1; lv->lmax = -1; lv->lt = -1; lv->le = -1; lv->lo = -1; lv->lx = 0;
            lv->ln = 0; lv->lfail = 0; lv->lfailn = 0; lv->lsurvn = 0; lv->survw = 0;
            for (j = 0; j < nlift; j++) {
                unsigned long long x = r + (unsigned long long)j * 8192ULL;
                long te = -1, to = -1; long tc = tc_of(x, K, &te, &to);
                long da = dacc_of(x);
                if (tc < 0) { s++; lv->survw++; lv->lsurv[lv->lsurvn++] = x; }
                else {
                    if (lv->lmin < 0 || tc < lv->lmin) lv->lmin = tc;
                    if (tc > lv->lmax) { lv->lmax = tc; lv->lt = tc; lv->le = te; lv->lo = to; lv->lx = x; }
                }
                lv->ld[lv->ln++] = da;
                if (da < 0) { lv->lfail++; lv->lfailx[lv->lfailn++] = x; }
            }
            lv->surv = s;
            qsort(lv->ld, lv->ln, sizeof(long), cmp_long);
            if (s > 0) { Kstar = K; if (K == 20) censored = 1; }
        }
        int Kd = censored ? 20 : (Kstar == 12 ? 13 : Kstar + 1);
        struct Level *D = &L[Kd - 13];
        long dmin = D->ln ? D->ld[0] : -9;
        long dmed = D->ln ? D->ld[(D->ln - 1) / 2] : -9;   // lower median
        long dmax = D->ln ? D->ld[D->ln - 1] : -9;
        fprintf(out, "%llu,%d,%d,%ld,%ld,%ld,%ld,%ld,%ld,%ld,%ld,%d,%ld,%ld,%llu,%ld,%ld,%ld,%d,%ld,%ld,%ld,%d,",
            r, Kstar, censored,
            L[0].surv, L[1].surv, L[2].surv, L[3].surv, L[4].surv, L[5].surv, L[6].surv, L[7].surv,
            Kd, D->lmin, D->lmax, D->lx, D->lt, D->le, D->lo,
            D->ln, dmin, dmed, dmax, D->lfail);
        fprintf(out, "%ld,%ld,%ld,%ld,%ld,%ld,%ld,%ld,%ld,%ld,%ld,",
            L[0].survw, L[1].survw, L[2].survw, L[3].survw, L[4].survw, L[5].survw, L[6].survw, L[7].survw,
            L[0].lmax, L[0].le, L[0].lo);
        { int i; for (i = 0; i < D->lfailn; i++) fprintf(out, "%s%llu", i ? ";" : "", D->lfailx[i]); if (!D->lfailn) fprintf(out, "-"); }
        fprintf(out, ",");
        { struct Level *T = &L[7]; int i; for (i = 0; i < T->lsurvn; i++) fprintf(out, "%s%llu", i ? ";" : "", T->lsurv[i]); if (!T->lsurvn) fprintf(out, "-"); }
        fprintf(out, "\n");
        fflush(out);
    }
    fclose(out);
    return 0;
}
