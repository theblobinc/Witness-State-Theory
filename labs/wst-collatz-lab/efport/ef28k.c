/* ef28k.c — native (C) port of the ef28.py step-28 filtration kernel.
 * Bit-exact reimplementation of ef28.py (sha256 e98c2400...) scan logic:
 * same tables input, same nested a-loop enumeration (steps 22..27),
 * same descent checks (steps 26/27/28), same counters / histograms /
 * ana_bad / fwd_checked / maxb*_num / minres* outputs, emitted as JSON
 * with the same field names as ef28.checkpoint.json.
 * All moduli are powers of two; Python's % 2^k on signed values equals
 * masking the low k bits, which is what the C code does.
 * Usage: ef28k <tables.txt.gz> <start_parent> <end_parent>
 * Processes parent lines [start, end) with zero-initialised counters.
 */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <zlib.h>

typedef unsigned __int128 u128;
typedef uint64_t u64;
typedef __int128 i128;

static u64 P3[29];
static unsigned long long cnt22, cnt23, cnt24, cnt25, cnt26, cnt27;
static unsigned long long acnt23[160], acnt24[160], acnt25[160], acnt26[160], acnt27[160];
static unsigned long long ana_bad, fwd_checked;
static u128 maxb26_num, maxb27_num, maxb28_num, minres26, minres27, minres28;
static int has_min26, has_min27, has_min28;
static int word_[28];
static int trajbuf[28];

static int v2_128(u128 n) {
    u64 lo = (u64)n;
    if (lo) return __builtin_ctzll(lo);
    return 64 + __builtin_ctzll((u64)(n >> 64));
}
static void traj(u128 r, int steps) {
    u128 n = r;
    for (int i = 0; i < steps; i++) {
        u128 m = 3 * n + 1;
        int a = v2_128(m);
        trajbuf[i + 1] = a;
        n = m >> a;
    }
}
/* inverse of odd x modulo 2^k, matching Python pow(x,-1,2^k); k=0 -> 0 */
static u64 inv2k(u64 x, int k) {
    if (k <= 0) return 0;
    u64 inv = 1;
    for (int i = 0; i < 6; i++) inv = inv * (2 - x * inv);
    if (k < 64) inv &= ((1ULL << k) - 1ULL);
    return inv;
}
static void die_assert(const char *what, long long v) {
    fprintf(stderr, "ASSERT_FAIL %s %lld\n", what, v);
    exit(3);
}

static void descent(int Lnext, u128 r, u128 n, int A, u128 Snext, int needn) {
    if (needn < 1) die_assert("need>=1", Lnext);
    int k = needn - 1;
    u64 mask = (k == 0) ? 0ULL : ((1ULL << k) - 1ULL);
    u64 inv = inv2k(P3[Lnext], k);
    u64 s0 = (u64)(-(i128)((3 * n + 1) / 2) * (i128)inv) & mask;
    u128 rdesc = r + (u128)s0 * ((u128)1 << (A + 1));
    u128 nd = n + 2 * (u128)P3[Lnext - 1] * (u128)s0;
    u128 md = 3 * nd + 1;
    int ad = v2_128(md);
    if (!(ad >= needn && (md >> ad) < rdesc)) ana_bad++;
    if (Lnext == 26) {
        if (Snext > maxb26_num) maxb26_num = Snext;
        if (!has_min26 || rdesc < minres26) { minres26 = rdesc; has_min26 = 1; }
    } else if (Lnext == 27) {
        if (Snext > maxb27_num) maxb27_num = Snext;
        if (!has_min27 || rdesc < minres27) { minres27 = rdesc; has_min27 = 1; }
    } else {
        if (Snext > maxb28_num) maxb28_num = Snext;
        if (!has_min28 || rdesc < minres28) { minres28 = rdesc; has_min28 = 1; }
    }
}

/* cap for need of level L (need23=37-A22, need24=39, need25=40, need26=42, need27=43, need28=45) */
static const int CAPN[29] = {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,37,39,40,42,43,45};

