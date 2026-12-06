function [x1,n] = tieptuyen(fx,a,b,saiso)
syms x;
f = matlabFunction(fx);
df = matlabFunction(diff(fx,x));
ddf = matlabFunction(diff(fx,x,2));
if a >= b || saiso <= 0, error('Dữ kiện không hợp lệ.'); end
fa = f(a); fb = f(b); n = 0;
if fa == 0, x1 = a; return; end
if fb == 0, x1 = b; return; end
if fa*fb > 0, error('Hai đầu khoảng không đổi dấu.'); end
if fb*ddf(b) > 0
    x0 = b;
elseif fa*ddf(a) > 0
    x0 = a;
else
    x0 = (a+b)/2;
    if f(x0) ~= 0, error('Cần thu hẹp khoảng để chọn x0.'); end
end
x1 = x0;
if f(x0) == 0, return; end
for n = 1:1000
    d = df(x0);
    if d == 0, error('Đạo hàm bằng 0 tại xấp xỉ đang xét.'); end
    x1 = x0-f(x0)/d;
    e = abs(x1-x0);
    fprintf('%d %.16e %.16e %.16e\n',n,x1,f(x1),e);
    if e < saiso || f(x1) == 0, return; end
    x0 = x1;
end
error('Vượt giới hạn 1000 lần lặp.');
end
