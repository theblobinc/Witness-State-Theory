// W2 death-depth census, DEEPENED: levels KMIN..KMAX (argv) over the 367
// surviving residue classes mod 8192.
// The criterion functions tc_of / pow3_lt_pow2 / dacc_of are copied
// VERBATIM from src/lts_w2_census.c (sha256 db2985ee76546c6e...) -- the
// validated capped Terras cylinder criterion: a lift x at level K is
// non-contracting iff it has no prefix t with 3^o(t) < 2^e(t) and
// e(t) <= K. Only the level range and the per-level bookkeeping are
// generalized (dynamic arrays; accelerated first-descent statistics
// collected at KMAX over all lifts, as the original collected them at
// its censoring level). Every level is computed independently for every
// lift -- no heredity assumption, exactly as the original.
// Output row per class:
//   r, surv(KMIN..KMAX), Kstar, censored,
//   dacc_n, dacc_min, dacc_lower_median, dacc_max, dacc_fail_count,
//   dacc_fail_lifts (';'-separated or '-'), survivors_at_KMAX (';' or '-')
// Kstar = largest K in [KMIN-1..KMAX] with at least one non-contracting
// lift (KMIN-1 if none in range); censored=1 iff surv(KMAX) > 0.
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

int main(int argc, char **argv) {
    // argv: classes_file KMIN KMAX shard_id nshards out_file
    FILE *f = fopen(argv[1], "r");
    if (!f) { perror("open classes"); return 1; }
    long KMIN = atol(argv[2]), KMAX = atol(argv[3]);
    long shard = atol(argv[4]), nsh = atol(argv[5]);
    unsigned long long classes[8192]; int n = 0; unsigned long long v;
    while (fscanf(f, "%llu", &v) == 1) classes[n++] = v;
    fclose(f);
    FILE *out = fopen(argv[6], "w");
    if (!out) { perror("open out"); return 1; }
    int nlev = (int)(KMAX - KMIN + 1);
    int idx;
    for (idx = 0; idx < n; idx++) {
        if (idx % nsh != shard) continue;
        unsigned long long r = classes[idx];
        long *surv = calloc(nlev, sizeof(long));
        long Kstar = KMIN - 1; int censored = 0;
        // KMAX-level dacc statistics over all lifts
        long *ld = NULL; long ln = 0;
        unsigned long long *lfailx = NULL; long lfailn = 0, lfail = 0;
        unsigned long long *lsurv = NULL; long lsurvn = 0;
        long K;
        for (K = KMIN; K <= KMAX; K++) {
            long nlift = 1L << (K - 13), j; long s = 0;
            int top = (K == KMAX);
            if (top) {
                ld = malloc(nlift * sizeof(long));
                lfailx = malloc(nlift * sizeof(unsigned long long));
                lsurv = malloc(nlift * sizeof(unsigned long long));
            }
            for (j = 0; j < nlift; j++) {
                unsigned long long x = r + (unsigned long long)j * 8192ULL;
                long te = -1, to = -1; long tc = tc_of(x, K, &te, &to);
                if (tc < 0) { s++; if (top) lsurv[lsurvn++] = x; }
                if (top) {
                    long da = dacc_of(x);
                    ld[ln++] = da;
                    if (da < 0) { lfail++; lfailx[lfailn++] = x; }
                }
            }
            surv[K - KMIN] = s;
            if (s > 0) { Kstar = K; if (K == KMAX) censored = 1; }
        }
        qsort(ld, ln, sizeof(long), cmp_long);
        long dmin = ln ? ld[0] : -9;
        long dmed = ln ? ld[(ln - 1) / 2] : -9;   // lower median
        long dmax = ln ? ld[ln - 1] : -9;
        fprintf(out, "%llu", r);
        { int i; for (i = 0; i < nlev; i++) fprintf(out, ",%ld", surv[i]); }
        fprintf(out, ",%ld,%d,%ld,%ld,%ld,%ld,%ld,", Kstar, censored, ln, dmin, dmed, dmax, lfail);
        { long i; for (i = 0; i < lfailn; i++) fprintf(out, "%s%llu", i ? ";" : "", lfailx[i]); if (!lfailn) fprintf(out, "-"); }
        fprintf(out, ",");
        { long i; for (i = 0; i < lsurvn; i++) fprintf(out, "%s%llu", i ? ";" : "", lsurv[i]); if (!lsurvn) fprintf(out, "-"); }
        fprintf(out, "\n");
        fflush(out);
        free(surv); free(ld); free(lfailx); free(lsurv);
    }
    fclose(out);
    return 0;
}
