% Câu 2: tích phân của x^3 sin(x) với 10 khoảng.
fx = @(x) x.^3 .* sin(x);
I10 = TichPhanHinhThang(fx, 0, 1, 10);
Iref = quad(fx, 0, 1, 1e-12);
fprintf('Câu 2: I10 = %.12f, độ lệch = %.12f\n', I10, abs(I10-Iref));
% Câu 3: quãng đường rơi sau 8 s với 20 khoảng.
g = 9.81;
m = 80;
c = 10;
v = @(t) (g*m/c) .* (1 - exp(-(c/m).*t));
s20 = TichPhanHinhThang(v, 0, 8, 20);
sref = quad(v, 0, 8, 1e-12);
fprintf('Câu 3: s20 = %.9f m, độ lệch = %.9f m\n', s20, abs(s20-sref));
