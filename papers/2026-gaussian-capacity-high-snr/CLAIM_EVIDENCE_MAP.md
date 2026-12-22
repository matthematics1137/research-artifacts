# Reproducing the bounds

The [paper](paper/main.pdf) gives the analytic argument. The checks below reproduce calculations and probe particular inputs. All inputs are mathematical examples. There are no measured transmissions, trained models or sampled channel outputs.

| Claim | Proof | Reproduction and saved output |
| --- | --- | --- |
| Which constraint controls the leading exponent | Theorem 1 and §2.2 combine the alphabet and peak lower bounds with a construction using at most the available number of levels. | [Crossover diagram](figures/crossover.svg) plots the smaller of the normalized level count and one. |
| A peak budget of 27 fails at power 4096 and target exp(−16) | §2.1, equation (9), and §2.3 apply a three-cell relative entropy bound. | [Peak check](analysis/peak.py) · [rational certificate and numerical examples](results/peak.txt) |
| Four finite design thresholds | §2.3, equation (10), and Table 1 | [Table reader](check_claims.py) evaluates the direct formula for the exponential rate at 84 and 130 decimal digits. [Design code](analysis/designs.py) uses the equivalent formula in terms of d. |
| A bounded test detects every missing rank | §3, especially equations (13) and (14) | [Rank check](analysis/rank.py) · [seven examples](results/rank.txt) |
| Uniform constants and power correction | Lemma 3 in §4 and the attenuation step in §5 | [Rational bounds](analysis/constants.py) · [upper endpoints](results/constants.txt) |
| A single constellation respects the average and peak budgets | §§4–5 define the nodes, masses and normalization. | [Construction and integration](analysis/designs.py) · [thirteen designs](results/designs.txt) |

## Reading the output

- **Peak.** The rational lower certificate gives a ratio above 1836917665/1826728051, which exceeds one. It compares the rigorous lower bound with the allowed loss. The 45 additional parameter pairs check inequalities numerically.
- **Rank.** The columns give the root-mean-square budget, support size, rank residual, Gaussian mean and second moment of the test, sampled extrema, largest component cancellation error, equation (7) and a numerical estimate of forward relative entropy for equal masses. The test can take negative values. One case uses three nearly coincident means. The code repeats its moment calculation at 100 and 141 decimal digits.
- **Designs.** The first four rows correspond to Table 1. The next five probe the boundary where the effective size is eight. In the last four, a peak constraint limits the number of nodes used. The KL columns give a lower bound, a numerical evaluation of one design and an upper bound, in nats per channel use. The two integration grids cover the interval from −13 to 13 in standardized output units. The discarded tails and discretization errors have no certified error intervals.

## How to inspect individual calculations

Run the scripts directly from the unpacked artifact to see the intermediate values.

```sh
python3 -B analysis/peak.py
python3 -B analysis/constants.py
python3 -B analysis/rank.py
```

With the optional [pinned dependencies](requirements-analysis.txt) installed, run `python3 -B analysis/designs.py`. The reference environment used CPython 3.12.3 on Linux x86-64. The [combined checker](check_claims.py) requires exact file hashes, exact integer table entries and exact rational certificates. For printed diagnostics it allows relative error up to 0.00002 or absolute error up to 10⁻³⁵. Independent assertions inside each script check the underlying inequalities.

The joint asymptotic law requires power, the number of levels divided by the square root of power, and the permitted peak amplitude relative to RMS to diverge. The examples do not establish the limiting statement or the optimality of a finite design. The proof does not depend on numerical integration.
