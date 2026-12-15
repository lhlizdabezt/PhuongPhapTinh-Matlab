f = @(x) x.^3 - x - 1;
[c, n] = chiadoi(f, 1, 2, 0.001);
fprintf('Đa thức  x = %.10f, n = %d, f(x) = %+.6e\n', c, n, f(c));
Vcc = 5; R = 1000; Is = 1e-12; VT = 0.026;
fD = @(V) Is*(exp(V./VT)-1) - (Vcc-V)./R;
[V, nD] = chiadoi(fD, 0.1, 1.0, 1e-4);
fprintf('Điốt  V = %.10f V, n = %d\n', V, nD);
fprintf('Chênh lệch dòng điện = %+.6e A\n', fD(V));
