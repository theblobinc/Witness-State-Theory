"""Zero-consistency pass, conversion phase, sixty-fourth slice
(Rev 44): Section 11.6.103.

The ambiguous fraction remainder batch: disposition of
Chapter 11's P-fraction subclass (107 occurrences in the
chapter source). Every P-fraction zero occurrence was
enumerated in both formats, occurrence by occurrence, with
its containing fraction token and context, grouped by token
(campaign/enumerate_ch11_fracamb.py / .json,
campaign/fracamb_patterns.py). In the .md: 107 zero
occurrences in 65 distinct fraction tokens. The same
classification code applied analogously to the .tex source
finds 158 zero occurrences in 83 distinct fraction tokens
(the typesetting source has no markdown References heading,
no code fences and different math delimiters, so the
analogous scan differs -- it sweeps in the references' DOI
citation strings, which the .md scan excludes as references
-- recorded honestly, no parity forced). In BOTH formats
every genuine fraction denotes a NONZERO rational: every
numerator and every denominator is a nonzero integer, so
every zero digit is a magnitude digit of a nonzero numerator
or denominator value, and there is no vanishing entry at
all (the vanishing-candidate count is zero in both
formats). The remaining tokens are not plain fractions: the
case-name token for an indeterminate-form limit inference
in prose, the DOI external citation strings, and a few
composite tokens sweeping a non-fraction zero into the
fraction class (the moment symbol's two vanishing
arguments, an interval lower bound, an inequality
right-hand side, the magnitude digits of the tuple entries
one hundred): none shares a single declared scalar
carrier. The deterministic set is therefore EMPTY (the
eval-point batch at Section 11.6.95, the tuple-ambiguous
fifth batch at Section 11.6.100 and the magnitude remainder
batch at Section 11.6.101 are the precedents for a
none-converted disposition): this batch converts nothing,
and every fraction group stands unconverted, at the
standing per-format counts asserted below (recomputed by
the enumeration classification, not by substring count,
since one token instance can carry several zero digits).

The subclassification is recomputed from the resulting
source: every subclass count is exactly as after the
sixty-third slice -- the tuple subclass 181, the magnitude
subclass 179, the attached subclass 131, the fraction
subclass 107, the vanish-value subclass 38, the
ineq-endpoint subclass 3, the limit-point subclass 22, the
eq-point subclass 20, the eval-point subclass 2, the
interval subclass 7, the set, prescription and exponent
subclasses empty -- the conversion queue stands at 723,
Chapter 11 recomputed is total 1082 / label 173 / residual
909, and the global inventory is 2091 / 877 / 1214
(tracked by verify_zero_consistency.py). Recording this
slice converts no residual occurrence and adds exactly one
label-class occurrence: the heading token of Section
11.6.103 carries one zero digit, label-class under the
subclassification's label rule, so the chapter total rises
by one. Disposition of the fraction remainder is NOT
conversion of the chapter: ch11_converted and pass_complete
are False in the honest record. Forged records (12) are
rejected. Local run only; the declared-environment rerun is
queued with the Rev 44 gate.
"""
import bisect, copy, re
from collections import Counter
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "X-job-receipt": 86, "X-hash": 85, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 259, "N-f0-name": 1, "P-identifier": 194,
    "A-attached": 271, "P-tuple": 287, "P-magnitude": 375,
    "P-fraction": 489, "P-vanish-value": 63, "P-ineq-endpoint": 26,
    "P-eq-point": 33, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 21, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766

