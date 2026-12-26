# T79 continuum certificates

Under the stationary attainment and rigidity assumptions in [the proof](proof.md), each passing row gives $W_d<\Delta_{\rm LP,d}$. The gap $b-C_d$ bounds $r_{u,d}-f_d$ from below. The LP columns satisfy $\text{lower}\le1/C_d\le\Delta_{\rm LP,d}<\text{upper}$.

| d | C_d | b | gap | LP lower | LP upper | boxes | fresh s | peak KiB | status |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---|
|39|89152.100|89152.110|0.010|0.00001121678|0.00001122034|185569|35.55|200384|PASS|
|40|126902.535|126902.545|0.010|0.00000788006|0.00000788306|205704|42.16|211156|PASS|
|41|180811.490|180811.500|0.010|0.00000553062|0.00000553315|197290|47.86|285392|PASS|
|42|257859.090|257859.100|0.010|0.00000387808|0.00000388020|196405|49.03|223872|PASS|
|43|368065.855|368065.865|0.010|0.00000271690|0.00000271866|312713|74.52|334768|PASS|
|44|525826.250|525826.260|0.010|0.00000190176|0.00000190323|320973|73.98|310284|PASS|

| d | primal leaves | spatial / frequency entries | G / S compact leaves | S nodes | radial leaves | origin margin floor at 10⁹ | secondary boxes | unresolved |
|---:|:---|:---|:---|---:|:---|---:|---:|---:|
|39|372 / 391|35 / 57|23 / 128|2945|230 / 226|2242|97365|0|
|40|380 / 403|45 / 64|16 / 129|2968|217 / 224|768|89436|0|
|41|395 / 413|69 / 59|16 / 128|2945|209 / 219|517|76950|0|
|42|400 / 423|44 / 52|32 / 189|4348|214 / 213|341|75030|0|
|43|404 / 431|55 / 61|32 / 257|5912|203 / 208|250|123771|0|
|44|358 / 379|56 / 56|32 / 261|6004|190 / 188|149|123474|0|

Each pass covered **1,418,654 boxes** with **586,026 secondary acceptances** and **zero unresolved**. The totals are 2,309 / 2,440 primal leaves, 1,263 / 1,278 radial leaves, 304 spatial entries, 349 frequency entries, 151 compact G leaves, 1092 compact S leaves and 25,122 S nodes. The control is separate.

## Independent point checks

The [outward recurrence audit](receipts/points.stdout) passed 228 checks per pass. Each dimension includes collapse, (0,h,h) and the centers and eight corners of four boxes chosen by exhaustive traversal. The indices below describe the box with the smallest strictly positive secondary excess, in units of 1/G. The last two columns give minima over all secondary acceptances and over all audited points, respectively.

| d | lower indices | k | least excess × 10¹² | least vertex bound × 10¹² | audit minimum lower × 10²⁴ |
|---:|:---|---:|---:|---:|---:|
|39|18226, 18628, 18640|2|8863/4|3646623|3960197414353401890|
|40|27884, 28524, 28544|4|10410|2890191|3217536315106543707|
|41|28408, 29132, 29152|4|29414/3|2426915|336047642842814637|
|42|28928, 29736, 29736|8|955/9|1520114|1885269316117033866|
|43|41760, 42976, 42992|8|942518/289|888472|48767656729344263|
|44|42564, 43824, 43826|2|1201531/289|751463|1161606865881525871|

## Replay and resource use

| pass | main stages s | peak KiB | control s | points s | bounds s | total proof and audit s |
|:---|---:|---:|---:|---:|---:|---:|
|[receipts](receipts/summary.stdout)|323.10|334768|4.27|4.15|0.16|331.68|
|[replayed](replayed/summary.stdout)|227.19|259924|0.67|4.10|0.16|232.12|

Times sum the recorded hundredths of seconds from GNU time. Main stages include primal, dual and radial/triangle verification, with discovery in the fresh run. Compilation, environment capture, comparison, reporting and packaging are excluded from the time totals. Peak KiB is the greatest recorded process RSS.

The [comparison](receipts/comparison.stdout) checks all 19 proof outputs after discovery prefixes, the full point and bounds logs, and resource limits. The [negative control](receipts/bessel24.stdout) fails at 518.250 as required. Its upper ceiling is 518247837996 in units of 10⁻⁹. See [reproduction instructions](README.md).

## SHA-256 of exact coefficients

