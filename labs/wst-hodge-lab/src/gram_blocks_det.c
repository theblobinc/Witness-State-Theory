/* vm1 job: independent Gram determinants in C (exact, mod 109).
 * Builds G = R Pi R^T from R.bin/perm.bin, writes G.bin, computes the
 * whole-matrix determinant by Gaussian elimination and the blockwise
 * Schur elimination over the construction groups. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int P = 109, N = 1751, V = 59;
static int *G; /* N x N, values in [0,P) */

static int modnorm(long long x) { int r = (int)(x % P); return r < 0 ? r + P : r; }
static int modinv(int a) { for (int i = 1; i < P; i++) if (a * i % P == 1) return i; return 0; }

static int det_small(int *A, int n) { /* A is n x n, destroyed */
    long long det = 1;
    for (int k = 0; k < n; k++) {
        int piv = -1;
        for (int i = k; i < n; i++) if (A[i * n + k]) { piv = i; break; }
        if (piv < 0) return 0;
        if (piv != k) { for (int j = 0; j < n; j++) { int t = A[k*n+j]; A[k*n+j] = A[piv*n+j]; A[piv*n+j] = t; } det = -det; }
        int pv = A[k * n + k]; det = det * pv % P;
        int inv = modinv(pv);
        for (int i = k + 1; i < n; i++) {
            int f = A[i * n + k] * inv % P;
            if (!f) continue;
            for (int j = k; j < n; j++) A[i * n + j] = modnorm(A[i * n + j] - (long long)f * A[k * n + j]);
        }
    }
    return modnorm(det);
}

