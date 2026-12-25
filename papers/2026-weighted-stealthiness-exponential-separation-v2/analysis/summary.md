# Paper A v8 · Effective separation for weighted stealthiness

For all integers \(D\ge N\) the certificate proves
\[
 W_D\le \exp(-\eta D)\,\Delta_{\mathrm{LP},D}.
\]
**The largest certified rate is 1.09024e-11 from dimension 116,547,866,105,175.** The start for 8.8560847e-12 is **6,116,157,312,582**. Both requested milestones remain open. This rate is below 1.09754e-11 and 1.10e-11, and the latter start exceeds five trillion.

## Executive comparison

| Quantity | Paper A v7 (T172) | Paper A v8 (T185) |
|---|---:|---:|
| Largest achieved rate | 1.090126e-11 | **1.09024e-11** |
| Start for that version's largest rate | 204,203,314,203,922 | **116,547,866,105,175** |
| Start for 1.090126e-11 | 204,203,314,203,922 | **99,054,085,741,227** |
| Start for 8.8560847e-12 | 6,687,986,055,416 | **6,116,157,312,582** |
| Restricted upper bound with \(0<\tau\le\nu_c\) | 1.09754e-11 | 1.09631e-11, or 1.09594e-11 for \(\gamma\ge.5\) |
| Coefficient of \((D/2)^{1/3}\) in the LP lower bound | 2.36 | **2.70** |
| Start for that LP lemma | 6,400,000,000,000 | 4,950,000,000,000 |
| Degree of lip displacement | 63 | 63 |
| Multiplier of the squared deficit in the price | .11984 | .11991 − .04 \(z_b\) |
| Conditional support base | 6.3174929289 | 6.31749292896 |
| Closed bands / distinct targets tabulated | 111 / 44 | 39 / 8 |

At the old maximum rate the sufficient start decreases by **51.49%**. At 8.8560847e-12 it decreases by **8.55%**. These are sufficient starts. The lower bound on the LP infimum alone does not prove the separation at its own starting dimension.

## What changes the estimates

