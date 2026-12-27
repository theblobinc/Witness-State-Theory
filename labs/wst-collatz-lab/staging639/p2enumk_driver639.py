import os, subprocess, sys, time, re
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
ST=LAB+"/staging639"
C_SRC=r'''
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <time.h>
typedef unsigned __int128 u128;
static int KMAX, TAIL, WANT[64];
static FILE* OUT;
static double t0sec;
static double nowsec(){ struct timespec ts; clock_gettime(CLOCK_MONOTONIC,&ts); return ts.tv_sec+ts.tv_nsec*1e-9; }
static void lg(const char* s){ fprintf(OUT,"%s\n",s); fflush(OUT); printf("%s\n",s); fflush(stdout); }
static u128 pow3_[64]; static u128 pow2_[128];
static int v2u(u128 n){ int c=0; while((n&1)==0){ n>>=1; c++; } return c; }
/* engine word check: returns 1 if word of n0 of length k equals word[], and sets *nk_out */
static int engine_check(u128 n0, int k, const int* word, u128* nk_out){
    u128 n=n0;
    for(int i=0;i<k;i++){ u128 m=3*n+1; int a=v2u(m); if(a!=word[i]) return 0; n=m>>a; }
    *nk_out=n; return 1;
}
/* modular inverse of odd P modulo 2^m (power of two), Hensel lifting */
static u128 inv_mod_pow2(u128 P, u128 mod){
    u128 inv=1; /* correct mod 2 */
    for(int i=0;i<7;i++){ u128 t=(2 - P*inv); inv=inv*t; inv&=(mod-1); }
    return inv&(mod-1);
}
static long long words_cnt[64]; static double maxr[64]; static long long rfail[64]; static long long idfail[64]; static double tailmax[64]; static int tailarg[64];
static int word_[64];
static int realizer_ratio(int k, int A, u128 S, const int* word, u128* n0_out, u128* nk_out, int* ident_out){
    u128 P=pow3_[k]; u128 D=pow2_[A]; u128 mod=2*D;
    u128 inv=inv_mod_pow2(P, mod);
    u128 Sm=S&(mod-1);
    u128 diff=(D+mod-Sm)&(mod-1);
    u128 r=(diff*inv)&(mod-1);
    u128 cand[2]; cand[0]=(r==0)?mod:r; cand[1]=cand[0]+mod;
    for(int ci=0;ci<2;ci++){ u128 cc=cand[ci];
        if(cc>0 && (cc&1)==1){ u128 nk; if(engine_check(cc,k,word,&nk)){ *n0_out=cc; *nk_out=nk; *ident_out=(D*nk==P*cc+S); return 1; } } }
    return 0;
}
static void dfs(int k, int A, u128 S){
    if(k==KMAX) return;
    int j=k+1; u128 Pj=pow3_[j];
    int a=1;
    while(1){
        int A2=A+a; u128 D2=pow2_[A2];
        if(D2<=Pj){ word_[k]=a; dfs(j, A2, 3*S + pow2_[A]); a++; continue; }
        if(WANT[j]){
            for(int off=0; off<=TAIL; off++){
                int aa=a+off; int A3=A+aa; u128 S3=3*S + pow2_[A]; u128 D3=pow2_[A3];
                word_[k]=aa; (void)D3;
                u128 n0,nk; int ident;
                if(!realizer_ratio(j, A3, S3, word_, &n0, &nk, &ident)){ rfail[j]++; continue; }
                double ratio=(double)nk/(double)n0;
                if(off==0){ words_cnt[j]++; if(!ident) idfail[j]++; if(ratio>maxr[j]) maxr[j]=ratio;
                    if(words_cnt[j]%2000==0){ char buf[256]; snprintf(buf,sizeof buf,"PROGRESS k=%d words=%lld elapsed=%.0fs", j, words_cnt[j], nowsec()-t0sec); lg(buf); } }
                if(ratio>tailmax[j]){ tailmax[j]=ratio; tailarg[j]=off; }
            }
        }
        break;
    }
}
int main(int argc, char** argv){
    /* args: KMAX TAIL want_csv outpath */
    KMAX=atoi(argv[1]); TAIL=atoi(argv[2]);
    memset(WANT,0,sizeof WANT);
    char* p=argv[3]; while(1){ int v=strtol(p,&p,10); WANT[v]=1; if(*p!=',') break; p++; }
    OUT=fopen(argv[4],"w"); if(!OUT) return 2;
    pow3_[0]=1; for(int i=1;i<64;i++) pow3_[i]=pow3_[i-1]*3;
    pow2_[0]=1; for(int i=1;i<128;i++) pow2_[i]=pow2_[i-1]*2;
    for(int i=0;i<64;i++){ tailarg[i]=-1; }
    t0sec=nowsec();
    dfs(0,0,0);
    char buf[512];
    for(int k=0;k<64;k++) if(WANT[k]){
        snprintf(buf,sizeof buf,"P2ENUMK k=%d words_at_amin=%lld max_ratio_amin=%.6f realizer_failures=%lld identity_failures=%lld tail_max_ratio=%.6f tail_argmax_offset=%d TAIL=%d", k, words_cnt[k], maxr[k], rfail[k], idfail[k], tailmax[k], tailarg[k], TAIL);
        lg(buf);
    }
    snprintf(buf,sizeof buf,"P2ENUMK done rc0 elapsed=%.0fs", nowsec()-t0sec); lg(buf);
    fclose(OUT); return 0;
}
'''
open(ST+"/p2enumk.c","w").write(C_SRC)
cc=subprocess.run(["gcc","-O3","-o",ST+"/p2enumk",ST+"/p2enumk.c","-lm"],capture_output=True,text=True)
print("GCC_RC", cc.returncode, cc.stderr[:400])
if cc.returncode!=0: print("BUILD_FAIL"); sys.exit(0)
# differential verification vs Python p2word504 terminal numbers (k=21,22)
prog=open(LAB+"/data/p2word504_progress.txt").read()
py={}
for m in re.finditer(r"P2WORD504 k=(\d+) words_at_amin=(\d+) max_ratio_amin=([\d.]+) realizer_failures=(\d+) identity_failures=(\d+) tail_max_ratio=([\d.]+) tail_argmax_offset=(-?\d+)", prog):
    py[int(m.group(1))]=(int(m.group(2)), float(m.group(3)), int(m.group(4)), int(m.group(5)), float(m.group(6)), int(m.group(7)))
