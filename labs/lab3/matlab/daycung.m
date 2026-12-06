function [x1,n] = daycung(fx,a,b,saiso)
f = matlabFunction(fx);
if a >= b || saiso <= 0, error('Dữ kiện không hợp lệ.'); end
fa = f(a); fb = f(b); n = 0;
if fa == 0, x1 = a; return; end
if fb == 0, x1 = b; return; end
if fa*fb > 0, error('Hai đầu khoảng không đổi dấu.'); end
x0 = a;
for n = 1:1000
    x1 = (a*fb-b*fa)/(fb-fa);
    fc = f(x1);
    if n == 1, e = Inf; else, e = abs(x1-x0); end
    if fc == 0, e = 0; end
    fprintf('%d %.16e %.16e %.16e\n',n,x1,fc,e);
    if e < saiso, return; end
    if fa*fc < 0
        b = x1; fb = fc;
    else
        a = x1; fa = fc;
    end
    x0 = x1;
end
error('Vượt giới hạn 1000 lần lặp.');
end