static void level(int L, u128 r, u128 n, int A, u128 S, int need) {
    u64 PL = P3[L];
    u128 m0 = 3 * n + 1;
    u128 step_m = 2 * (u128)PL;
    u128 half_m0 = m0 / 2;
    for (int a = 1; a < need; a++) {
        u64 mask = (1ULL << a) - 1ULL;
        u64 inv = inv2k(PL, a);
        i128 diff = (i128)((u128)1 << (a - 1)) - (i128)half_m0;
        u64 t = (u64)(diff * (i128)inv) & mask;
        u128 m = m0 + (u128)t * step_m;
        if (v2_128(m) != a) { ana_bad++; continue; }
        u128 r2 = r + (u128)t * ((u128)1 << (A + 1));
        u128 n2 = m >> a;
        int A2 = A + a;
        word_[L] = a;
        int docheck = 0;
        switch (L) {
            case 22: cnt22++; break;
            case 23: cnt23++; acnt23[A2]++; break;
            case 24: cnt24++; acnt24[A2]++; break;
            case 25: cnt25++; acnt25[A2]++; docheck = (cnt25 % 1000000ULL == 1ULL); break;
            case 26: cnt26++; acnt26[A2]++; docheck = (cnt26 % 1000000ULL == 1ULL); break;
            case 27: cnt27++; acnt27[A2]++; docheck = (cnt27 % 1000000ULL == 1ULL); break;
        }
        if (docheck) {
            traj(r2, L);
            int bad = 0;
            for (int i = 1; i <= L; i++) if (trajbuf[i] != word_[i]) { bad = 1; break; }
            if (bad) ana_bad++;
            fwd_checked++;
        }
        u128 Sn = 3 * S + ((u128)1 << A2);
        if (L == 27) {
            descent(28, r2, n2, A2, Sn, 45 - A2);
        } else {
            int needn = CAPN[L + 1] - A2;
            if (L >= 25) descent(L + 1, r2, n2, A2, Sn, needn);
            level(L + 1, r2, n2, A2, Sn, needn);
        }
    }
}

static void parent(const int *w, int A21, u128 S22, int need22) {
    for (int i = 1; i <= 21; i++) word_[i] = w[i - 1];
    u128 D21 = (u128)1 << A21;
    u128 S21 = (S22 - D21) / 3;
    if (3 * S21 + D21 != S22) die_assert("3*S21+2^A21==S22", A21);
    int k = A21 + 1;
    u64 mask = (k >= 64) ? ~0ULL : ((1ULL << k) - 1ULL);
    u64 inv = inv2k(P3[21], k);
    i128 diff = (i128)D21 - (i128)S21;
    u128 r21 = (u128)((u64)(diff * (i128)inv) & mask);
    u128 num21 = (u128)P3[21] * r21 + S21;
    if (num21 % D21 != 0) die_assert("num21%D21==0", A21);
    u128 n21 = num21 / D21;
    level(22, r21, n21, A21, S22, need22);
}

static u128 parse_u128(const char **pp) {
    u128 v = 0;
    const char *p = *pp;
    while (*p >= '0' && *p <= '9') { v = v * 10 + (unsigned)(*p - '0'); p++; }
    *pp = p;
    return v;
}
static void u128str(u128 v, char *buf) {
    if (!v) { strcpy(buf, "0"); return; }
    char tmp[64]; int i = 0;
    while (v) { tmp[i++] = (char)('0' + (int)(v % 10)); v /= 10; }
    int j = 0;
    while (i) buf[j++] = tmp[--i];
    buf[j] = 0;
}
static void print_acnt(const char *name, unsigned long long *ac) {
    printf(", \"%s\": {", name);
    int first = 1;
    for (int i = 0; i < 160; i++) if (ac[i]) {
        printf("%s\"%d\": %llu", first ? "" : ", ", i, ac[i]);
        first = 0;
    }
    printf("}");
}

