function [x1,n] = lap(fx,fp,a,b,saiso)
f = matlabFunction(fx); phi = matlabFunction(fp);
if a >= b || saiso <= 0, error('Dữ kiện không hợp lệ.'); end
if f(a)*f(b) > 0, error('Hai đầu khoảng không đổi dấu.'); end
x0 = (a+b)/2; n = 0; x1 = x0;
if f(x0) == 0, return; end
for n = 1:1000
    x1 = phi(x0);
    e = abs(x1-x0);
    fprintf('%d %.16e %.16e %.16e\n',n,x1,f(x1),e);
    if e < saiso || f(x1) == 0, return; end
    x0 = x1;
end
error('Vượt giới hạn 1000 lần lặp.');
end
