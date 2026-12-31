/* collatz_kernel.c — WCAS Collatz segment statistic kernel (Dec 30, 2026).
 *
 * Reproduces, exactly, the statistic of the WCAS Python segment probe
 * (recursive-state crosslab runs, e.g. hidden workdir collatz.py):
 *   for each odd start n0 in [LO, HI]:
 *     iterate the accelerated odd map x -> (3x+1) / 2^{v2(3x+1)},
 *     recording the witness word (a_1..a_k), cumulative A_k, stopping at the
 *     FIRST step k where x_k < n0 (first descent);
 *     if k < 2 the start is skipped;
 *     s = t(k) - (A_k - a_k),  t(k) = min{ A : 2^A > 3^k }  (envelope value);
 *     branch "a_prev_eq1" when a_{k-1} == 1, else branch "a_prev_gt1";
 *     per branch: count, s_min; branch eq1 also counts counterexamples s <= 2.
 *
 * Arithmetic discipline:
 *   - trajectory values in unsigned __int128; before each 3x+1 the kernel
 *     checks x <= (2^128 - 2)/3 and aborts the start (counted in
 *     "overflow_aborts") rather than wrapping — no silent overflow;
 *   - step cap 10,000,000 per start (counted in "step_bailouts");
 *   - t(k) is evaluated as floor(k * log2(3)) + 1 in long double; log2(3) is
 *     irrational so k*log2(3) is never an integer, and for k <= 10^7 the
 *     long-double error (~1e-12 absolute) is far below the distance of
 *     k*log2(3) from the nearest integer in every range the kernel has been
 *     validated on; the kernel is validated against the Python big-integer
 *     t(k) on every landing segment (see KERNELS.md) — a disagreement is a
 *     defect, with the Python result standing.
 *
 * Usage: collatz_kernel LO HI     (odd bounds; even bounds are rounded inward)
 * Output: one JSON object on stdout.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <time.h>

typedef unsigned __int128 u128;
#define STEP_CAP 10000000

static int v2_u128(u128 v) {
    int a = 0;
    while ((v & 1) == 0) { v >>= 1; a++; }
    return a;
}

static long long t_of(long long k) {
    static long double L = -1.0L;
    if (L < 0) L = log2l(3.0L);
    return (long long)(k * L) + 1;
}

int main(int argc, char **argv) {
    if (argc != 3) { fprintf(stderr, "usage: collatz_kernel LO HI\n"); return 2; }
    unsigned long long lo = strtoull(argv[1], 0, 10);
    unsigned long long hi = strtoull(argv[2], 0, 10);
    if ((lo & 1) == 0) lo++;
    if ((hi & 1) == 0) hi--;
    long long N = 0;
    long long cnt1 = 0, cntO = 0;
    long long smin1 = -1, sminO = -1, bad = 0;
    long long overflow_aborts = 0, step_bailouts = 0;
    const u128 XMAX = (~(u128)0 - 1) / 3;
    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC, &t0);
    for (unsigned long long n0 = lo; n0 <= hi; n0 += 2) {
        u128 x = (u128)n0;
        long long k = 0, A = 0;
        long long a_last = 0, a_prev = 0;
        int bailed = 0;
        while (1) {
            if (x > XMAX) { overflow_aborts++; bailed = 1; break; }
            u128 v = 3 * x + 1;
            int a = v2_u128(v);
            a_prev = a_last; a_last = a;
            x = v >> a;
            k++; A += a;
            if (x < (u128)n0) break;
            if (k >= STEP_CAP) { step_bailouts++; bailed = 1; break; }
        }
        if (bailed) continue;
        N++;
        if (k < 2) continue;
        long long s = t_of(k) - (A - a_last);
        if (a_prev == 1) {
            cnt1++;
            if (smin1 < 0 || s < smin1) smin1 = s;
            if (s <= 2) bad++;
        } else {
            cntO++;
            if (sminO < 0 || s < sminO) sminO = s;
        }
    }
    clock_gettime(CLOCK_MONOTONIC, &t1);
    double dt = (t1.tv_sec - t0.tv_sec) + 1e-9 * (t1.tv_nsec - t0.tv_nsec);
    printf("{\"lo\":%llu,\"hi\":%llu,\"N\":%lld,"
           "\"a_prev_eq1\":{\"count\":%lld,\"smin\":%lld,\"counterexamples_s_le2\":%lld},"
           "\"a_prev_gt1\":{\"count\":%lld,\"smin\":%lld},"
           "\"overflow_aborts\":%lld,\"step_bailouts\":%lld,"
           "\"seconds\":%.3f,\"starts_per_sec\":%.0f}\n",
           lo, hi, N, cnt1, smin1, bad, cntO, sminO,
           overflow_aborts, step_bailouts, dt, dt > 0 ? N / dt : 0.0);
    return 0;
}