int main(int argc, char **argv) {
    if (argc != 4) { fprintf(stderr, "usage: ef28k <tables.gz> <start> <end>\n"); return 2; }
    const char *path = argv[1];
    long long start = atoll(argv[2]), end = atoll(argv[3]);
    P3[0] = 1;
    for (int i = 1; i < 29; i++) P3[i] = P3[i - 1] * 3ULL;
    struct timespec ts0, ts1;
    clock_gettime(CLOCK_MONOTONIC, &ts0);
    gzFile gz = gzopen(path, "rb");
    if (!gz) { fprintf(stderr, "cannot open %s\n", path); return 2; }
    gzbuffer(gz, 1 << 20);
    static char chunk[1 << 20];
    static char line[8192];
    size_t llen = 0;
    long long idx = 0, done = 0;
    int stop = 0;
    while (!stop) {
        int got = gzread(gz, chunk, sizeof chunk);
        if (got < 0) { fprintf(stderr, "gzread error\n"); return 2; }
        if (got == 0) break;
        for (int i = 0; i < got && !stop; i++) {
            char c = chunk[i];
            if (c != '\n') { line[llen++] = c; continue; }
            line[llen] = 0; llen = 0;
            if (idx >= start && idx < end) {
                const char *p = line;
                int w[21]; int nw = 0;
                while (*p && *p != ':') {
                    long v = strtol(p, (char **)&p, 10);
                    if (nw < 21) w[nw] = (int)v;
                    nw++;
                    if (*p == ',') p++;
                }
                if (nw != 21) die_assert("head word len 21", nw);
                const char *pa = strstr(line, "A21=");
                const char *ps = strstr(line, "S22=");
                const char *pn = strstr(line, "need=");
                if (!pa || !ps || !pn) die_assert("line fields", idx);
                pa += 4; ps += 4; pn += 5;
                int A21 = (int)parse_u128(&pa);
                u128 S22 = parse_u128(&ps);
                int need22 = (int)parse_u128(&pn);
                parent(w, A21, S22, need22);
                done++;
            }
            idx++;
            if (idx >= end) stop = 1;
        }
    }
    gzclose(gz);
    clock_gettime(CLOCK_MONOTONIC, &ts1);
    double el = (double)(ts1.tv_sec - ts0.tv_sec) + (double)(ts1.tv_nsec - ts0.tv_nsec) / 1e9;
    char b1[64], b2[64], b3[64], b4[64], b5[64], b6[64];
    u128str(maxb26_num, b1); u128str(maxb27_num, b2); u128str(maxb28_num, b3);
    printf("{\"np\": %lld, \"cnt22\": %llu, \"cnt23\": %llu, \"cnt24\": %llu, \"cnt25\": %llu, \"cnt26\": %llu, \"cnt27\": %llu",
           done, cnt22, cnt23, cnt24, cnt25, cnt26, cnt27);
    print_acnt("acnt23", acnt23); print_acnt("acnt24", acnt24); print_acnt("acnt25", acnt25);
    print_acnt("acnt26", acnt26); print_acnt("acnt27", acnt27);
    printf(", \"ana_bad\": %llu, \"fwd_checked\": %llu", ana_bad, fwd_checked);
    printf(", \"maxb26_num\": %s, \"maxb27_num\": %s, \"maxb28_num\": %s", b1, b2, b3);
    if (has_min26) { u128str(minres26, b4); printf(", \"minres26\": %s", b4); } else printf(", \"minres26\": null");
    if (has_min27) { u128str(minres27, b5); printf(", \"minres27\": %s", b5); } else printf(", \"minres27\": null");
    if (has_min28) { u128str(minres28, b6); printf(", \"minres28\": %s", b6); } else printf(", \"minres28\": null");
    printf("}\n");
    fprintf(stderr, "ELAPSED %.3f parents %lld\n", el, done);
    return 0;
}