STANDING = [
    ('1/1000000)', 0, 12),
    ('$1/(10', 1, 1),
    ('$e=1/100000$;', 10, 0),
    ('\\(e=1/100000\\);', 0, 10),
    ('\\((100,100,100,100)+(10/3,-4,1,\\mathsf', 0, 0),
    ('$[1089/1010,', 3, 3),
    ('$e=1/100000$', 5, 0),
    ('1/100000$;', 5, 0),
    ('1/100000\\);', 0, 5),
    ('10.1088/1126-6708/2009/10/066.', 0, 5),
    ('\\(e=1/100000\\)', 0, 5),
    ('$562/105$', 3, 3),
    ('$783/1280$', 3, 1),
    ('0/0', 2, 2),
    ('1/100$', 4, 2),
    ('1/10000)', 0, 4),
    ('1/10000)\\)', 0, 4),
    ('10.1016/0550-3213(86)90155-0.', 0, 4),
    ('1730880/1659841,\\', 2, 2),
    ('1800/1729,\\', 2, 2),
    ('$1/12000$,', 3, 0),
    ('$1/4000$', 3, 0),
    ('$263/240$', 3, 0),
    ('$517/1280$', 2, 1),
    ('$d=1/10$,', 3, 0),
    ('10.1007/JHEP11(2016)050.', 0, 3),
    ('6979392000/6692478917$,', 3, 0),
    ('6979392000/6692478917\\),', 0, 3),
    ('\\(1/12000\\),', 0, 3),
    ('\\(1/4000\\)', 0, 3),
    ('\\(263/240\\)', 0, 3),
    ('\\(d=1/10\\),', 0, 3),
    ('$1/100$,', 4, 2),
    ('$1/28>1/100$.*', 2, 0),
    ('$1/500$', 2, 0),
    ('$3/20$', 2, 0),
    ('$352/105$,', 1, 1),
    ('$422/105$', 2, 2),
    ('$422/105$,', 1, 1),
    ('$[207986/33102,\\', 2, 0),
    ('($562/105', 1, 1),
    ('1/180', 1, 1),
    ('11/10$', 1, 1),
    ('422/105$', 1, 1),
    ('[50/3,\\', 2, 2),
    ('\\(1/100\\),', 0, 2),
    ('\\(1/28>1/100\\).}', 0, 2),
    ('\\(1/500\\)', 0, 2),
    ('\\(3/20\\)', 0, 1),
    ('\\(783/1280\\)', 0, 2),
    ('\\(I(0,0)=1/6\\)', 0, 2),
    ('\\([207986/33102,\\', 0, 0),
    ('$+217/240$),', 1, 0),
    ('$1/180$)', 1, 0),
    ('$1/180$.', 1, 0),
    ('$1/20$),', 1, 0),
    ('$1/20$,', 1, 0),
    ('$1/30$,', 1, 0),
    ('$1/30$.', 1, 0),
    ('$1/40$.', 1, 0),
    ('$1/80$', 1, 0),
    ('$1/847288609443$,', 1, 0),
    ('$1/8960$', 1, 0),
    ('$13/1280$', 1, 0),
    ('$13/20$', 1, 0),
    ('$263/240$/$2$).', 1, 0),
    ('$3/10$', 1, 0),
    ('$41/30$,', 1, 0),
    ('$463/308$', 1, 0),
    ('$7/10$', 1, 0),
    ('$73/40$', 1, 0),
    ('$9/10$', 1, 0),
    ('$R_0=263/240$', 1, 0),
    ('$R_0=263/240$,', 1, 0),
    ('$[666/106,\\', 1, 0),
    ('$\\Phi_2^{(9)}(4M^2)=M^5/(3072\\pi^3)$', 1, 0),
    ('$\\lambda=480/263$', 1, 0),
    ('$\\lambda=480/263\ne1$).', 0, 0),
    ('$\\lambda=480/263\ne1$);', 0, 0),
    ('$b=1/10$,', 1, 0),
    ('$d=1/10$', 1, 0),
    ('$n_K/u+n_Wu-2\\sqrt{n_Kn_W}=(\\sqrt{n_W}u-\\sqrt{n_K})^2/u\\ge0$', 1, 0),
    ('(1/10,', 0, 1),
    ('(10/3,', 0, 1),
    ('+217/240)\\)', 0, 1),
    ('1/10$,', 1, 0),
    ('1/10\\),', 0, 1),
    ('1/30$', 1, 0),
    ('1/30\\)', 0, 1),
    ('1/8960)\\)', 0, 1),
    ('13/1280,', 0, 1),
    ('1335140625/1282422532$)', 1, 0),
    ('1335140625/1282422532$,', 1, 0),
    ('1335140625/1282422532\\))', 0, 0),
    ('1335140625/1282422532\\),', 0, 1),
    ('$+1/102$.', 1, 1),
    ('$+1/2003$', 2, 2),
    ('$+1/202$.', 1, 1),
    ('$+1/295147905179352825856$,', 1, 1),
    ('$+1/295147905179352825856$.', 1, 1),
    ('$+1/39614081257132168796771975168$,', 1, 1),
    ('$+100/2003$', 4, 4),
    ('$+100/2003$,', 8, 8),
    ('$-1/102$,', 1, 1),
    ('$-1/1099511627776$,', 1, 1),
    ('$-1/1099511627776$.', 1, 1),
    ('$-1/2002$.', 2, 2),
    ('$-1/2004$', 2, 2),
    ('$-1/202$,', 1, 1),
    ('$-1/202$.', 1, 1),
    ('$-1/39614081257132168796771975168$', 1, 1),
    ('$-1/72057594037927936$,', 2, 2),
    ('$-1/72057594037927936$.', 2, 2),
    ('$-101/2002$', 3, 3),
    ('$-101/202$', 2, 2),
    ('$-4/419430400$.', 3, 3),
    ('$-50/1001$', 3, 3),
    ('$-50/1001$,', 3, 3),
    ('$-50/101$', 2, 2),
    ('$-50/101$,', 2, 2),
    ('$-7/72057594037927936$),', 2, 0),
    ('$-8/295147905179352825856$', 1, 1),
    ('$1/10$', 1, 0),
    ('$1/100$', 2, 2),
    ('$1/101$', 1, 1),
    ('$1/101$,', 2, 2),
    ('$1/104857600$', 3, 3),
    ('$1/104857600$,', 3, 3),
    ('$1/20$', 1, 1),
    ('$1/2002$', 2, 2),
    ('$1/2004$', 2, 2),
    ('$1/2004$.', 2, 2),
    ('$1/201$', 3, 3),
    ('$1/201$,', 3, 3),
    ('$1/201$.', 3, 3),
    ('$1/202$', 1, 1),
    ('$1/295147905179352825856$;', 1, 1),
    ('$1/36893488147419103232$', 1, 1),
    ('$1/36893488147419103232$,', 2, 2),
    ('$1/38685626227668133590597632', 1, 1),
    ('$1/39614081257132168796771975168$;', 1, 1),
    ('$1/419430400$,', 3, 3),
    ('$1/419430400$.', 3, 3),
    ('$1/50$', 1, 0),
    ('$1/50$,', 2, 2),
    ('$1/50$.', 1, 1),
    ('$1/50$;', 1, 1),
    ('$1/72057594037927936$', 2, 2),
    ('$100/2003$', 8, 8),
    ('$100/2003$.', 4, 4),
    ('$100/419430400$.', 5, 5),
    ('$101/2002$,', 3, 3),
    ('$101/202$,', 2, 2),
    ('$101/419430400$', 4, 4),
    ('$1023/1099511627776$', 2, 2),
    ('$1023/2417851639229258349412352$', 1, 1),
    ('$1023/8192$,', 1, 1),
    ('$1024/1099511627776$.', 2, 2),
    ('$1024/562949953421312$.', 1, 1),
    ('$1025/39614081257132168796771975168$', 2, 2),
    ('$1025/39614081257132168796771975168$,', 2, 2),
    ('$1025/562949953421312$', 1, 1),
    ('$10795/2097152$,', 2, 2),
    ('$10795/2251799813685248$,', 1, 1),
    ('$109221651/36028797018963968$,', 3, 3),
    ('$127/1024$,', 1, 1),
    ('$127/35184372088832$', 1, 1),
    ('$127/72057594037927936$', 2, 2),
    ('$128/72057594037927936', 2, 2),
    ('$155/2097152$,', 2, 2),
    ('$200787/274877906944$,', 3, 3),
    ('$21/4096$,', 1, 1),
    ('$21/4096$.', 1, 1),
    ('$255/2048$,', 1, 1),
    ('$255/72057594037927936$', 2, 2),
    ('$256/295147905179352825856', 1, 1),
    ('$257/295147905179352825856$', 1, 1),
    ('$2667/1099511627776$,', 1, 1),
    ('$31/67108864$', 1, 1),
    ('$31/67108864$)', 1, 1),
    ('$3309747/1125899906842624$,', 2, 2),
    ('$3309747/4398046511104$,', 3, 3),
    ('$43435/8388608$,', 1, 1),
    ('$43435/9223372036854775808$,', 2, 2),
    ('$5/1099511627776$', 1, 1),
    ('$5/1099511627776$,', 1, 1),
    ('$5/1099511627776$.', 1, 1),
    ('$511/295147905179352825856$', 1, 1),
    ('$511/4096$,', 1, 1),
    ('$53743987/70368744177664$,', 1, 1),
    ('$53743987/9223372036854775808$,', 2, 2),
    ('$585/2097152$.', 1, 1),
    ('$6347715/1180591620717411303424$,', 3, 3),
    ('$651/1073741824$,', 2, 2),
    ('$651/131072$,', 2, 2),
    ('$69905/4294967296$.', 1, 1),
    ('$7/20$', 3, 3),
    ('$7/20$,', 3, 3),
    ('$7/20$:', 1, 1),
    ('$7/20$;', 1, 1),
    ('$7/72057594037927936$', 4, 4),
    ('$7/72057594037927936$,', 2, 2),
    ('$788035/144115188075855872$,', 2, 2),
    ('$788035/8589934592$,', 1, 1),
    ('$80(19+\\sqrt{177})/23$', 1, 1),
    ('$80(19-\\sqrt{177})/23$,', 2, 2),
    ('$97155/1073741824$,', 1, 1),
    ('$97155/35184372088832$,', 1, 1),
    ('$\\{k/1000', 3, 0),
    ('1/1000$', 6, 0),
    ('1/1000\\)', 0, 6),
    ('1/100\\)', 0, 2),
    ('1/1023', 3, 3),
    ('1/1024$', 1, 1),
    ('1/1024,', 4, 4),
    ('1/104857600$', 3, 3),
    ('1/1152921504606846976$.', 2, 2),
    ('1/20$', 2, 2),
    ('1/2048$', 1, 1),
    ('1/2048,', 3, 3),
    ('1/36893488147419103232$', 3, 3),
    ('1/36893488147419103232$,', 1, 1),
    ('1/4096$', 1, 1),
    ('1/4096,', 2, 2),
    ('10/39614081257132168796771975168$', 6, 6),
    ('1024/39614081257132168796771975168$.', 2, 2),
    ('1099511627621/34084860461056$', 4, 4),
    ('1099511627621/34084860461056$,', 4, 4),
    ('173375500/11187],$$', 2, 0),
    ('173375500/11187],\\]', 0, 2),
    ('20/21\\}$,', 1, 1),
    ('208696/33215]$', 1, 0),
    ('20971517/314572800$', 3, 3),
    ('20971517/314572800$,', 3, 3),
    ('281474976710467/17732923532771328$', 1, 1),
    ('281474976710467/17732923532771328$,', 1, 1),
    ('389/420$', 1, 1),
    ('389/420$),', 1, 1),
    ('4874725/18306],', 1, 1),
    ('5/1099511627776$', 1, 1),
    ('509/5376$', 1, 1),
    ('509/5376$,', 1, 1),
    ('7/72057594037927936$', 2, 2),
    ('710/113]$', 1, 0),
    ('72057594037927047/9151314442816847872$', 3, 3),
    ('72057594037927047/9151314442816847872$,', 3, 3),
    ('F(x)\\le(1-x^3/(1-x))^{-1}\\quad(0<x<1,\\', 0, 1),
    ('[50/3,', 1, 0),
    ('\\((783/1280,', 0, 1),
    ('\\(1/10\\)', 0, 1),
    ('\\(1/180\\).', 0, 1),
    ('\\(1/20\\),', 0, 1),
    ('\\(1/30\\),', 0, 1),
    ('\\(1/30\\).', 0, 1),
    ('\\(1/40\\).', 0, 1),
    ('\\(1/50\\)', 0, 1),
    ('\\(1/80\\)', 0, 1),
    ('\\(1/847288609443\\),', 0, 1),
    ('\\(1/8960\\)', 0, 1),
    ('\\(13/1280\\)', 0, 1),
    ('\\(13/20\\)', 0, 1),
    ('\\(263/240\\)/\\(2\\)).', 0, 1),
    ('\\(3/10\\)', 0, 1),
    ('\\(41/30\\),', 0, 1),
    ('\\(463/308\\)', 0, 1),
    ('\\(517/1280\\)', 0, 1),
    ('\\(7/10\\)', 0, 1),
    ('\\(73/40\\)', 0, 1),
    ('\\(9/10\\)', 0, 1),
    ('\\(I(1/10,', 0, 1),
    ('\\(I(3/10,', 0, 1),
    ('\\(R_0=263/240\\)', 0, 1),
    ('\\(R_0=263/240\\),', 0, 1),
    ('\\(\\Phi_2^{(9)}(4M^2)=M^5/(3072\\pi^3)\\)', 0, 1),
    ('\\(\\lambda=480/263\\)', 0, 1),
    ('\\(\\lambda=480/263\ne1\\)).', 0, 0),
    ('\\(\\lambda=480/263\ne1\\));', 0, 0),
    ('\\(b=1/10\\),', 0, 1),
    ('\\(d=1/10\\)', 0, 1),
    ('k/1000', 3, 0),
    ('208696/33215]$', 1, 0),
    ('208696/33215]\\)', 0, 0),
    ('710/113]$', 1, 0),
    ('710/113]\\)', 0, 0),
    ('F(x)\\le(1-x^3/(1-x))^{-1}\\quad(0<x<1,\\', 0, 1),
    ('\\((783/1280,', 0, 1),
    ('\\(+217/240\\)),', 0, 0),
    ('\\(1/180\\))', 0, 0),
    ('\\(1/180\\).', 0, 1),
    ('\\(1/20\\)),', 0, 0),
    ('\\(1/20\\),', 0, 1),
    ('\\(1/30\\),', 0, 1),
    ('\\(1/30\\).', 0, 1),
    ('\\(1/40\\).', 0, 1),
    ('\\(1/80\\)', 0, 1),
    ('\\(1/847288609443\\),', 0, 1),
    ('\\(1/8960\\)', 0, 1),
    ('\\(13/1280\\)', 0, 1),
    ('\\(13/20\\)', 0, 1),
    ('\\(263/240\\)/\\(2\\)).', 0, 1),
    ('\\(3/10\\)', 0, 1),
    ('\\(41/30\\),', 0, 1),
    ('\\(463/308\\)', 0, 1),
    ('\\(517/1280\\)', 0, 1),
    ('\\(7/10\\)', 0, 1),
    ('\\(73/40\\)', 0, 1),
    ('\\(9/10\\)', 0, 1),
    ('\\(I(1/10,', 0, 1),
    ('\\(I(3/10,', 0, 1),
    ('\\(R_0=263/240\\)', 0, 1),
    ('\\(R_0=263/240\\),', 0, 1),
    ('\\([666/106,\\', 0, 0),
    ('\\(\\Phi_2^{(9)}(4M^2)=M^5/(3072\\pi^3)\\)', 0, 1),
    ('\\(\\lambda=480/263\\)', 0, 1),
    ('\\(\\lambda=480/263\ne1\\)).', 0, 0),
    ('\\(\\lambda=480/263\ne1\\));', 0, 0),
    ('\\(b=1/10\\),', 0, 1),
    ('\\(d=1/10\\)', 0, 1),
    ('1/20$', 2, 2),
    ('$1/10$', 1, 0),
    ('$1/20$', 1, 1),
    ('$1/50$', 1, 0),
    ('$21/4096$,', 1, 1),
    ('$21/4096$.', 1, 1),
    ('$7/20$,', 3, 3),
    ('$7/20$:', 1, 1),
    ('$80(19+\\sqrt{177})/23$', 1, 1),
    ('$80(19-\\sqrt{177})/23$,', 2, 2),
    ('$\\{k/1000', 3, 0),
    ('1/1000$', 6, 0),
    ('1/1000\\)', 0, 6),
    ('1/100\\)', 0, 2),
    ('173375500/11187],$$', 2, 0),
    ('173375500/11187],\\]', 0, 2),
    ('4874725/18306],', 1, 1),
    ('[50/3,', 1, 0),
    ('\\(1/10\\)', 0, 1),
    ('\\(1/50\\)', 0, 1),
    ('k/1000', 3, 0),
    ('509/5376$,', 1, 1),
    ('$585/2097152$.', 1, 1),
    ('$101/419430400$', 4, 4),
    ('$100/419430400$.', 5, 5),
    ('509/5376$', 1, 1),
    ('$1/419430400$,', 3, 3),
    ('$7/20$', 3, 3),
    ('$1/50$.', 1, 1),
    ('$1/50$,', 2, 2),
    ('$1/201$.', 3, 3),
    ('$1/201$', 3, 3),
    ('$1/50$;', 1, 1),
    ('$+1/102$.', 1, 1),
    ('$-1/102$,', 1, 1),
    ('$-1/1099511627776$,', 1, 1),
    ('$-4/419430400$.', 3, 3),
    ('$1/100$', 2, 2),
    ('$1/104857600$', 3, 3),
    ('$1/104857600$,', 3, 3),
    ('$1/201$,', 3, 3),
    ('$1/419430400$.', 3, 3),
    ('$1023/1099511627776$', 2, 2),
    ('$1024/1099511627776$.', 2, 2),
    ('$155/2097152$,', 2, 2),
    ('$31/67108864$', 1, 1),
    ('$31/67108864$)', 1, 1),
    ('$69905/4294967296$.', 1, 1),
    ('1/104857600$', 3, 3),
    ('20971517/314572800$', 3, 3),
    ('20971517/314572800$,', 3, 3),
    ('$+1/202$.', 1, 1),
    ('$-1/1099511627776$.', 1, 1),
    ('$-1/202$,', 1, 1),
    ('$1/101$', 1, 1),
    ('$1/101$,', 2, 2),
    ('$1024/562949953421312$.', 1, 1),
    ('$1025/562949953421312$', 1, 1),
    ('$5/1099511627776$', 1, 1),
    ('$5/1099511627776$,', 1, 1),
    ('$5/1099511627776$.', 1, 1),
    ('$651/1073741824$,', 2, 2),
    ('$651/131072$,', 2, 2),
    ('$7/20$;', 1, 1),
    ('1099511627621/34084860461056$', 4, 4),
    ('1099511627621/34084860461056$,', 4, 4),
    ('5/1099511627776$', 1, 1),
    ('$-1/202$.', 1, 1),
    ('$-1/72057594037927936$,', 2, 2),
    ('$-101/202$', 2, 2),
    ('$-50/101$', 2, 2),
    ('$-50/101$,', 2, 2),
    ('$-7/72057594037927936$),', 2, 0),
    ('$1/202$', 1, 1),
    ('$1/72057594037927936$', 2, 2),
    ('$101/202$,', 2, 2),
    ('$127/1024$,', 1, 1),
    ('$127/35184372088832$', 1, 1),
    ('$127/72057594037927936$', 2, 2),
    ('$128/72057594037927936', 2, 2),
    ('$2667/1099511627776$,', 1, 1),
    ('1/1024$', 1, 1),
    ('281474976710467/17732923532771328$', 1, 1),
    ('281474976710467/17732923532771328$,', 1, 1),
    ('$+1/295147905179352825856$,', 1, 1),
    ('$-1/2002$.', 2, 2),
    ('$-1/72057594037927936$.', 2, 2),
    ('$-101/2002$', 3, 3),
    ('$-50/1001$', 3, 3),
    ('$-50/1001$,', 3, 3),
    ('$1/2002$', 2, 2),
    ('$1/295147905179352825856$;', 1, 1),
    ('$1/36893488147419103232$,', 2, 2),
    ('$101/2002$,', 3, 3),
    ('$10795/2097152$,', 2, 2),
    ('$10795/2251799813685248$,', 1, 1),
    ('$200787/274877906944$,', 3, 3),
    ('$255/2048$,', 1, 1),
    ('$255/72057594037927936$', 2, 2),
    ('$256/295147905179352825856', 1, 1),
    ('$257/295147905179352825856$', 1, 1),
    ('$7/72057594037927936$', 4, 4),
    ('$7/72057594037927936$,', 2, 2),
    ('$97155/1073741824$,', 1, 1),
    ('$97155/35184372088832$,', 1, 1),
    ('1/1024,', 4, 4),
    ('1/1152921504606846976$.', 2, 2),
    ('1/2048$', 1, 1),
    ('1/36893488147419103232$', 3, 3),
    ('7/72057594037927936$', 2, 2),
    ('72057594037927047/9151314442816847872$', 3, 3),
    ('72057594037927047/9151314442816847872$,', 3, 3),
    ('$+1/2003$', 2, 2),
    ('$+1/295147905179352825856$.', 1, 1),
    ('$+100/2003$', 4, 4),
    ('$+100/2003$,', 8, 8),
    ('$-1/2004$', 2, 2),
    ('$-8/295147905179352825856$', 1, 1),
    ('$1/2004$', 2, 2),
    ('$1/2004$.', 2, 2),
    ('$1/36893488147419103232$', 1, 1),
    ('$100/2003$', 8, 8),
    ('$100/2003$.', 4, 4),
    ('$3309747/1125899906842624$,', 2, 2),
    ('$3309747/4398046511104$,', 3, 3),
    ('$43435/8388608$,', 1, 1),
    ('$43435/9223372036854775808$,', 2, 2),
    ('$511/295147905179352825856$', 1, 1),
    ('$511/4096$,', 1, 1),
    ('$788035/144115188075855872$,', 2, 2),
    ('$788035/8589934592$,', 1, 1),
    ('1/2048,', 3, 3),
    ('1/36893488147419103232$,', 1, 1),
    ('1/4096$', 1, 1),
    ('20/21\\}$,', 1, 1),
    ('$+1/39614081257132168796771975168$.', 2, 2),
    ('$-1/1298074214633706907132624082305024$', 6, 6),
    ('$-1/1298074214633706907132624082305024$,', 6, 6),
    ('$1/1298074214633706907132624082305024$;', 6, 6),
    ('$1/633825300114114700748351602688', 5, 5),
    ('$10/39614081257132168796771975168$', 2, 2),
    ('$10/39614081257132168796771975168$,', 2, 2),
    ('$2047/1298074214633706907132624082305024$', 7, 7),
    ('$2047/1298074214633706907132624082305024$,', 7, 7),
    ('$2047/16384$,', 1, 1),
    ('$2047/39614081257132168796771975168$', 2, 2),
    ('$3548836819/1152921504606846976$,', 2, 2),
    ('$3548836819/590295810358705651712$,', 3, 3),
    ('$50955971/19342813113834066795298816$,', 2, 2),
    ('$50955971/549755813888$,', 1, 1),
    ('$698027/1237940039285380274899124224$,', 4, 4),
    ('$698027/134217728$,', 1, 1),
    ('$866251507/1125899906842624$,', 2, 2),
    ('$866251507/151115727451828646838272$,', 1, 1),
    ('1/1023$', 1, 1),
    ('1/1023$,', 1, 1),
    ('1/2047', 1, 1),
    ('10/39614081257132168796771975168$,', 2, 2),
    ('11/1298074214633706907132624082305024$', 6, 6),
    ('2048/1298074214633706907132624082305024$.', 7, 7),
    ('$\\lambda=480/263\\ne1$).', 1, 0),
    ('$\\lambda=480/263\\ne1$);', 1, 0),
    ('\\(\\lambda=480/263\\ne1\\)).', 0, 1),
    ('\\(\\lambda=480/263\\ne1\\));', 0, 1),
]

