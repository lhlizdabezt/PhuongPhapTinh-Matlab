# Numerical Methods Laboratory in MATLAB

MATLAB coursework on circuit modeling and numerical analysis. The lab collection includes eight script-based labs, two App Designer sessions, Typst report sources, and the submitted PDFs and code bundles. An earlier five-exercise GUI remains available for fixed-point iteration, Cholesky systems, Newton interpolation, and Euler integration.

## Lab guide

| Lab | Topics | MATLAB entry point |
| --- | --- | --- |
| 1 | Ohm's law, RC and RL time responses, circuit nodes, and bridge currents | [`run_all.m`](labs/lab1/matlab/run_all.m) |
| 2 | Equivalent resistance, RLC impedance, and active-filter gain | [`run_all_lab2.m`](labs/lab2/matlab/run_all_lab2.m) |
| 3 | Symbolic operations, bisection, false position, fixed-point, and Newton iteration | [`run_all_lab3.m`](labs/lab3/matlab/run_all_lab3.m) |
| 4 | Gaussian elimination and LU decomposition | [`run_all_lab4.m`](labs/lab4/matlab/run_all_lab4.m) |
| 5 | Lagrange interpolation, Newton divided differences, and extrapolation | [`run_all_lab5.m`](labs/lab5/matlab/run_all_lab5.m) |
| 6 | Linear and power-law regression | [`run_all_lab6.m`](labs/lab6/matlab/run_all_lab6.m) |
| 7 | Numerical differentiation, trapezoidal integration, and Simpson's rule | [`run_all_lab7.m`](labs/lab7/matlab/run_all_lab7.m) |
| 8 | Euler, predictor-corrector trapezoidal, midpoint, and fourth-order Runge–Kutta methods | [`run_all_lab8.m`](labs/lab8/matlab/run_all_lab8.m) |
| 9A | App Designer interfaces for plotting signals and functions | [Apps](labs/lab9a/matlab/) |
| 9B | RLC impedance explorer, NMOS characteristic curves, and waveform synthesis in App Designer | [App](labs/lab9b/matlab/ThucHanhAppDesigner9B.mlapp) |

![Comparison of four MATLAB ODE approximations with the exact solution](docs/ode-methods.png)

Lab 8 compares four fixed-step methods against the exact solution of `y' = (1 - x)y` with initial value `y(0) = 1`. At the 26 sampled nodes with a step size of 0.2, fourth-order Runge–Kutta had a maximum absolute error of 5.38 × 10⁻⁵.

![Resistive bridge circuit with a 10 V source and a 5-ohm bridge resistor](labs/lab1/assets/mach_cau.png)

Lab 1 uses this circuit to calculate the bridge current from the mesh currents.

## Run a lab

1. Open MATLAB R2025b or a compatible version. Install Symbolic Math Toolbox for scripts that use symbolic variables and exact arithmetic. Install Signal Processing Toolbox for the Lab 9B triangle, square, and sawtooth waveforms.
2. In MATLAB, change to the selected `labs/labN/matlab` folder. Run the listed entry point. Lab 5, for example, checks that the Newton and Lagrange polynomials agree and that the polynomial interpolates all four input samples.
3. For Lab 9, keep the app and helper files together and open the `.mlapp` file in App Designer. Run the app, then change inputs and compare the plot with the matching report.
4. To open the earlier GUI, set [its folder](LuongHaiLong_22207056_BaiTap_2/) as the working directory and run `LuongHaiLong_22207056_BaiTap_2`.

## Lab 9B model checks

Open the [three-tab app](labs/lab9b/matlab/ThucHanhAppDesigner9B.mlapp) and start with its default inputs. The RLC tab evaluates the impedance at 360 positive angular frequencies up to `2π` rad/s. Enter resistance in ohms, inductance in henries, and capacitance in microfarads. The default `100 Ω`, `4 H`, `1 µF` case gives `318,297.34 Ω` at `π` rad/s and `159,129.84 Ω` at `2π` rad/s. The calculation excludes zero frequency because the capacitive impedance diverges at that point.

![Four Lab 9B NMOS curves with gaps separating the linear and saturation regions](docs/lab9b-mosfet.png)

The NMOS tab reproduces the course equation, whose saturation expression is discontinuous at the boundary. At a gate-source voltage of `2.0 V`, the last linear point is `346.788 µA` at `1.3 V`, and the first saturation point is `694.928 µA` at `1.4 V`. Each line breaks between those samples to avoid connecting across the discontinuity. These curves illustrate the assigned model and are unsuitable for device characterization.

From the repository root, reproduce the English figure in MATLAB:

```matlab
addpath('scripts');
export_lab9b_mos_preview
```

The waveform tab draws a detail view when the requested interval spans more than 200 cycles. MATLAB R2025b checked the calculations in Labs 5–8, loaded both Lab 9A apps, and verified Lab 9B startup and control callbacks against their plotted data.

## Engineering calculations

The [individual case studies](case-studies/) apply six numerical methods to twelve problems. In the RC example, a fourth-order Runge–Kutta calculation predicts 4.966310 V after 0.5 s. Compare that value with the exact charging curve using [the Python check](case-studies/check_results.py).

The [34-page extract](case-studies/Numerical-Methods-Solutions.pdf) includes the derivations, code listings and plots. Start MATLAB in the case-studies folder and run `verify_exam` to check the six function and script pairs.

## Reports

- [Submission archive](submissions/) includes the original PDFs and per-lab MATLAB ZIP files.
- [Consolidated Labs 5–9B report](submissions/Bai5-9B_22207056/BaoCao_Bai5-9B_22207056.pdf) contains the worked examples and MATLAB listings.
- [Original numerical methods assignment](LuongHaiLong_22207056_BaiTap_1.pdf) accompanies the earlier GUI.

To rebuild a report, install [Typst](https://typst.app/), Times New Roman, and Cambria Math. Use `typst compile labs/lab5_9.typ labs-5-9.pdf` for the combined report or substitute a lab's `main.typ` for an individual report.

## FAQ

**Why are some samples outside the input range?** Lab 5 distinguishes interpolation inside the sample interval from extrapolation outside it.

**Why do reports and some plot labels use Vietnamese?** Original submission files retain their course language. The README, release notes, and plot previews use American English.

The [case study release](https://github.com/lhlizdabezt/PhuongPhapTinh-Matlab/releases/tag/v1.1.2) includes the report extract, MATLAB code and independent checks. The [lab release](https://github.com/lhlizdabezt/PhuongPhapTinh-Matlab/releases/tag/v1.1.1) retains the combined report and source snapshot. See the [academic-use notice](LICENSE).
