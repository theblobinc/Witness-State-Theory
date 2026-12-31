/* qmin_kernel.c — Collatz lab DENSITY ROUTE, probe 1 (Dec 31, 2026).
 *
 * Minimal extension of the WCAS Collatz segment kernel approach
 * (labs/wst-arithmetic-synthesis-lab/src/kernels/collatz_kernel.c,
 * Dec 30, 2026 — copied approach, WCAS sources NOT modified): instead of
 * the first-descent s_min statistic, this kernel measures ORBIT MINIMA
 * for the density route's empirical q(M) curve.
 *
 * For each odd start n0 in [LO, HI]:
 *   iterate the ORDINARY Collatz map T (n/2 if even, 3n+1 if odd) until
 *   reaching 1, recording:
 *     mfull  = min over the whole orbit (T^0 n0 .. 1),
 *     tau    = number of ordinary steps to reach 1,
 *     mtrunc = min over the first L iterates T^0..T^L, where
 *              L = floor( (523/50) * ln n0 )   [Mazur's log-time window],
 *     fast   = ( tau <= (523/50) * ln n0 ) as a real comparison.
 *   Ladder M in {1,10,100,1000,10000,100000,1000000}: counts of starts
 *   with mfull >= M and with mtrunc >= M.
 *
 * Arithmetic discipline mirrors the WCAS kernel: trajectory values in
 * unsigned __int128; before each 3x+1 the value is checked against
 * (2^128 - 2)/3 and the start is aborted (counted) rather than wrapped;
 * step cap 10,000,000 per start (counted as not_converged bailout).
 *
 * Usage: qmin_kernel LO HI   (odd bounds; even bounds rounded inward)
 * Output: one JSON object on stdout.
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <time.h>

typedef unsigned __int128 u128;
#define STEP_CAP 10000000LL
#define NLAD 7
static const unsigned long long LAD[NLAD] = {1ULL,10ULL,100ULL,1000ULL,10000ULL,100000ULL,1000000ULL};

int main(int argc, char **argv) {
    if (argc != 3) { fprintf(stderr, "usage: qmin_kernel LO HI\n"); return 2; }
    unsigned long long lo = strtoull(argv[1], 0, 10);
    unsigned long long hi = strtoull(argv[2], 0, 10);
    if ((lo & 1) == 0) lo++;
    if ((hi & 1) == 0) hi--;
    long long N = 0;
    long long full_ge[NLAD] = {0}, trunc_ge[NLAD] = {0};
    long long fast = 0, not_converged = 0, overflow_aborts = 0;
    long long max_tau = 0;
    const u128 XMAX = (~(u128)0 - 1) / 3;
    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC, &t0);
    for (unsigned long long n0 = lo; n0 <= hi; n0 += 2) {
        double bound = (523.0/50.0) * log((double)n0);
        long long L = (long long)floor(bound);
        u128 x = (u128)n0;
        u128 mfull = x, mtrunc = x;
        long long tau = 0;
        int bailed = 0;
        while (x != 1) {
            if (x > XMAX) { overflow_aborts++; bailed = 1; break; }
            if ((x & 1) == 0) x >>= 1;
            else x = 3 * x + 1;
            tau++;
            if (x < mfull) mfull = x;
            if (tau <= L && x < mtrunc) mtrunc = x;
            if (tau >= STEP_CAP) { not_converged++; bailed = 1; break; }
        }
        if (bailed) continue;
        N++;
        if (tau > max_tau) max_tau = tau;
        if ((double)tau <= bound) fast++;
        for (int i = 0; i < NLAD; i++) {
            if (mfull >= (u128)LAD[i]) full_ge[i]++;
            if (mtrunc >= (u128)LAD[i]) trunc_ge[i]++;
        }
    }
    clock_gettime(CLOCK_MONOTONIC, &t1);
    double secs = (t1.tv_sec - t0.tv_sec) + 1e-9 * (t1.tv_nsec - t0.tv_nsec);
    printf("{\"lo\":%llu,\"hi\":%llu,\"starts\":%lld,\"full_ge\":[%lld,%lld,%lld,%lld,%lld,%lld,%lld],"
           "\"trunc_ge\":[%lld,%lld,%lld,%lld,%lld,%lld,%lld],\"fast\":%lld,"
           "\"not_converged\":%lld,\"overflow_aborts\":%lld,\"max_tau\":%lld,\"seconds\":%.3f}\n",
           lo, hi, N,
           full_ge[0], full_ge[1], full_ge[2], full_ge[3], full_ge[4], full_ge[5], full_ge[6],
           trunc_ge[0], trunc_ge[1], trunc_ge[2], trunc_ge[3], trunc_ge[4], trunc_ge[5], trunc_ge[6],
           fast, not_converged, overflow_aborts, max_tau, secs);
    return 0;
}