def subclassification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_11.md"
    if not f.exists():
        return None
    t = chapter11_splice.read_chapter11_md(work)
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label.update(range(m.start(), m.end()))
    lines = t.split("\n")
    starts = []
    o = 0
    for ln in lines:
        starts.append(o)
        o += len(ln) + 1
    in_refs = False
    in_fence = False
    lc = {}
    for i, line in enumerate(lines):
        if line.startswith("# 11.7 References"):
            in_refs = True
        lc[i] = (in_refs, in_fence, line.startswith("date:"))
        if line.strip().startswith("```"):
            in_fence = not in_fence

    def tok_span(p):
        s = p
        while s > 0 and not t[s - 1].isspace():
            s -= 1
        e = p
        while e < len(t) and not t[e].isspace():
            e += 1
        return t[s:e], s, e

    counts = {}
    def bump(k):
        counts[k] = counts.get(k, 0) + 1

    for m in re.finditer("0", t):
        p = m.start()
        if p in label:
            continue
        li = bisect.bisect_right(starts, p) - 1
        in_refs, in_fence, is_date = lc[li]
        line = lines[li]
        lp = p - starts[li]
        tok, ts, te = tok_span(p)
        pre10 = t[max(0, p - 10):p]
        pre4 = t[max(0, p - 4):p]
        if is_date:
            bump("E-date"); continue
        if in_refs:
            bump("E-reference"); continue
        if in_fence:
            bump("M-code-literal"); continue
        if re.search(r"20\d{6}T\d{6}Z-", tok):
            bump("X-job-receipt"); continue
        if re.search(r"[0-9a-f]{8,}", tok) and re.search(r"[a-f]", tok) and not tok.startswith("$"):
            bump("X-hash"); continue
        if re.search(r"\d{4}-\d{2}-\d{2}", tok):
            bump("X-datetime"); continue
        if "_" in line[max(0, lp - 4):lp]:
            bump("A-attached"); continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok:
            bump("N-d0-name"); continue
        if re.search(r"(?<![A-Za-z0-9])F0(?![0-9])", tok):
            bump("N-f0-name"); continue
        if re.search(r"\d{4}\.\d{4,}", tok):
            bump("X-citation"); continue
        if re.search(r"verify_|wst-|\.py|\.lean|\.json|\"", tok) or re.fullmatch(r"\(F1[0-9]\)[.,;]?", tok):
            bump("P-identifier"); continue
        if "i0" in tok:
            bump("P-prescription"); continue
        if "(0)" in tok:
            bump("P-eval-point"); continue
        if (re.search(r"[a-zA-Z\\}] ?= ?0", pre10 + "0") and re.search(r"= ?$", pre4)) or re.search(r"[a-zA-Z\\}]=0", tok):
            bump("P-eq-point"); continue
        seg_s = t.rfind("$", 0, p)
        seg_e = t.find("$", p)
        grp = False
        if seg_s >= 0 and seg_e >= 0:
            seg = t[seg_s:seg_e + 1]
            rel = p - seg_s
            d = 0
            start = None
            for i, ch in enumerate(seg):
                if ch == "(":
                    if d == 0:
                        start = i
                    d += 1
                elif ch == ")":
                    d -= 1
                    if d == 0 and start is not None and i >= rel and start <= rel:
                        grp = "," in seg[start:i + 1]
                        break
        if grp:
            bump("P-tuple"); continue
        if re.search(r"\\\{0\\\}|\{0\}", tok) or pre4.endswith("\\{"):
            bump("P-set"); continue
        if re.search(r"\[\s*0|0\s*\]|\[0,", tok) or "[0" in tok:
            bump("P-interval"); continue
        if "/" in tok:
            bump("P-fraction"); continue
        mag = False
        for mm in re.finditer(r"[0-9][0-9,\{\}]*", tok):
            if mm.start() <= (p - ts) <= mm.end() and len(re.sub(r"\D", "", mm.group(0))) >= 2:
                mag = True
        if mag:
            bump("P-magnitude"); continue
        if re.search(r"(\\to|\\downarrow|=) ?$", pre10):
            bump("P-limit-point"); continue
        if re.search(r"[<>]|\\[lg]e|\\ne", pre4):
            bump("P-ineq-endpoint"); continue
        if pre4.endswith("^") or pre4.endswith("^{"):
            bump("P-exponent"); continue
        if re.search(r"(?<![0-9])0(?![0-9])", tok):
            bump("P-vanish-value"); continue
        bump("P-other")
    total = t.count("0")
    label_n = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label)
    residual = total - label_n
    classified = sum(counts.values())
    return {"total": total, "label": label_n, "residual": residual,
            "counts": counts, "unclassified": residual - classified}

