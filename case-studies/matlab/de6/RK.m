function [x, y] = RK(fxy, xdau, xcuoi, y0, N)
% Giải phương trình vi phân cấp một theo Runge–Kutta bậc 4.
validateattributes(fxy, {'function_handle'}, {'scalar'});
validateattributes(xdau, {'numeric'}, {'scalar','real','finite'});
validateattributes(xcuoi, {'numeric'}, {'scalar','real','finite'});
validateattributes(y0, {'numeric'}, {'scalar','real','finite'});
validateattributes(N, {'numeric'}, {'scalar','positive','integer','finite'});
xdau = double(xdau);
xcuoi = double(xcuoi);
N = double(N);
h = (xcuoi - xdau)/N;
validateattributes(h, {'numeric'}, {'scalar','real','finite'});
x = xdau + (0:N)*h;
x(end) = xcuoi;
y = zeros(1, N+1);
y(1) = y0;
for i = 1:N
    k1 = h*double(fxy(x(i), y(i)));
    k2 = h*double(fxy(x(i) + h/2, y(i) + k1/2));
    k3 = h*double(fxy(x(i) + h/2, y(i) + k2/2));
    k4 = h*double(fxy(x(i) + h, y(i) + k3));
    y(i+1) = y(i) + (k1 + 2*k2 + 2*k3 + k4)/6;
    validateattributes(y(i+1), {'numeric'}, {'scalar','real','finite'});
end
end
