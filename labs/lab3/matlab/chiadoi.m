function [c,n] = chiadoi(fx,a,b,saiso)
f = matlabFunction(fx);
if a >= b || saiso <= 0, error('Dữ kiện không hợp lệ.'); end
fa = f(a); fb = f(b); n = 0;
if fa == 0, c = a; return; end
if fb == 0, c = b; return; end
if fa*fb > 0, error('Hai đầu khoảng không đổi dấu.'); end
for n = 1:1000
    c = (a+b)/2;
    fc = f(c);
    if fc == 0
        e = 0;
    elseif fa*fc < 0
        b = c; fb = fc; e = b-a;
    else
        a = c; fa = fc; e = b-a;
    end
    fprintf('%d %.16e %.16e %.16e\n',n,c,fc,e);
    if e < saiso, return; end
end
error('Vượt giới hạn 1000 lần lặp.');
end
