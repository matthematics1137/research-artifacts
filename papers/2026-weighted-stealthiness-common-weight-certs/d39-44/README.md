# T79 continuum certificates

See [results](results.md) for exact endpoints, timings and hashes, and [proof](proof.md) for the assumptions, domains and error bounds. The constants and meshes in params.py are integers. All scripts require assertions. Run from this directory on LP64 Linux with Python 3, NumPy, SciPy, GNU time, a C compiler and GMP development files. See [the environment](receipts/environment.stdout) for versions.

## Reproduction

For an independent verification of the saved records run

```sh
bash all.sh --replay
```

The archive contains the original receipts for comparison. For fresh discovery followed by verification, in a separate unpacked copy run

```sh
bash all.sh
bash all.sh --replay
python3 -B report.py
```

Fresh discovery replaces the coefficient records. Different solver versions may change the results. Each script invocation runs in sequence, with the four thread counts set to one in both shell wrappers and the solver's thread option set to one. Each pass rebuilds series.so from series.c. run.sh records elapsed seconds and peak RSS in KiB, sets a wall timeout per stage and propagates failures. Replay checks hashes, exact proof suffixes, bounds and point logs. The discovery fits and solver iteration diagnostics appear only in fresh logs.

## Contents

* verify_primal.py proves the Laguerre sign conditions for the LP upper endpoint. roots.py supplies numerical initialization for radial discovery.
* verify_dual.py starts fresh from the search meshes in grids/. Each file contains the spatial shell locations, frequency locations and the two constraint grids. The mesh points were chosen by numerical exploration, successive subdivision near active constraints and local minimization. The fresh solve recomputes the masses. A fixed-point pivot transformation controls the dynamic range in this solve. Every positivity test is independent of how the data were discovered.
* verify_bessel.py checks the origin, half-lines, nonnegative radial numerator, degenerate cases and exhaustive triangle inequalities. Its d=24 run requires failure of the origin condition at 518.250.
* certificates/ contains the integer primal data, rational shell pairs, and rational Laguerre and Gegenbauer coefficients in ascending degree. The second list in a radial record may contain trailing zeros. Only the coefficients and params.py supply numerical inputs for a proof replay.
* audit_bounds.py uses separate rational calculations for the seed energies, angular bounds and interpolation matrix. audit_points.py uses outward intervals and direct recurrences. Both run on every pass.
* compare.py, summary.py and report.py read the stage logs. package.py rebuilds the zip file. The archive omits the platform-dependent shared object and exploratory runs.
