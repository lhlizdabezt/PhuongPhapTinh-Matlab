function [a0, a1] = HoiQuiTuyenTinh(xi, yi)
% Tính hệ số đường thẳng hồi quy bình phương tối thiểu.
validateattributes(xi, {'numeric'}, {'vector','real','finite'});
validateattributes(yi, {'numeric'}, {'vector','real','finite'});
x = double(xi(:));
y = double(yi(:));
n = numel(x);
if n < 2 || numel(y) ~= n
    error('HoiQui:DiemDo', 'Cần ít nhất hai cặp dữ liệu cùng số phần tử.');
end
sx = sum(x);
sy = sum(y);
sxx = sum(x.^2);
sxy = sum(x.*y);
den = n*sxx - sx^2;
if ~isfinite(den) || den <= 0
    error('HoiQui:MauSo', 'Mẫu số phải dương và hữu hạn.');
end
a1 = (n*sxy - sx*sy)/den;
a0 = sy/n - a1*sx/n;
validateattributes([a0 a1], {'double'}, {'finite'});
end
