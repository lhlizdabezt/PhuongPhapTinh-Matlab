"""Recompute the 12 reference cases from the individual MATLAB report."""

from math import exp, isclose, sin


def check(value, target, tolerance=5e-10):
    if not isclose(value, target, rel_tol=0, abs_tol=tolerance):
        raise ValueError(f"{value} differs from {target}")


def bisect(fn, a, b, tolerance):
    # Both functions are increasing on the supplied intervals.
    count = 0
    if not fn(a) < 0 < fn(b):
        raise ValueError("Expected a sign change")
    while b - a >= tolerance:
        mid = (a + b) / 2
        count += 1
        if fn(mid) < 0:
            a = mid
        else:
            b = mid
    return mid, count


def verify_linear_system(matrix, solution, rhs):
    for row, target in zip(matrix, rhs, strict=True):
        check(sum(c * x for c, x in zip(row, solution, strict=True)), target, 1e-11)


def interpolate(nodes, data, x):
    # Evaluate by successive linear interpolation (Neville's algorithm).
    p = list(data)
    for span in range(1, len(nodes)):
        for k in range(len(nodes) - span):
            a, b = nodes[k], nodes[k + span]
            p[k] = ((b - x) * p[k] + (x - a) * p[k + 1]) / (b - a)
    return p[0]


def fit(xs, ys):
    x0, y0 = sum(xs) / len(xs), sum(ys) / len(ys)
    slope = sum((x - x0) * (y - y0) for x, y in zip(xs, ys, strict=True))
    slope /= sum((x - x0) ** 2 for x in xs)
    return y0 - slope * x0, slope


def trapezoids(fn, end, steps):
    h = end / steps
    return h * sum((fn(k * h) + fn((k + 1) * h)) / 2 for k in range(steps))


def rk4(fn, initial, end, steps):
    h, y = end / steps, initial
    for i in range(steps):
        t = h * i
        a = fn(t, y)
        b = fn(t + h / 2, y + h * a / 2)
        c = fn(t + h / 2, y + h * b / 2)
        d = fn(t + h, y + h * c)
        y += h * (a + 2 * b + 2 * c + d) / 6
    return y


def main():
    root, steps = bisect(lambda x: x**3 - x - 1, 1, 2, 0.001)
    check(root, 1.3251953125)
    check(steps, 10)
    diode, steps = bisect(lambda u: 1e-12 * (exp(u / 0.026) - 1) - (5 - u) / 1000, 0.1, 1, 1e-4)
    check(diode, 0.5774108887)
    check(steps, 14)
    verify_linear_system([[4, -1, 0], [-1, 4, -1], [0, -1, 4]], [1.875, 2.5, 3.125], [5, 5, 10])
    verify_linear_system([[30, -20, -10], [-20, 29, -5], [-10, -5, 15]],
                         [2830 / 7, 350, 2890 / 7], [1000, 0, 400])
    check(interpolate([0.1, 0.2, 0.3, 0.4], [0.09983, 0.19867, 0.29552, 0.38942], 0.14), 0.13954336)
    check(interpolate(range(4), [0, 1.81, 3.29, 4.51], 1.5), 2.586875)
    for xs, ys, x, expected in [
        (range(1, 6), [0.2, 0.7, 3.4, 4.8, 5.6], 2.5, 2.195),
        (range(10, 51, 10), range(104, 121, 4), 25, 110),
    ]:
        intercept, slope = fit(xs, ys)
        check(intercept + slope * x, expected)
    check(trapezoids(lambda x: x**3 * sin(x), 1, 10), 0.1796515769)
    check(trapezoids(lambda t: 78.48 * (1 - exp(-t / 8)), 8, 20), 230.886750421)
    check(rk4(lambda x, y: (1 - x) * y, 1, 3, 15), 0.2231685892)
    voltage = rk4(lambda t, v: (5 - v) / 0.1, 0, 0.5, 50)
    check(voltage, 4.9663101124)
    print("All 12 reference cases passed.")
    print(f"RC voltage error at 0.5 s: {abs(voltage - 5 * (1 - exp(-5))):.3e} V")


if __name__ == "__main__":
    main()
