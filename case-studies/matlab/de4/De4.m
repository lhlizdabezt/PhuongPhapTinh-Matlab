% Câu 2: hồi quy dữ liệu quan sát và dự đoán tại x = 2.5.
x = 1:5;
y = [0.2 0.7 3.4 4.8 5.6];
[a0, a1] = HoiQuiTuyenTinh(x, y);
y25 = a0 + a1*2.5;
fprintf('Câu 2: a0 = %.2f, a1 = %.2f, y(2.5) = %.3f\n', a0, a1, y25);
% Câu 3: hồi quy điện trở theo nhiệt độ.
T = [10 20 30 40 50];
R = [104 108 112 116 120];
[b0, b1] = HoiQuiTuyenTinh(T, R);
R25 = b0 + b1*25;
fprintf('Câu 3: a0 = %.1f Ω, a1 = %.1f Ω/°C, R(25 °C) = %.1f Ω\n', ...
    b0, b1, R25);
