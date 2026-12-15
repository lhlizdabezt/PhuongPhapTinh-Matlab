function [I] = TichPhanHinhThang(fx, a, b, N)
% Tính tích phân hình thang ghép với N khoảng chia đều.
validateattributes(fx, {'function_handle'}, {'scalar'});
validateattributes(a, {'numeric'}, {'scalar','real','finite'});
validateattributes(b, {'numeric'}, {'scalar','real','finite'});
validateattributes(N, {'numeric'}, {'scalar','positive','integer','finite'});
a = double(a);
b = double(b);
N = double(N);
h = (b - a)/N;
validateattributes(h, {'numeric'}, {'scalar','real','finite'});
fa = fx(a);
fb = fx(b);
validateattributes(fa, {'numeric'}, {'scalar','real','finite'});
validateattributes(fb, {'numeric'}, {'scalar','real','finite'});
s = 0;
for i = 1:N-1
    fi = fx(a + i*h);
    validateattributes(fi, {'numeric'}, {'scalar','real','finite'});
    s = s + double(fi);
end
I = (h/2)*(double(fa) + double(fb) + 2*s);
validateattributes(I, {'numeric'}, {'scalar','real','finite'});
end