~~~
29ec621ec8ab65d28f46d2197a8c53c60b77b79e5817cfbf5c1eb97867624ee6  certificates/bessel24.json
2e93400860ad6eafa41d8a95ca4c09e14521982872f7a118878251c64b96592e  certificates/bessel39.json
af13c7186d42b25d61c8f83d792a247844dc86f2c5b33c241599c7b3e4ff9dc3  certificates/bessel40.json
c980b408fea0d970a916897db1d8f462c679ed418c12b732dbfaf57f8fd616a8  certificates/bessel41.json
44e96d284891b8aa24c25db97da6cff330c20d3719cbb8dacfbf295b78709d6e  certificates/bessel42.json
b2ae87039584f02bee49a473c2d062152af7e33323bdd00bda2212a99ec1be5a  certificates/bessel43.json
4543f638b067019307313eaa5937a7409dc6f8037b28a0de2d3040e05e10e26b  certificates/bessel44.json
6cda36410f7d8fcf8e67572defed163132db429d2d51f5a36f96792f39a57fe1  certificates/dual39.json
24d12d2c4219a2954879b3782ef27aae43d8086e5019bc628076ace26e05fa5b  certificates/dual40.json
04c0f471d542e922520b84bbbc3caa4f624e55c887c6680aaed2fd226a8c9445  certificates/dual41.json
1489ca35dc6343347bd9566a5eebfd77421faac159f62c505ab0c292049663dd  certificates/dual42.json
06d6c10fa07876b2bf4367e4585e51511e221cced17069ff36b6295db8b79373  certificates/dual43.json
6e15b15f4e6d7f5822a60b655bd4abebeede9e9b261d420577d7e4a80cd9af0c  certificates/dual44.json
920ac77dce3691ec700a7a8521320d7dde39f0e22634853bb7d655f81b71b7f4  certificates/primal39.json
83998fd05cbd94830aa8958bae17288971f61d33408e05ba6cca7213a08271ce  certificates/primal40.json
47d9b9597efb9098a0f4f97e3a2cce05b3c7fa8cf7a144755fac27e99d5b3084  certificates/primal41.json
74a0d660f2395d5faac42b6d6532cb615c31b680078d65efc97f140309d8fae5  certificates/primal42.json
6495f8121d94ba101d2513e281037d53ad14bb7196e533f7095828afcc522c30  certificates/primal43.json
40a085f71beb341f696ed385ab35c534658fcf53b27c722726e4e25e9fb6eb9e  certificates/primal44.json
~~~

## Fixed-point cross-checks

The Python reference recurrences check actual GMP outputs for exact integer equality at the sampling intervals described in [the proof](proof.md). The counts below refer to one proof pass. The four Horner tables cover the exponential, radial polynomial, ball function and angular polynomial. Both passes have identical counts.

| d | dual Python checks | dual evaluations | Horner Python checks | Horner evaluations | maximum angular interpolation product bound | curvature numerator bound |
|---:|---:|---:|---:|---:|---:|---:|
|39|287|138616|327|308889|135915669179858944|223488000000000000|
|40|335|162501|389|371001|423380125182320640|195328000000000000|
|41|464|226897|393|374493|467311955483197440|169216000000000000|
|42|485|237374|396|377949|467894095826632704|145920000000000000|
|43|759|374084|477|460473|1032698837585100800|124672000000000000|
|44|774|381549|483|465369|1409058069564679168|109568000000000000|
|total|3104|1521021|2465|2358174|||

The signed upper bounds are strictly below 9223372036854775807. See [independent rational checks](receipts/bounds.stdout) for the seed energies, F9 endpoint calculations and the remaining signed limits.

### Exact angular and interpolation checks

Each row uses L = 32000, B = 1000, angular search degree 20 and primal degree 79. The angular degree is the highest nonzero Gegenbauer index. For F9 #1 the exact third derivative majorant is below 150000000. The cost ceiling rounds up its product with 10⁸/(8L³) in angular ordinate units. The endpoint pad covers this cost. The left endpoint uses the indicated first-cell bound and an exact ceiling at −1. The final columns give the base correction budget before endpoint adjustments. The correction for a node with adjacent second difference maximum z is the displayed integer plus floor(z/8).

| d | radial degree | angular degree | exact third derivative majorant | fourth majorant ceiling | cost ceiling | endpoint pad | first cell | angular fix | kernel fix |
|---:|---:|---:|:---|---:|---:|---:|:---|---:|---:|
|39|155|17|14384254887437785560552063/1197957500880551936|164351071|5|600|Taylor|4|4|
|40|159|18|1043061285955942883379597909/51608999929852198912|317278446|8|600|convex|4|4|
|41|163|18|306276509334662035744409421/13871086852301127680|351835848|9|600|convex|4|4|
|42|167|18|82931902024515028296247043/3969923071527092224|330343756|8|600|convex|4|4|
|43|175|19|392340042807029275192244865/15951749880146296832|408752053|10|600|convex|4|4|
|44|183|19|1732900804100876302314837162823/56886092793223577600000|488405247|12|600|Taylor|4|4|
