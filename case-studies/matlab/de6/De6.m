% Câu 2: nghiệm tại các nút và sai số so với nghiệm chính xác.
fxy = @(x, y) (1 - x)*y;
[x, y] = RK(fxy, 0, 3, 1, 15);
yExact = exp(x - x.^2/2);
e = abs(y - yExact);
disp(table(x(:), y(:), yExact(:), e(:), ...
    'VariableNames', {'x', 'RK4', 'ChinhXac', 'SaiSo'}));
fprintf('Câu 2: y(3) ≈ %.10f, sai số lớn nhất = %.8g\n', y(end), max(e));
% Câu 3: đáp ứng nạp tụ tại 0.5 s.
Vs = 5;
R = 1000;
C = 1e-4;
fRC = @(~, vc) (Vs - vc)/(R*C);
[t, vc] = RK(fRC, 0, 0.5, 0, 50);
[~, vcFine] = RK(fRC, 0, 0.5, 0, 100);
disp(table(t(:), vc(:), 'VariableNames', {'t_s', 'vc_V'}));
fprintf('Câu 3: vc(0.5 s) ≈ %.10f V, độ lệch khi giảm bước = %.8g V\n', ...
    vc(end), abs(vcFine(end) - vc(end)));
