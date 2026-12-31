/* cartan_kernel.c — WCAS Cartan ladder kernel (Dec 30, 2026).
 *
 * Computes, exactly, for the A_n and D_n Cartan matrices (2 on the diagonal,
 * -1 on the Dynkin edges; A_n: path 0-1-...-(n-1); D_n: path 0-1-...-(n-2)
 * plus the fork edge (n-3)-(n-1)):
 *   det          full determinant;
 *   minor r c    determinant of the submatrix deleting row r, column c
 *                (r = c = -1 gives the full determinant);
 *   principal v  determinant of the principal submatrix deleting row=col=v;
 *   gf2_rank     rank over GF(2), by packed-bitset Gaussian elimination.
 *
 * Exactness argument: determinants and minors are computed by the Bareiss
 * fraction-free algorithm — the same algorithm as the WCAS Python reference
 * (bareiss_minor in the run probes), replicated operation-for-operation
 * including the zero-pivot row search and swap sign. Every Bareiss division
 * is exact over the integers, so the result is the exact integer determinant
 * provided no intermediate overflows: entries are held in __int128, products
 * are formed in __int128, and the kernel aborts with a typed error
 * ({"error":"entry_overflow"}) if any entry reaches 2^62 in magnitude —
 * far above anything these matrices produce (all minors of A_n / D_n
 * Cartan matrices at the ladder sizes in use are <= a few thousand), and
 * far below the point where a product could wrap. GF(2) rank is exact by
 * construction (bitset row operations over GF(2)).
 *
 * Usage:
 *   cartan_kernel det       A|D n
 *   cartan_kernel minor     A|D n r c
 *   cartan_kernel principal A|D n v
 * Output: one JSON object on stdout (det modes include det, gf2_rank,
 * gf2_nullity, seconds).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

typedef __int128 i128;
#define ENTRY_LIMIT (((i128)1) << 62)

static int is_edge(char kind, int n, int a, int b) {
    if (a > b) { int t = a; a = b; b = t; }
    if (kind == 'A') return b == a + 1;
    /* D */
    if (b == a + 1 && b <= n - 2) return 1;
    if (a == n - 3 && b == n - 1) return 1;
    return 0;
}

static i128 entry(char kind, int n, int r, int c) {
    if (r == c) return 2;
    return is_edge(kind, n, r, c) ? -1 : 0;
}

static void print_i128(i128 v) {
    if (v == 0) { putchar('0'); return; }
    if (v < 0) { putchar('-'); v = -v; }
    char buf[64]; int i = 0;
    while (v > 0) { buf[i++] = '0' + (int)(v % 10); v /= 10; }
    while (i) putchar(buf[--i]);
}

/* Bareiss determinant of the submatrix deleting row dr, col dc
 * (dr = -1: full matrix). Returns 0 on success, 1 on overflow guard. */
static int bareiss(char kind, int n, int dr, int dc, i128 *out) {
    int N = (dr < 0) ? n : n - 1;
    if (N == 0) { *out = 1; return 0; }
    i128 *M = malloc(sizeof(i128) * (size_t)N * N);
    int ri = 0;
    for (int r = 0; r < n; r++) {
        if (r == dr) continue;
        int ci = 0;
        for (int c = 0; c < n; c++) {
            if (c == dc) continue;
            M[(size_t)ri * N + ci] = entry(kind, n, r, c);
            ci++;
        }
        ri++;
    }
    if (N == 1) { *out = M[0]; free(M); return 0; }
    long long sign = 1;
    i128 prev = 1;
    for (int k = 0; k < N - 1; k++) {
        if (M[(size_t)k * N + k] == 0) {
            int piv = -1;
            for (int r = k + 1; r < N; r++)
                if (M[(size_t)r * N + k] != 0) { piv = r; break; }
            if (piv < 0) { free(M); *out = 0; return 0; }
            for (int j = 0; j < N; j++) {
                i128 t = M[(size_t)k * N + j];
                M[(size_t)k * N + j] = M[(size_t)piv * N + j];
                M[(size_t)piv * N + j] = t;
            }
            sign = -sign;
        }
        for (int i = k + 1; i < N; i++) {
            i128 Mik = M[(size_t)i * N + k];
            for (int j = k + 1; j < N; j++) {
                i128 a = M[(size_t)i * N + j], b = M[(size_t)k * N + k], c = M[(size_t)k * N + j];
                if (a >= ENTRY_LIMIT || a <= -ENTRY_LIMIT || b >= ENTRY_LIMIT || b <= -ENTRY_LIMIT ||
                    Mik >= ENTRY_LIMIT || Mik <= -ENTRY_LIMIT || c >= ENTRY_LIMIT || c <= -ENTRY_LIMIT) {
                    free(M); return 1;
                }
                M[(size_t)i * N + j] = (a * b - Mik * c) / prev;
            }
            M[(size_t)i * N + k] = 0;
        }
        prev = M[(size_t)k * N + k];
        if (prev == 0) { free(M); *out = 0; return 0; }
    }
    *out = sign * M[(size_t)(N - 1) * N + (N - 1)];
    free(M);
    return 0;
}

