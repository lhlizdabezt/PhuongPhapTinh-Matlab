# Six numerical methods in MATLAB

[Worked solutions, chapters 1–7](Numerical-Methods-Solutions.pdf) · [MATLAB files](matlab/) · [Independent checks](check_results.py)

Luong Hai Long, December 2026. This individual laboratory report pairs six numerical methods with twelve calculations. The table gives one checkpoint per method. Page numbers refer to the downloadable extract.

| Method | MATLAB script | Extract pages | Engineering result |
|---|---|---:|---|
| Bisection | [ChayDe1](matlab/de1/ChayDe1.m) | 2–7 | The diode voltage estimate was 0.577411 V after 14 iterations. |
| Gaussian elimination | [ChayDe2](matlab/de2/ChayDe2.m) | 8–13 | The three node voltages were 404.286 V, 350 V and 412.857 V. |
| Lagrange interpolation | [ChayDe3](matlab/de3/ChayDe3.m) | 14–18 | Four voltage samples gave 2.586875 V at 1.5 s. |
| Least squares | [De4](matlab/de4/De4.m) | 19–23 | The fitted resistance increased by 0.4 Ω/°C and reached 110 Ω at 25 °C. |
| Composite trapezoidal rule | [De5](matlab/de5/De5.m) | 24–28 | Integrating velocity over 8 s gave 230.887 m with 20 subintervals. |
| Fourth-order Runge–Kutta | [De6](matlab/de6/De6.m) | 29–34 | The capacitor reached 4.966310 V after 0.5 s in the RC model. |

## Reproduce the results

1. Open this folder in MATLAB R2025b. Run `verify_exam`. The test checks 12 numerical cases and 15 boundary or error cases, then runs the six demonstration scripts. Each exercise has a separate folder to avoid conflicts with earlier lab functions.
2. To check a result by hand, start with the RC example. A 1 kΩ resistor and a 100 µF capacitor give a time constant of 0.1 s. After five time constants the exact voltage is 5(1 − exp(−5)) V. The report uses 50 steps of 0.01 s.
3. Run `python check_results.py` with Python 3.10 or newer. The script uses the standard library to check all twelve cases. It substitutes both solutions into the original linear systems and uses Neville’s algorithm to verify the interpolation results. It also reports the absolute voltage error against the exact RC response.

## Scope

The MATLAB functions follow the course conventions. Bisection returns the last tested midpoint when the retained interval becomes shorter than the specified tolerance. Gaussian elimination does not pivot and stops at a zero pivot. The examples describe numerical models. Their displayed precision does not establish instrument accuracy.

The PDF preserves pages 10–43 of the original Vietnamese report, including the author's derivations, code listings and plots. The six accompanying function and script pairs retain their original MATLAB identifiers and console messages. The extract omits the enrollment details and the separate App Designer section. The instructor's sample exam is outside this package.
