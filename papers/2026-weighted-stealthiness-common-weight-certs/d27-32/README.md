# Exact certificates for D = 27 through 32

[Results and classification](results.md)

Read [the clean results](receipts/summary.stdout) and [the proof notes](proof.md). The analytic inputs are T59 and the corrected statements of T64 in the supplied references. The classification up to 26 is taken as given.

## Running the checks

Run these shell commands from this directory, one at a time. The first replays the archived exact coefficients. The second regenerates the candidates from scratch and replaces the JSON and fresh receipts. The Python, NumPy and SciPy versions used for discovery appear in [the environment receipt](receipts/environment.stdout). Numerical discovery can depend on the installed versions.

```bash
bash all.sh --replay
bash all.sh
bash run.sh receipts/comparison compare.py
bash run.sh receipts/points audit_points.py
```

The wrappers set all requested thread and bytecode flags. Each Python invocation has a 60-second timeout. The order is 27, 32, 28, 30, 29, 31 and the 24 control. Each stage logs verbatim stdout, separate stderr, elapsed seconds and peak KiB. The summary adds wall times and takes the maximum RSS over the three sequential stages for each dimension. The control has its own timing file.

For an individual check use, for example, `bash run.sh single verify_bessel.py 30 --replay`. Omit the last argument to rediscover that certificate. Each verifier rejects disabled assertions. The scripts at this level read no development files.

## Files and receipt fields

- `params.py` records both bounds in thousandths and the window and radial parameters. The dual constant C_d and the window divisor C have different roles.
- `certificates/` stores the primal integer radius numerator and integer Laguerre coefficients, both dual shell lists after all adjustments, and both rational Bessel coefficient vectors.
- `receipts/` records the fresh runs. `replayed/` contains the checks starting only from the exact records. `compare.py` requires every proof output to agree byte for byte after removing discovery prefixes.
- `PRIMAL PASS` gives d, two polynomial leaf counts and the upper density numerator at scale 10^11.
- `DUAL PASS` gives d, C_d, counts of spatial and frequency shells, floors of 1000 times the S and exterior G tail margins, and the compact interval leaf count.
- `origin` gives d, the floor of 10^9 times a lower bound for the origin margin, and the two half-line leaf counts. The control upper ceiling uses scale 10^9. Triangle traces count unresolved boxes after each level. Every successful trace ends at zero.
- `audit_points.py` uses a separate interval implementation of the Laguerre recurrence, arctangent addition for pi, and direct alternating series. It encloses the two degeneracies and selected regression triangles at scale 10^24. The full continuum test is in `verify_bessel.py`.
- In the workspace only, `development/` preserves exploratory scripts, data and intermediate receipts, including failed trials. These files document the search history. The authoritative inputs and results are in the directories above.