static int gf2_rank(char kind, int n) {
    int W = (n + 63) / 64;
    /* Cartan entries mod 2: diagonal 2 -> 0, edge -1 -> 1 (entry() & 1). */
    unsigned long long *R = calloc((size_t)n * W, sizeof(unsigned long long));
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            if (entry(kind, n, i, j) & 1)
                R[(size_t)i * W + j / 64] |= 1ULL << (j % 64);
    int rank = 0;
    for (int col = 0; col < n && rank < n; col++) {
        int piv = -1;
        for (int i = rank; i < n; i++)
            if ((R[(size_t)i * W + col / 64] >> (col % 64)) & 1ULL) { piv = i; break; }
        if (piv < 0) continue;
        if (piv != rank)
            for (int w = 0; w < W; w++) {
                unsigned long long t = R[(size_t)rank * W + w];
                R[(size_t)rank * W + w] = R[(size_t)piv * W + w];
                R[(size_t)piv * W + w] = t;
            }
        for (int i = 0; i < n; i++) {
            if (i == rank) continue;
            if ((R[(size_t)i * W + col / 64] >> (col % 64)) & 1ULL)
                for (int w = 0; w < W; w++) R[(size_t)i * W + w] ^= R[(size_t)rank * W + w];
        }
        rank++;
    }
    free(R);
    return rank;
}

int main(int argc, char **argv) {
    if (argc < 4) { fprintf(stderr, "usage: cartan_kernel det|minor|principal A|D n [r c|v]\n"); return 2; }
    const char *mode = argv[1];
    char kind = argv[2][0];
    int n = atoi(argv[3]);
    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC, &t0);
    i128 res;
    int rc;
    if (strcmp(mode, "det") == 0) {
        rc = bareiss(kind, n, -1, -1, &res);
        if (rc) { printf("{\"error\":\"entry_overflow\"}\n"); return 1; }
        int rk = gf2_rank(kind, n);
        clock_gettime(CLOCK_MONOTONIC, &t1);
        double dt = (t1.tv_sec - t0.tv_sec) + 1e-9 * (t1.tv_nsec - t0.tv_nsec);
        printf("{\"kind\":\"%c\",\"n\":%d,\"det\":", kind, n);
        print_i128(res);
        printf(",\"gf2_rank\":%d,\"gf2_nullity\":%d,\"seconds\":%.4f}\n", rk, n - rk, dt);
        return 0;
    }
    if (strcmp(mode, "minor") == 0 && argc == 6) {
        rc = bareiss(kind, n, atoi(argv[4]), atoi(argv[5]), &res);
        if (rc) { printf("{\"error\":\"entry_overflow\"}\n"); return 1; }
        printf("{\"kind\":\"%c\",\"n\":%d,\"minor_del\":[%d,%d],\"value\":", kind, n, atoi(argv[4]), atoi(argv[5]));
        print_i128(res);
        printf("}\n");
        return 0;
    }
    if (strcmp(mode, "principal") == 0 && argc == 5) {
        rc = bareiss(kind, n, atoi(argv[4]), atoi(argv[4]), &res);
        if (rc) { printf("{\"error\":\"entry_overflow\"}\n"); return 1; }
        printf("{\"kind\":\"%c\",\"n\":%d,\"principal_del\":%d,\"value\":", kind, n, atoi(argv[4]));
        print_i128(res);
        printf("}\n");
        return 0;
    }
    fprintf(stderr, "bad arguments\n");
    return 2;
}