print("PY_ORACLE", py)
t0=time.time()
vr=subprocess.run([ST+"/p2enumk","22","40","21,22",ST+"/p2enumk_verify.txt"],capture_output=True,text=True,timeout=1200)
print("VERIFY_RC", vr.returncode, "elapsed", round(time.time()-t0,1), vr.stderr[:200])
vout=open(ST+"/p2enumk_verify.txt").read()
print(vout[-1200:])
ok=True
for m in re.finditer(r"P2ENUMK k=(\d+) words_at_amin=(\d+) max_ratio_amin=([\d.]+) realizer_failures=(\d+) identity_failures=(\d+) tail_max_ratio=([\d.]+) tail_argmax_offset=(-?\d+)", vout):
    k=int(m.group(1)); got=(int(m.group(2)), float(m.group(3)), int(m.group(4)), int(m.group(5)), float(m.group(6)), int(m.group(7)))
    exp=py.get(k)
    match = exp is not None and got[0]==exp[0] and abs(got[1]-exp[1])<5e-7 and got[2]==exp[2] and got[3]==exp[3] and abs(got[4]-exp[4])<5e-7 and got[5]==exp[5]
    print("DIFF k=%d got=%s exp=%s MATCH=%s"%(k,got,exp,match))
    ok = ok and match
print("DIFF_ALL_MATCH", ok)
if not ok:
    print("PRODUCTION_NOT_LAUNCHED differential mismatch"); sys.exit(0)
log=open(ST+"/p2enumk_launch.log","w")
p=subprocess.Popen([ST+"/p2enumk","24","40","23,24",LAB+"/data/p2enumk_progress.txt"],stdout=log,stderr=subprocess.STDOUT,cwd=ST)
print("PROD_PID", p.pid)
print("DRIVER639 done")