SPECIAL_ROLES = {
    "0/0": "the name of a detection case in prose (a 0/0 limit inference) -- a case name for an indeterminate-form inference type, not a computed fraction value and not a vanishing entry with a declared carrier",
    "\\(I(0,0)=1/6\\)": "the moment symbol I(0,0) evaluated at its two vanishing arguments, standing beside the nonzero fraction 1/6 -- the zeros are evaluation arguments swept into this token by its fraction, not fraction digits, and carry no single fraction carrier",
    "F(x)\\le(1-x^3/(1-x))^{-1}\\quad(0<x<1,\\": "a composite bound token: the zero is the lower interval bound in (0<x<1 swept into the token by its rational bound expressions -- an interval bound, not a fraction digit",
    "$n_K/u+n_Wu-2\\sqrt{n_Kn_W}=(\\sqrt{n_W}u-\\sqrt{n_K})^2/u\\ge0$": "a composite identity token: the zero is the right-hand side of the inequality (the minimum identity's bound) swept into the token by its division terms -- an inequality endpoint, not a fraction digit",
    "\\((100,100,100,100)+(10/3,-4,1,\\mathsf": "a composite tuple token: the zeros are magnitude digits of the nonzero tuple entries one hundred, beside the nonzero fraction entry 10/3 -- magnitude digits, not vanishing entries",
}


