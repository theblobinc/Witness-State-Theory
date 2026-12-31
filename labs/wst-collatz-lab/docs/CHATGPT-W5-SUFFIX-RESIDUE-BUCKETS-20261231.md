# Collatz W5 — suffix residue bucket refinement of record envelope
Dec 31, 2026. Conditional necessary condition; extends CHATGPT-W5-RECORD-RESIDUE-ENVELOPE-20261231.md.

Let x_0=n odd, x_i=(3x_(i-1)+1)/2^a_i, A_k=sum a_i, assume all x_0,...,x_k distinct and x_i>n for i>0. For i>=r>=1, iterate the recurrence modulo 3^r (2 is invertible):
 x_i = sum_{j=1}^r 3^(j-1)*2^-(a_i+...+a_(i-j+1)) mod 3^r.
The term with x_(i-r) vanishes mod 3^r. Since x_i odd, its residue c_i mod M=2*3^r is the unique odd lift. Thus c_i depends only on last r valuations, not on the seed. For a residue c, let L_c be its least representative strictly above n. If m_c interior indices i in [r,k-1] have that residue, their distinct sorted states are at least L_c+jM, j=0,...,m_c-1. For early i=1,...,r-1 use the globally smallest r-1 distinct odd integers y_j>n coprime to 6, without imposing disjointness from the later buckets (a relaxation, safe).

The telescoping identity 2^A_k x_k=(3n+1) product_{i=1}^{k-1}(3x_i+1)/x_i and monotonicity therefore yield the integer-only envelope:
 2^A_k x_k product_{v in V} v <= (3n+1) product_{v in V}(3v+1)
where V is the multiset of early lower bounds and bucket lower bounds. At a record time include endpoint k in the bucket counts m'_c. Since x_k dominates all k post-start states, x_k>=max(y_k,max_{c:m'_c>0}(L_c+(m'_c-1)M)). Round up to the least integer in c_k at least that maximum and substitute this lower bound for x_k in the inequality. Intersect the resulting exact inequalities for different r with the global envelope, which remains valid. The record-only bound must not be used at a nonrecord time.

Exact BigInt sanity check, local (not fleet or Lean): odd n=3,...,3999, first crossing/repeat or 200 steps, r=1..4, 4959 qualifying prefixes, 2894 records, zero suffix residue mismatches and zero inequality violations. At least one r strictly improves the global product envelope for 3404 prefixes; at least one improves the complete record bound for 2227 records. Individual product improvements r=1:3094,r=2:2899,r=3:2629,r=4:2278. These are ordinary finite controls, not evidence of universal closure. Test against the existing W4-G2-CORE/W5 candidate filters and residual candidate classes; retain only independent gains. Aperiodic low-drift valuation words are not excluded by this constraint alone. Desk pause preserved.
