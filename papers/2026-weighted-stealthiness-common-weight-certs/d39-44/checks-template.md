## Fixed-point cross-checks

The Python reference recurrences check actual GMP outputs for exact integer equality at the sampling intervals described in [the proof](proof.md). The counts below refer to one proof pass. The four Horner tables cover the exponential, radial polynomial, ball function and angular polynomial. Both passes have identical counts.

| d | dual Python checks | dual evaluations | Horner Python checks | Horner evaluations | maximum angular interpolation product bound | curvature numerator bound |
|---:|---:|---:|---:|---:|---:|---:|