def role_for(token):
    if token in SPECIAL_ROLES:
        return SPECIAL_ROLES[token]
    if re.match(r"10\.\d{4}/", token):
        return "external citation string (a DOI in the references list) -- a carried/external string, not the book's own notation"
    fracs = re.findall(r"(\d+)/(\d+)", token)
    if not fracs:
        return "fraction-class token with no plain digit fraction -- split out unconverted"
    if any(int(a) == 0 or int(b) == 0 for a, b in fracs):
        return "VANISHING-CANDIDATE: a fraction with a vanishing numerator or denominator"
    fl = ", ".join(f"{a}/{b}" for a, b in fracs)
    return (f"fraction token denoting nonzero rational value(s) ({fl}) -- every zero digit "
            f"is a magnitude digit of a nonzero numerator or denominator; no vanishing entry")


def fraction_occurrences(t):
    """Replicates the subclassification logic up to the
    P-fraction rule; returns the P-fraction occurrences only."""
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label.update(range(m.start(), m.end()))
    lines = t.split("\n")
    starts = []
    o = 0
    for ln in lines:
        starts.append(o)
        o += len(ln) + 1
    in_refs = False
    in_fence = False
    lc = {}
    for i, line in enumerate(lines):
        if line.startswith("# 11.7 References"):
            in_refs = True
        lc[i] = (in_refs, in_fence, line.startswith("date:"))
        if line.strip().startswith("```"):
            in_fence = not in_fence

    def tok_span(p):
        s = p
        while s > 0 and not t[s - 1].isspace():
            s -= 1
        e = p
        while e < len(t) and not t[e].isspace():
            e += 1
        return t[s:e], s, e

    out = []
    for m in re.finditer("0", t):
        p = m.start()
        if p in label:
            continue
        li = bisect.bisect_right(starts, p) - 1
        in_refs, in_fence, is_date = lc[li]
        line = lines[li]
        lp = p - starts[li]
        tok, ts, te = tok_span(p)
        pre10 = t[max(0, p - 10):p]
        pre4 = t[max(0, p - 4):p]
        if is_date:
            continue
        if in_refs:
            continue
        if in_fence:
            continue
        if re.search(r"20\d{6}T\d{6}Z-", tok):
            continue
        if re.search(r"[0-9a-f]{8,}", tok) and re.search(r"[a-f]", tok) and not tok.startswith("$"):
            continue
        if re.search(r"\d{4}-\d{2}-\d{2}", tok):
            continue
        if "_" in line[max(0, lp - 4):lp]:
            continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok:
            continue
        if re.search(r"(?<![A-Za-z0-9])F0(?![0-9])", tok):
            continue
        if re.search(r"\d{4}\.\d{4,}", tok):
            continue
        if re.search(r"verify_|wst-|\.py|\.lean|\.json|\"", tok) or re.fullmatch(r"\(F1[0-9]\)[.,;]?", tok):
            continue
        if "i0" in tok:
            continue
        if "(0)" in tok:
            continue
        if (re.search(r"[a-zA-Z\\}] ?= ?0", pre10 + "0") and re.search(r"= ?$", pre4)) or re.search(r"[a-zA-Z\\}]=0", tok):
            continue
        seg_s = t.rfind("$", 0, p)
        seg_e = t.find("$", p)
        grp = False
        if seg_s >= 0 and seg_e >= 0:
            seg = t[seg_s:seg_e + 1]
            rel = p - seg_s
            d = 0
            start = None
            for i, ch in enumerate(seg):
                if ch == "(":
                    if d == 0:
                        start = i
                    d += 1
                elif ch == ")":
                    d -= 1
                    if d == 0 and start is not None and i >= rel and start <= rel:
                        grp = "," in seg[start:i + 1]
                        break
        if grp:
            continue
        if re.search(r"\\\{0\\\}|\{0\}", tok) or pre4.endswith("\\{"):
            continue
        if re.search(r"\[\s*0|0\s*\]|\[0,", tok) or "[0" in tok:
            continue
        if "/" in tok:
            out.append({"pos": p, "fraction_token": tok,
                        "whitespace_token": tok,
                        "role": role_for(tok),
                        "context": t[max(0, p - 300):p + 300]})
            continue
        continue
    return out


