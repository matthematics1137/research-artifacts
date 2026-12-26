# T77 continuum certificates

The [results](results.md) give the exact bounds and run totals. See the [proof](proof.md) for the analytic inputs, new error estimates and integer ranges. Each successful separation uses one primal, one dual and one radial and angular coefficient record. The d=24 record is a negative control.

## Reproduction

Use Linux with 64-bit long and signed NumPy integers, Python 3, NumPy, SciPy, a C compiler and the GMP headers and library. The environment receipt records the numerical discovery versions. Every script uses the current package directory. The scripts work sequentially and the wrappers set the four thread variables to one. Assertions must be enabled. Run these commands from the unpacked directory.

```bash
bash all.sh --replay
bash run.sh receipts/comparison compare.py
bash run.sh receipts/bounds audit_bounds.py
```

Replay uses the archived coefficients. For a fresh regeneration, which overwrites the JSON records, run the following in order.

```bash
bash all.sh
bash all.sh --replay
bash run.sh receipts/comparison compare.py
bash run.sh receipts/bounds audit_bounds.py
python3 -B report.py
python3 -B package.py
```

The auxiliary bounds check uses the Python standard library only. It independently checks the interpolation matrix, energy seeds, coefficient bounds and angular derivatives. Both main runs compile series.c locally into series.so. No binary is required in the archive. For an individual test after building, use e.g. `bash run.sh single verify_bessel.py 34 --replay`. The wrappers use GNU time and a 240-second timeout per invocation. The scripts have no dependence on the exploratory directory or the reference tree. The discovery optimizers may choose different candidates with different numerical libraries. Replay uses only integer and rational sign tests.

## Records

* params.py stores thousandths of the dual and obstruction constants, hundredths of the center and scale, the window divisor and radial degree.
* certificates/ contains the exact JSON pairs. Primal records contain a radius parameter numerator and integer Laguerre coefficients. Dual records contain positive spatial and frequency lists. Bessel records contain the two rational coefficient vectors.
* receipts/ and replayed/ store stdout, stderr, elapsed seconds and maximum KiB for each step. The comparison checks the entire replay proof suffix in fresh stdout and identical direct audit output. Summary times cover the three verification stages for each dimension, including numerical discovery only in the fresh run.
* PRIMAL PASS reports d, two leaf counts and the strict upper numerator at scale 10¹¹. DUAL PASS reports d, the rational bound, both shell counts, the floors at scale 1000 of the S and G tail margins, and the S leaf count. The preceding line distinguishes compact G and S checks.
* The origin line reports d, the floor of the origin lower margin at scale 10⁹, then both half-line leaf counts. The control separately reports an upper ceiling at this scale. The triangle trace gives unresolved counts by level. Each hard line contains the type, integer score, width and three lower grid indices. Direct and vertex scores are in units of 10⁻¹². The secondary score uses the additional multiplier in the proof. The points script prints exact adjacent integer endpoints at scale 10²⁴.
