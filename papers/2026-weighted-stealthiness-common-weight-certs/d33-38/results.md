# T77 verification results

The six certificates give $W_d<\Delta_{\rm LP,d}$ for d=33 through 38 under the stationary attainment and rigidity assumptions in [the proof](proof.md). The numerical gap bounds $r_{u,d}-f_d$ from below. The LP columns satisfy lower $\le 1/C_d\le\Delta_{\rm LP,d}<$ upper.

| d | C_d | b | gap | LP lower | LP upper | boxes | fresh s | peak KiB | status |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---|
|33|10960.754|10960.760|0.006|0.00009123459|0.00009124344|263804|35.85|167816|PASS|
|34|15498.700|15498.710|0.010|0.00006452154|0.00006452917|447851|35.15|188108|PASS|
|35|21942.437|21942.440|0.003|0.00004557378|0.00004558055|673627|44.35|221112|PASS|
|36|31101.700|31101.720|0.020|0.00003215258|0.00003215846|757473|54.90|230372|PASS|
|37|44134.000|44134.010|0.010|0.00002265826|0.00002266339|979634|39.31|185560|PASS|
|38|62694.250|62694.260|0.010|0.00001595042|0.00001595470|1254943|63.63|211484|PASS|

| d | primal leaves | spatial / frequency entries | G / S compact leaves | S nodes | radial leaves | origin margin floor at 10⁹ | secondary boxes | unresolved |
|---:|:---|:---|:---|---:|:---|---:|---:|---:|
|33|317 / 339|34 / 32|11 / 77|1772|180 / 179|636|184640|0|
|34|327 / 349|32 / 33|8 / 81|1864|181 / 172|2209|324110|0|
|35|337 / 360|53 / 31|0 / 72|1657|190 / 179|4080|539495|0|
|36|341 / 373|52 / 31|0 / 78|1795|184 / 181|3657|595748|0|
|37|355 / 374|32 / 36|16 / 82|1887|197 / 186|31|774802|0|
|38|365 / 389|43 / 33|16 / 91|2094|189 / 196|1150|974888|0|

Each pass covered **4,377,332 boxes** with **3,393,683 secondary acceptances** and **zero unresolved**. The totals are 2,042 / 2,184 primal leaves, 1,121 / 1,093 radial leaves, 246 spatial entries, 196 frequency entries, 51 compact G leaves, 481 compact S leaves and 11,069 S nodes. The control is separate.

## Adversarial point audit

The independent [direct recurrence audit](receipts/points.stdout) passed 228 evaluations. For each dimension these include two degeneracies and the centers and eight corners of four boxes selected by the exact traversal. The table gives the box with smallest strict secondary excess, using grid indices in units of 1/G. The last two columns refer respectively to the least accepted secondary vertex value over the whole traversal and the lowest outward endpoint among the 38 audited evaluations.

| d | lower indices | k | least excess × 10¹² | least vertex bound × 10¹² | audit minimum lower × 10²⁴ |
|---:|:---|---:|---:|---:|---:|
|33|16048, 16208, 16520|8|57|10608537|588734209166648611|
|34|24838, 24876, 24890|2|1151|6339288|63944657043740138|
|35|16890, 16916, 17072|2|203/2|11330638|1582036711269677836|
|36|25798, 26072, 26140|2|10627/18|12411099|525809573210633597|
|37|28474, 28966, 28994|2|50743/169|6561994|4138796296878092705|
|38|37996, 38764, 38768|2|34139/289|4898450|1407022457518512500|

## Replay and resource use

| pass | main stages s | peak KiB | control s | point audit s | total proof and audit s |
|:---|---:|---:|---:|---:|---:|
|[receipts](receipts/summary.stdout)|273.19|230372|5.10|3.00|281.29|
|[replayed](replayed/summary.stdout)|111.57|207156|1.64|3.07|116.28|

Times sum the recorded hundredths of seconds from GNU time. The main-stage column covers the three verification stages for each of the six dimensions. Peak KiB is the largest recorded process RSS. Environment capture, compilation, reporting, packaging and the auxiliary bounds check are excluded from the time totals.

The [comparison](receipts/comparison.stdout) checks all 19 proof outputs after discovery prefixes and the full point logs. The [d=24 negative control](receipts/bessel24.stdout) at 518.250 fails its origin condition as required. Its outward ceiling is 518.247837996, the scaled margin floor is −4172 and the half-line tests have 148 / 149 leaves. See [auxiliary rational checks](receipts/bounds.stdout) and [reproduction instructions](README.md).