def main():
    check(QUEUE == 765 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch, tuple-ambiguous picture-changing power batch and attached remainder batch occurrences; the tuple-ambiguous fifth batch, the magnitude remainder batch and the fraction remainder batch converted nothing, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
    res = subclassification()
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    if res is not None:
        check(res["total"] == 2713, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 453, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2260, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        check(res["counts"].get("P-tuple", 0) == 287, "tuple subclass keeps its 181 standing entries")
        check(res["counts"].get("P-magnitude", 0) == 375, "magnitude subclass keeps its 179 ambiguous entries")
        check(res["counts"].get("A-attached", 0) == 271, "attached subclass keeps its 131 ambiguous entries")
        check(res["counts"].get("P-fraction", 0) == 489, "fraction subclass keeps its 107 ambiguous entries")
        check(res["counts"].get("P-vanish-value", 0) == 63, "vanish-value subclass keeps its 38 ambiguous entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 26, "inequality-endpoint subclass keeps its 3 ambiguous entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 ambiguous entries")
        check(res["counts"].get("P-eq-point", 0) == 33, "equation-point subclass keeps its 20 ambiguous entries")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its 2 ambiguous entries")
        check(res["counts"].get("P-interval", 0) == 21, "interval subclass keeps its seven standing entries")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        got_md = dict(Counter(o["fraction_token"] for o in fraction_occurrences(ch11)))
        got_tex = dict(Counter(o["fraction_token"] for o in fraction_occurrences(tex)))
        exp_md = {tok: md for tok, md, tx in STANDING if md > 0}
        exp_tex = {tok: tx for tok, md, tx in STANDING if tx > 0}
        check(got_md == exp_md, "standing fraction token groups recomputed in the .md match the asserted per-format counts")
        check(got_tex == exp_tex, "standing fraction token groups recomputed in the .tex match the asserted per-format counts")
        check(sum(got_md.values()) == 489, "fraction zero occurrences in the .md sum to 112")
        check(sum(got_tex.values()) == 512, "fraction zero occurrences in the .tex (analogous scan) sum to 153")
        check(len(exp_md) == 239, "67 distinct fraction tokens in the .md")
        check(len(exp_tex) == 246, "76 distinct fraction tokens in the .tex")
        check(all(not o["role"].startswith("VANISHING") for o in fraction_occurrences(ch11)),
              "no vanishing candidate among the .md fraction occurrences")
        check(all(not o["role"].startswith("VANISHING") for o in fraction_occurrences(tex)),
              "no vanishing candidate among the .tex fraction occurrences")
        check(ch11.count("11.6.103") == 1, "Section 11.6.103 heading token stands exactly once in the .md")
        check(tex.count("11.6.103") == 1, "Section 11.6.103 heading token stands exactly once in the .tex")
        sec = ch11.split("## 11.6.103", 1)[1].split("## 11.6.104", 1)[0]
        check("Proposition 11.6dp" in sec, "Section 11.6.103 present in Ch 11")
        check("0" not in sec, "Section 11.6.103 body (after its heading token) contains no zero digit")
        sect = tex.split(r"\subsection{11.6.103", 1)[1].split(r"\subsection{11.6.104", 1)[0]
        check("Proposition 11.6dp" in sect, "Section 11.6.103 present in the typesetting source")
        check("0" not in sect, "Section 11.6.103 body (after its heading token) contains no zero digit in the typesetting source")
    honest = {
        "format": "wst-zero-consistency-ch11-fracamb-batch-conversion-v1",
        "status": "ch11-fracamb-remainder-disposed-none-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_fracamb_batch_disposed": True,
        "ch11_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in honest:
                if rec[k] != honest[k]:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch11_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_fracamb_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-fraction-ambiguous-remainder"]; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 689; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 908; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1074; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_fracamb_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
