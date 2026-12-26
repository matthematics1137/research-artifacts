# Claim-Evidence Map

Supplement to *Weighted Stealthiness and the Capacity of Finite Gaussian Constellations* v2 (DOI [10.5281/zenodo.25639993](https://doi.org/10.5281/zenodo.25639993), main artifact release [weighted-stealthiness-gaussian-capacity-v2-v2.0.0](https://github.com/matthematics1137/research-artifacts/releases/tag/weighted-stealthiness-gaussian-capacity-v2-v2.0.0)).

| Manuscript claim | Exact inputs | Verification script(s) |
|---|---|---|
| Table 6: `D = 21, 22, 23, 25, 26` common-weight bounds (`b_d = 193.900, 268.440, 372.560, 722.480, 1009.120`) and `C_d` | `d21-26/certificates/{primal,dual,bessel}{21,22,23,25,26}.json`, `bessel24.json` (`D21_26_SHA256SUMS.txt`) | `d21-26/verify_replay.py` (archived original discovery/verification scripts in `d21-26/original_t59/`) |
| Table 7 & Table 16: `D = 27..32` (`b_d = 1412.040 .. 7761.602`) + `D = 24` Leech control | `d27-32/certificates/{primal,dual,bessel}{27..32}.json`, `bessel24.json` (`TABLE16_SHA256SUMS.txt`) | `d27-32/all.sh --replay` (`verify_primal.py`, `verify_dual.py`, `verify_bessel.py`, `compare.py`, `audit_points.py`) |
| Table 7 & Table 16: `D = 33..38` (`b_d = 10960.760 .. 62694.260`) + `D = 24` Leech control | `d33-38/certificates/{primal,dual,bessel}{33..38}.json`, `bessel24.json` (`TABLE16_SHA256SUMS.txt`) | `d33-38/all.sh --replay` (`series.c`, `verify_primal.py`, `verify_dual.py`, `verify_bessel.py`, `audit_points.py`, `audit_bounds.py`) |
| Table 7 & Table 16: `D = 39..44` (`b_d = 89152.110 .. 525826.260`) + `D = 24` Leech control | `d39-44/certificates/{primal,dual,bessel}{39..44}.json`, `bessel24.json` (`TABLE16_SHA256SUMS.txt`) | `d39-44/all.sh --replay` (`series.c`, `verify_primal.py`, `verify_dual.py`, `verify_bessel.py`, `audit_points.py`, `audit_bounds.py`, `compare.py`) |
| Multiplicity validity (`vol(B_{R/2}) < 1/b_d` for stationary locally `L^2` intensity-1 point processes, multiplicities allowed) | Analytic proof in Paper B v2 Section 6.3 and [README.md](README.md#explicit-proof-note-on-multiplicities) | Verified algebraically alongside the certified `b_d > 2`, `W(0) = 0`, `V[0] > 0`, and `zero side lower on support > 0` checks |