1. **Mellin and Airy estimate.** Part I of [the proof](proof.md) retains a mixed fourth-order term on a rectangle. Three translated Airy functions give constraints on the signed radial density. Integrating the two signs of the modified kernel before maximizing over the input point bounds the normalized negative mass by 0.486, contradicting its value 1/2. This pays for the physical atom on finite bands.
2. **Packet cost and contour.** Parts II–V use a cubic upper bound on the packet cost, verified over the actual nonnegative deficit on 512 by 4 rectangles. The multiplier need only improve in aggregate. The two signs of the displaced lips enter separately. The angular integral gives \(\nu_c>6.03868341\cdot10^{-8}\) and the computation uses \(\tau=6.03868\cdot10^{-8}\). The proof adjusts the short contour and saddle estimates to admit the larger finite-band dilations.
3. **Scope of the obstruction.** Part IV bounds every finite displacement degree for price (4), starts in [5.25, 5.34], \(0<\tau\le\nu_c\), \(z_b\le.014\), the stated coefficient and displacement limits, and the same final wing and infinite-band tests, including \(V/\sqrt\tau>2\) and \(R_a\ge\eta>0\). The proof retains the second Fourier mode in the wing estimate and uses local derivatives of the comparison polynomial. The upper bound is 1.09631e-11 for \(\gamma\ge0\) and 1.09594e-11 for \(\gamma\ge.5\). The tested bands satisfy the latter condition. These are upper bounds for the specified tests. They do not imply a sharp maximum or a limit for different kernels. The two versions use different prices.
4. **Conditional result.** Part VI treats the support of Y given each pair X,Z of positive probability, with V unrestricted. A larger base in the sufficient condition \(\#\operatorname{supp}(Y\mid X,Z)\le K^{D/2}\) admits more sites. Thus 6.31749292896 slightly enlarges the class. The principal improvement here is in the separate finite-dimensional integer bounds. The conditional result is independent of the separation proof.

## Tradeoff table

| Rate \(\eta\) | v7 start | v8 start \(N\) | Last v8 band |
|---:|---:|---:|---:|
| 1.09024e-11 | — | 116,547,866,105,175 | 11 |
| 1.090126e-11 | 204,203,314,203,922 | 99,054,085,741,227 | 14 |
| 1.088106e-11 | 113,052,132,017,339 | 79,649,796,401,632 | 17 |
| 1.08e-11 | 61,215,285,578,335 | 50,081,526,977,054 | 20 |
| 1.05e-11 | 25,037,535,061,918 | 22,610,669,664,440 | 23 |
| 1e-11 | 13,296,659,748,104 | 12,231,838,805,122 | 26 |
| 9.2268e-12 | 7,938,838,294,042 | 7,352,081,646,405 | 29 |
| 8.8560847e-12 | 6,687,986,055,416 | 6,116,157,312,582 | 39 |

## Sufficient conditional support sizes

| D | v7 | v8 | Increase |
|---:|---:|---:|---:|
| 2 | 9 | 9 | 0 |
| 3 | 26 | 26 | 0 |
| 4 | 75 | 76 | 1 |
| 5 | 206 | 208 | 2 |
| 6 | 556 | 570 | 14 |
| 7 | 1,509 | 1,531 | 22 |
| 8 | 3,951 | 4,086 | 135 |
| 9 | 10,380 | 10,820 | 440 |
| 10 | 26,932 | 28,439 | 1,507 |

The radial tests have degree five in dimensions 2 and 3 and degree seven in dimensions 4 through 10. Their coefficients are fixed rational data. The integer bounds use outward estimates of the norm integral, including its exterior tail.

## Coverage and rate audit

Band 1 is \([N_1,\infty)\). Band \(i>1\) is \([N_i,N_{i-1}]\), closed at both ends. The verifier checks 38 shared junctions, 77 atom endpoints and zero uncovered integers. On the infinite band \(R_a\ge\eta\) suffices. The strict check gives \(R_a>1.09028942\cdot10^{-11}>\eta\). On a finite band the proof checks the combined atom inequality at both endpoints using the Mellin gain. A negative \(R_a\) there is allowed. All three columns on the right give lower bounds multiplied by \(10^{20}\) and rounded down. The actual inequalities use the full interval data.

| Band | Rate | Start | \(10^{11}j\) | \(10^9w_P\) | \(R_u\) | \(R_a\) | \(R_s\) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1.09024e-11 | 1,234,500,690,934,142,505 | 99974119367 | 4510 | 1090242444 | 1090289429 | 1581715113 |
| 2 | 1.09024e-11 | 54,192,001,372,810,163 | 99977201390 | 4510 | 1090292869 | 904074505 | 1590944877 |
| 3 | 1.09024e-11 | 7,178,780,768,168,014 | 99998618063 | 9857 | 1090643285 | -406058947 | 1655081602 |
| 4 | 1.09024e-11 | 1,849,741,880,031,909 | 100067716519 | 38546 | 1091774121 | -4667588579 | 1862011491 |
| 5 | 1.09024e-11 | 732,540,245,051,688 | 100204810747 | 97371 | 1094018901 | -13128391387 | 2272569162 |
| 6 | 1.09024e-11 | 387,390,695,726,566 | 100401501925 | 184036 | 1097242206 | -25274078177 | 2861602691 |
| 7 | 1.09024e-11 | 249,581,772,515,795 | 100627297473 | 285506 | 1100946357 | -39222937953 | 3537795643 |
| 8 | 1.09024e-11 | 184,156,635,472,794 | 100849434668 | 386758 | 1104594552 | -52950098342 | 4203033054 |
| 9 | 1.09024e-11 | 149,202,031,349,376 | 101045820607 | 477182 | 1107822279 | -65088680202 | 4791152941 |
| 10 | 1.09024e-11 | 128,952,613,011,177 | 101207056816 | 551950 | 1110474132 | -75056255758 | 5274009491 |
| 11 | 1.09024e-11 | 116,547,866,105,175 | 101332805010 | 610560 | 1112543780 | -82830871860 | 5650589586 |
| 12 | 1.090126e-11 | 108,126,002,747,674 | 101427300005 | 658034 | 1114099887 | -88683558415 | 5933575308 |
| 13 | 1.090126e-11 | 102,665,858,836,076 | 101501724520 | 692942 | 1115325992 | -93285653857 | 6156455612 |
| 14 | 1.090126e-11 | 99,054,085,741,227 | 101555355458 | 718145 | 1116209811 | -96602107555 | 6317065061 |
| 15 | 1.088106e-11 | 89,128,476,133,600 | 101602024814 | 566551 | 1116979097 | -98964144987 | 6456824084 |
| 16 | 1.088106e-11 | 83,252,697,569,731 | 101720771488 | 606395 | 1118937281 | -106259068345 | 6812436406 |
| 17 | 1.088106e-11 | 79,649,796,401,632 | 101802029091 | 633728 | 1120277913 | -111251143186 | 7055779694 |
| 18 | 1.08e-11 | 61,822,866,094,562 | 101848611947 | 817704 | 1121046703 | -114621133743 | 7195284569 |
| 19 | 1.08e-11 | 53,976,159,641,761 | 102194990723 | 935936 | 1126768751 | -135906155007 | 8232590290 |
| 20 | 1.08e-11 | 50,081,526,977,054 | 102406040661 | 1008325 | 1130259974 | -148876252497 | 8864624770 |
| 21 | 1.05e-11 | 30,147,184,346,245 | 102500820505 | 1663528 | 1131829009 | -156581031255 | 9148476153 |
| 22 | 1.05e-11 | 24,657,908,401,943 | 103550364982 | 1676001 | 1149252121 | -220031600494 | 12291557005 |
| 23 | 1.05e-11 | 22,610,669,664,440 | 104067343733 | 1826346 | 1157866854 | -251721073471 | 13839761513 |
| 24 | 1e-11 | 14,868,880,127,665 | 104269110130 | 2783703 | 1161234823 | -266802155817 | 14444018727 |
| 25 | 1e-11 | 12,898,401,761,775 | 105676448654 | 3203630 | 1184817169 | -353100421199 | 18658600895 |
| 26 | 1e-11 | 12,231,838,805,122 | 106250234889 | 3376003 | 1194477183 | -388288571737 | 20376929146 |
| 27 | 9.2268e-12 | 8,516,766,992,039 | 106445280208 | 4139180 | 1197766830 | -402377239624 | 20961059125 |
| 28 | 9.2268e-12 | 7,625,822,123,333 | 108262566806 | 4214662 | 1228561794 | -512403983811 | 26403305884 |
| 29 | 9.2268e-12 | 7,352,081,646,405 | 108904028932 | 4369015 | 1239493799 | -551626518017 | 28324303647 |
| 30 | 8.8560847e-12 | 6,485,267,995,924 | 109100785129 | 4956704 | 1242853445 | -565288671597 | 28913553447 |
| 31 | 8.8560847e-12 | 6,234,172,082,144 | 109907988258 | 5152817 | 1256668255 | -614651135742 | 31330899254 |
| 32 | 8.8560847e-12 | 6,154,682,485,670 | 110176338370 | 5218187 | 1261272171 | -631061919583 | 32134532210 |
| 33 | 8.8560847e-12 | 6,128,811,758,060 | 110265076776 | 5239823 | 1262795835 | -636488718679 | 32400278729 |
| 34 | 8.8560847e-12 | 6,120,316,263,187 | 110294370629 | 5246968 | 1263298953 | -638280192708 | 32488005564 |
| 35 | 8.8560847e-12 | 6,117,517,770,048 | 110304035214 | 5249325 | 1263464956 | -638871232367 | 32516948272 |
| 36 | 8.8560847e-12 | 6,116,595,030,862 | 110307223693 | 5250103 | 1263519724 | -639066225635 | 32526496868 |
| 37 | 8.8560847e-12 | 6,116,290,747,515 | 110308275586 | 5250359 | 1263537792 | -639130552746 | 32529646991 |
| 38 | 8.8560847e-12 | 6,116,190,404,335 | 110308622489 | 5250444 | 1263543751 | -639151768869 | 32530685868 |
| 39 | 8.8560847e-12 | 6,116,157,312,582 | 110308736895 | 5250472 | 1263545716 | -639158765689 | 32531028482 |

## Reproduction

Run these commands from the directory containing the six files. Python 3.10 or newer and its standard library suffice. The copied script reads only its own source for data and arithmetic checks. The reference output is [receipt.txt](receipt.txt). A successful run exits with status zero, ends in PASS, rejects all 41 mutations and leaves [stderr.txt](stderr.txt) empty.

~~~sh
set -eu
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
export NUMEXPR_NUM_THREADS=1 BLIS_NUM_THREADS=1
check_dir=$(mktemp -d)
cp proof.md summary.md replay.py receipt.txt stderr.txt SHA256SUMS "$check_dir/"
cd "$check_dir"
python3 -B - <<'PY'
import hashlib
import pathlib
import re
files = {p.name for p in pathlib.Path('.').iterdir()}
expected = {'proof.md', 'summary.md', 'replay.py', 'receipt.txt', 'stderr.txt'}
assert files == expected | {'SHA256SUMS'}
lines = pathlib.Path('SHA256SUMS').read_text().splitlines()
assert len(lines) == len(expected)
for line in lines:
    digest, name = line.split()
    expected.remove(name)
    assert hashlib.sha256(pathlib.Path(name).read_bytes()).hexdigest() == digest
assert not expected
excluded = re.compile(b"wit" + b"ness", re.I)
assert all(not excluded.search(pathlib.Path(p).read_bytes()) for p in files)
PY
python3 -B replay.py > fresh.txt 2> fresh.err
test ! -s stderr.txt
test ! -s fresh.err
cmp receipt.txt fresh.txt
cmp stderr.txt fresh.err
tail -n 4 fresh.txt
~~~

The verifier uses exact integer and rational arithmetic and closed dyadic enclosures. It rejects floating point literals, guards division and powers, checks the tables and rejects perturbed data. The analytic reductions are in [proof.md](proof.md), including all assumptions for the restricted estimate. No search software is needed for replay.

T185_DONE
