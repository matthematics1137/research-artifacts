# Alphabet Size and Peak Power Near Gaussian Channel Capacity at High SNR

[Read the paper](paper/main.pdf) · [Zenodo preprint](https://doi.org/10.5281/zenodo.25513548) · [Proofs and checks](CLAIM_EVIDENCE_MAP.md) · [Download the artifact](https://github.com/matthematics1137/research-artifacts/releases/download/gaussian-capacity-high-snr-v1.0.0/gaussian-capacity-high-snr-v1.0.0.tar.gz)

**Matthew Schwartz** · [ORCID](https://orcid.org/0009-0009-4171-7247) · Reproducibility artifact 1.0.0 · 22 December 2026

A transmitter can add more voltage levels or raise the maximum voltage it permits. Which change gets it closer to Gaussian channel capacity?

For a real channel with independent unit Gaussian noise, write $P$ for the average power budget, $m$ for the number of available levels and $B^2P$ for the peak power budget. The gap $\Delta$ from average-power capacity satisfies

$$
-\log\Delta \sim \min\left\{2\sqrt{2}\,m/\sqrt P,\ B^2/2\right\}
$$

as $P$, $m/\sqrt P$ and $B$ all diverge, at arbitrary relative rates. The same leading exponent governs the best forward relative entropy approximation to the target output when the average power constraint is removed.

![The leading exponent increases with the level count up to the crossover. At twice the crossover count the peak limit still sets the same leading exponent.](figures/crossover.svg)

The crossover occurs near $m=B^2\sqrt P/(4\sqrt 2)$. Further levels can still help at finite power. The vertical axis shows a relative exponent, not a fraction of capacity. The design permits nonuniform spacing and probabilities, including very rare outer levels.

## A finite design question

Set $P=4096$ and require loss at most $e^{-16}$ nats per channel use. [Pages 3–4](paper/main.pdf#page=3) give two separate requirements and one design that meets both budgets.

| Constraint | Necessary | Sufficient together |
| --- | ---: | ---: |
| Number of levels | At least 345 | 462 |
| Peak power divided by the average budget | Greater than 27 | 45 |

The construction gives a rigorous upper bound of $8.68\times10^{-8}$ nats per use. Integrating the density numerically gives about $6.89\times10^{-9}$ for that particular design. The exact optimum between the bounds remains open.

## Reproduce the calculations

Download and unpack the [versioned archive](https://github.com/matthematics1137/research-artifacts/releases/tag/gaussian-capacity-high-snr-v1.0.0). In its top directory, run the following with Python 3.11 or later. The first command needs only the standard library.

```sh
python3 -B check_claims.py
```

It checks file hashes, recomputes the four rows of Table 1 directly from the LaTeX, verifies the peak cutoff with rational arithmetic and runs seven numerical examples of the rank argument. A successful run ends with “Checks passed. The analytic proofs are in the paper.”

For the optional numerical integrations, use a Python 3.12 environment with the two pinned dependencies. Installation may require network access. All calculations then run offline on one CPU.

```sh
python3 -m pip install -r requirements-analysis.txt
python3 -B check_claims.py --designs
```

[The evidence map](CLAIM_EVIDENCE_MAP.md) explains the inputs, expected outputs and limits of these checks. [The TeX source](paper/uniform-gaussian.tex) includes the bibliography. To typeset it, run pdfLaTeX three times on that file in the paper directory. The reference PDF used TeX Live 2023, pdfTeX 1.40.25, UTC, SOURCE_DATE_EPOCH=1797915382 and FORCE_SOURCE_DATE=1. Other toolchains can change the PDF bytes.

## Scope and citation

[Blanchi, Theorem 2](https://hexagonmath.org/pdf/2612.04804v1#page=3) gives the sharper equivalent at fixed power. This paper studies growing power, including the case in which the level count divided by the square root of power grows arbitrarily slowly. It determines a leading exponent, leaving the exact multiplier and finite-block error probabilities open.

Cite [the preprint](https://doi.org/10.5281/zenodo.25513548) for the mathematical results. For these scripts and frozen outputs, cite [artifact v1.0.0](https://github.com/matthematics1137/research-artifacts/tree/gaussian-capacity-high-snr-v1.0.0/papers/2026-gaussian-capacity-high-snr). The manuscript is dated 21 December 2026. The public records use UTC.

OpenAI Codex was used to develop mathematical arguments and proofs, search and compare the literature, prepare numerical and symbolic checks, and draft and revise the manuscript. Google Gemini reviewed an earlier draft and suggested strengthening the peak bound. These AI-assisted checks do not constitute human peer review. Codex also prepared the replication scripts and documentation.

[License map](LICENSE) · [Third-party notices](THIRD_PARTY_NOTICES.md) · [Citation metadata](CITATION.cff)