int main(int argc, char **argv) {
    const char *dir = argv[1];
    char path[1024];
    snprintf(path, sizeof path, "%s/meta.txt", dir);
    FILE *f = fopen(path, "r");
    if (!f) { perror("meta"); return 1; }
    char line[128];
    while (fgets(line, sizeof line, f)) { int val; char key[32];
        if (sscanf(line, "%31[^=]=%d", key, &val) == 2) {
            if (!strcmp(key, "n")) N = val; else if (!strcmp(key, "prime")) P = val; else if (!strcmp(key, "v")) V = val; } }
    fclose(f);

    unsigned char *Rb = malloc((size_t)N * N);
    snprintf(path, sizeof path, "%s/R.bin", dir);
    f = fopen(path, "rb"); if (!f) { perror("R.bin"); return 1; }
    if (fread(Rb, 1, (size_t)N * N, f) != (size_t)N * N) { fprintf(stderr, "short R\n"); return 1; }
    fclose(f);
    unsigned short *perm = malloc((size_t)N * 2);
    snprintf(path, sizeof path, "%s/perm.bin", dir);
    f = fopen(path, "rb"); if (!f) { perror("perm"); return 1; }
    if (fread(perm, 2, N, f) != (size_t)N) { fprintf(stderr, "short perm\n"); return 1; }
    fclose(f);

    /* groups */
    int sizes[512], ngroups = 0;
    snprintf(path, sizeof path, "%s/groups.txt", dir);
    f = fopen(path, "r"); if (!f) { perror("groups"); return 1; }
    int s; while (fscanf(f, "%d", &s) == 1) sizes[ngroups++] = s;
    fclose(f);

    G = malloc((size_t)N * N * sizeof(int));
    /* sparse row lists of R, and of R Pi (column c carries R[i, perm[c]]) */
    int *ridx = malloc((size_t)N * N * sizeof(int));
    int *rval = malloc((size_t)N * N * sizeof(int));
    int *rcnt = calloc(N, sizeof(int));
    int *pidx = malloc((size_t)N * N * sizeof(int));
    int *pval = malloc((size_t)N * N * sizeof(int));
    int *pcnt = calloc(N, sizeof(int));
    for (int i = 0; i < N; i++) {
        const unsigned char *ri = Rb + (size_t)i * N;
        for (int c = 0; c < N; c++) if (ri[c]) { ridx[(size_t)i*N + rcnt[i]] = c; rval[(size_t)i*N + rcnt[i]] = ri[c]; rcnt[i]++; }
        for (int c = 0; c < N; c++) if (ri[perm[c]]) { pidx[(size_t)i*N + pcnt[i]] = c; pval[(size_t)i*N + pcnt[i]] = ri[perm[c]]; pcnt[i]++; }
    }
    /* G[i][j] = v * sum_{(c,a) in prow_i} a * R[j][c] */
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            const unsigned char *rj = Rb + (size_t)j * N;
            long long acc = 0;
            for (int k = 0; k < pcnt[i]; k++) { int b = rj[pidx[(size_t)i*N+k]]; if (b) acc += (long long)pval[(size_t)i*N+k] * b; }
            G[(size_t)i * N + j] = (int)(acc % P) * V % P;
        }
    }
    free(ridx); free(rval); free(rcnt); free(pidx); free(pval); free(pcnt);
    unsigned char *Gb = malloc((size_t)N * N);
    for (size_t i = 0; i < (size_t)N * N; i++) Gb[i] = (unsigned char)G[i];
    snprintf(path, sizeof path, "%s/G.bin", dir);
    f = fopen(path, "wb"); fwrite(Gb, 1, (size_t)N * N, f); fclose(f);

    /* whole-matrix determinant on a copy */
    int *A = malloc((size_t)N * N * sizeof(int));
    memcpy(A, G, (size_t)N * N * sizeof(int));
    int whole = det_small(A, N);
    free(A);

    /* blockwise Schur elimination over the groups */
    A = malloc((size_t)N * N * sizeof(int));
    memcpy(A, G, (size_t)N * N * sizeof(int));
    int schur[512]; int nschur = 0; long long prod = 1; int ok = 1;
    int off = 0;
    for (int g = 0; g < ngroups; g++) {
        int sz = sizes[g], e = off + sz;
        int *B = malloc((size_t)sz * sz * sizeof(int));
        for (int i = 0; i < sz; i++) for (int j = 0; j < sz; j++) B[i*sz+j] = A[(size_t)(off+i)*N + off+j];
        int *Bc = malloc((size_t)sz * sz * sizeof(int)); memcpy(Bc, B, (size_t)sz*sz*sizeof(int));
        int d = det_small(Bc, sz); free(Bc);
        schur[nschur++] = d; prod = prod * d % P;
        if (!d) { ok = 0; free(B); break; }
        /* inverse of B by Gauss-Jordan */
        int *M = malloc((size_t)sz * 2 * sz * sizeof(int));
        for (int i = 0; i < sz; i++) { for (int j = 0; j < sz; j++) M[i*2*sz+j] = B[i*sz+j]; for (int j = 0; j < sz; j++) M[i*2*sz+sz+j] = (i == j); }
        for (int k = 0; k < sz; k++) {
            int piv = -1; for (int i = k; i < sz; i++) if (M[i*2*sz+k]) { piv = i; break; }
            if (piv != k) for (int j = 0; j < 2*sz; j++) { int t = M[k*2*sz+j]; M[k*2*sz+j] = M[piv*2*sz+j]; M[piv*2*sz+j] = t; }
            int inv = modinv(M[k*2*sz+k]);
            for (int j = 0; j < 2*sz; j++) M[k*2*sz+j] = M[k*2*sz+j] * inv % P;
            for (int i = 0; i < sz; i++) { if (i == k) continue; int fc = M[i*2*sz+k]; if (!fc) continue;
                for (int j = 0; j < 2*sz; j++) M[i*2*sz+j] = modnorm(M[i*2*sz+j] - (long long)fc * M[k*2*sz+j]); }
        }
        /* A22 -= A21 Binv A12 */
        if (e < N) {
            int m = N - e;
            int *T = malloc((size_t)m * sz * sizeof(int)); /* A21 Binv */
            for (int i = 0; i < m; i++) for (int j = 0; j < sz; j++) {
                long long acc = 0;
                for (int k2 = 0; k2 < sz; k2++) { int a = A[(size_t)(e+i)*N + off+k2]; if (a) acc += (long long)a * M[k2*2*sz + sz + j]; }
                T[i*sz+j] = (int)(acc % P);
            }
            for (int i = 0; i < m; i++) for (int j = 0; j < m; j++) {
                long long acc = 0;
                for (int k2 = 0; k2 < sz; k2++) { int a = T[i*sz+k2]; if (a) acc += (long long)a * A[(size_t)(off+k2)*N + e+j]; }
                A[(size_t)(e+i)*N + e+j] = modnorm(A[(size_t)(e+i)*N + e+j] - acc % P);
            }
            free(T);
        }
        free(M); free(B);
        off = e;
    }
    snprintf(path, sizeof path, "%s/vm1_out.json", dir);
    f = fopen(path, "w");
    fprintf(f, "{\"node_route\": \"C\", \"whole_det\": %d, \"schur_ok\": %s, \"schur_det_product\": ", whole, ok ? "true" : "false");
    if (ok) fprintf(f, "%d", (int)(prod % P)); else fprintf(f, "null");
    fprintf(f, ", \"schur_dets\": [");
    for (int i = 0; i < nschur; i++) fprintf(f, "%s%d", i ? "," : "", schur[i]);
    fprintf(f, "]}\n");
    fclose(f);
    printf("whole=%d schur_ok=%d prod=%lld\n", whole, ok, prod % P);
    return 0;
}
